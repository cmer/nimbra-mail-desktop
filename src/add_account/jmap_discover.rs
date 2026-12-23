//! JMAP server discovery and manual JMAP server URL normalization for adding accounts.
//!
//! Extends `nimbra_core::jmap::discover` so non-Fastmail JMAP servers are found reliably:
//! - Fastmail domains and Fastmail MX records resolve immediately without HTTP probes.
//! - Known non-JMAP providers (Google, Microsoft, iCloud, Zoho, Yahoo, AOL, GMX, mail.com,
//!   Yandex) are skipped immediately without wasted HTTP requests.
//! - RFC 8620 `_jmap._tcp.{domain}` SRV records are probed first.
//! - Remaining candidates are probed in parallel (returning the highest-priority match):
//!   1. `https://{domain}/.well-known/jmap`
//!   2. `https://mail.{domain}/.well-known/jmap`
//!   3. `https://jmap.{domain}/.well-known/jmap`
//!   4. `https://webmail.{domain}/.well-known/jmap`
//!   5. Discovered IMAP host (`https://{imap_host}/.well-known/jmap`), when known
//!   6. Domain's MX hosts (`https://{mx_host}/.well-known/jmap`)
//!   7. Hosting provider's `_jmap._tcp.{provider}` SRV and `jmap.` / `mail.` / apex
//!      `.well-known/jmap` when the MX or IMAP host belongs to another domain.
//! - All probes are HTTPS-only, send no credentials or email address, follow at most 3
//!   HTTPS redirects, and time out after 5 seconds.

use std::io::Read as _;
use std::sync::Arc;
use std::time::Duration;

use anyhow::{Result, bail};
use nimbra_core::dns::Service;
use nimbra_core::jmap::Discovered;

/// Fastmail's JMAP session URL.
pub(super) const FASTMAIL_SESSION: &str = "https://api.fastmail.com/jmap/session";
/// Fastmail's mail servers (`in1-smtp.messagingengine.com`).
const FASTMAIL_MX: &str = "messagingengine.com";
/// RFC 8620 core capability key in an unauthenticated session response.
const CORE_CAPABILITY: &str = "urn:ietf:params:jmap:core";
/// Per-candidate timeout during discovery.
const PROBE_TIMEOUT: Duration = Duration::from_secs(5);
/// Most HTTPS redirects followed from `.well-known/jmap`.
const MAX_REDIRECTS: usize = 3;
/// Largest unauthenticated session JSON read while probing.
const MAX_SESSION_BYTES: u64 = 1024 * 1024;
/// Upper bound on fallback HTTP candidates probed for one address.
const MAX_CANDIDATES: usize = 12;

/// Why a manually typed JMAP server address was refused.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum JmapUrlError {
    Empty,
    NotHttps,
    Invalid,
}

/// Normalizes a JMAP server URL or host name typed by the user into an HTTPS session
/// (or `/.well-known/jmap`) URL.
pub(super) fn normalize_jmap_url(raw: &str) -> std::result::Result<String, JmapUrlError> {
    let trimmed = raw.trim();
    if trimmed.is_empty() {
        return Err(JmapUrlError::Empty);
    }
    if trimmed.chars().any(|c| c.is_whitespace() || c.is_control()) {
        return Err(JmapUrlError::Invalid);
    }
    let parsed = if let Some((scheme, _)) = trimmed.split_once("://") {
        if !scheme.eq_ignore_ascii_case("https") {
            return Err(JmapUrlError::NotHttps);
        }
        url::Url::parse(trimmed).map_err(|_| JmapUrlError::Invalid)?
    } else if trimmed
        .get(..5)
        .is_some_and(|prefix| prefix.eq_ignore_ascii_case("http:"))
    {
        return Err(JmapUrlError::NotHttps);
    } else {
        url::Url::parse(&format!("https://{trimmed}")).map_err(|_| JmapUrlError::Invalid)?
    };
    if !valid_https_url(&parsed) {
        return Err(JmapUrlError::Invalid);
    }
    let mut normalized = parsed;
    if (normalized.path().is_empty() || normalized.path() == "/")
        && normalized.query().is_none()
        && normalized.fragment().is_none()
    {
        normalized.set_path("/.well-known/jmap");
    }
    Ok(normalized.to_string())
}

fn valid_https_url(url: &url::Url) -> bool {
    valid_probe_url(url, true)
}

fn valid_probe_url(url: &url::Url, require_https: bool) -> bool {
    let scheme_ok = if require_https {
        url.scheme() == "https"
    } else {
        matches!(url.scheme(), "https" | "http")
    };
    if !scheme_ok || !url.username().is_empty() || url.password().is_some() {
        return false;
    }
    match url.host() {
        Some(url::Host::Domain(domain)) => {
            !domain.is_empty()
                && (domain.eq_ignore_ascii_case("localhost") || crate::servers::is_host(domain))
        }
        Some(url::Host::Ipv4(_) | url::Host::Ipv6(_)) => true,
        None => false,
    }
}

/// Checks whether a candidate URL answers JMAP, returning its final URL.
type Probe = Arc<dyn Fn(&str) -> Option<String> + Send + Sync>;

/// Finds a JMAP session URL for `email`, optionally using a discovered `imap_host` as an
/// additional candidate. Blocking (DNS + HTTPS probes).
pub(in crate::app) fn discover_jmap(
    email: &str,
    imap_host: Option<&str>,
) -> Result<Option<Discovered>> {
    let agent = Arc::new(probe_agent());
    let probe: Probe = Arc::new(move |url| probe_url_with(&agent, url, true));
    discover_jmap_with(
        email,
        imap_host,
        &|domain| nimbra_core::dns::mx(domain).unwrap_or_default(),
        &|name| nimbra_core::dns::srv(name).unwrap_or_default(),
        probe,
    )
}

/// Probes a single host's `/.well-known/jmap` endpoint (for an IMAP host discovered after
/// the initial JMAP lookup). Blocking (HTTPS).
pub(super) fn discover_jmap_on_host(email: &str, host: &str) -> Option<Discovered> {
    let host = clean_dns_host(host)?;
    if is_known_non_jmap_host(&host) {
        return None;
    }
    let url = well_known_url(&host, 443);
    let agent = probe_agent();
    let resolved = probe_url_with(&agent, &url, true)?;
    let fastmail = resolved == FASTMAIL_SESSION;
    Some(Discovered {
        foreign: (!fastmail)
            .then(|| crate::jmap::foreign_host(&resolved, email))
            .flatten(),
        fastmail,
        session_url: resolved,
    })
}

fn discover_jmap_with(
    email: &str,
    imap_host: Option<&str>,
    mx_of: &(dyn Fn(&str) -> Vec<String> + Sync),
    srv_of: &(dyn Fn(&str) -> Vec<Service> + Sync),
    probe: Probe,
) -> Result<Option<Discovered>> {
    let email = email.trim();
    if !crate::mail::is_address(email) {
        bail!("That is not an email address.");
    }
    let Some(domain) = url_domain(email) else {
        bail!("That is not an email address.");
    };
    let fastmail = || {
        Some(Discovered {
            session_url: FASTMAIL_SESSION.to_string(),
            fastmail: true,
            foreign: None,
        })
    };
    if crate::jmap::is_fastmail_address(email) {
        return Ok(fastmail());
    }
    // Well-known providers that do not offer JMAP (Gmail, Microsoft, iCloud, Zoho, etc.).
    if crate::discover::known(email).is_some() {
        return Ok(None);
    }
    let srv_name = format!("_jmap._tcp.{domain}");
    let (mx, domain_srv) = std::thread::scope(|scope| {
        let srv_handle = scope.spawn(|| srv_of(&srv_name));
        let mx = mx_of(&domain);
        let srv = srv_handle.join().unwrap_or_default();
        (mx, srv)
    });
    if mx
        .first()
        .is_some_and(|host| under(host.trim_end_matches('.'), FASTMAIL_MX))
    {
        return Ok(fastmail());
    }
    // Custom domains hosted by Google Workspace, Microsoft 365, iCloud+, or Zoho do not
    // offer JMAP unless the domain explicitly publishes a `_jmap._tcp` SRV record.
    if domain_srv.is_empty()
        && imap_host.is_none()
        && mx
            .first()
            .is_some_and(|host| is_known_non_jmap_host(host.trim_end_matches('.')))
    {
        return Ok(None);
    }
    let (srv_urls, fallback_urls) = candidates_from(&domain, &domain_srv, &mx, imap_host, srv_of);
    let found = probe_first(srv_urls, probe.clone()).or_else(|| probe_first(fallback_urls, probe));
    Ok(found.map(|session_url| {
        let fastmail = session_url == FASTMAIL_SESSION;
        Discovered {
            foreign: (!fastmail)
                .then(|| crate::jmap::foreign_host(&session_url, email))
                .flatten(),
            fastmail,
            session_url,
        }
    }))
}

/// Builds the priority-ordered `(srv_urls, fallback_urls)` candidates to probe.
fn candidates_from(
    domain: &str,
    domain_srv: &[Service],
    mx: &[String],
    imap_host: Option<&str>,
    srv_of: &dyn Fn(&str) -> Vec<Service>,
) -> (Vec<String>, Vec<String>) {
    let mut srv_urls = Vec::new();
    for Service { host, port } in domain_srv {
        if let Some(host) = clean_dns_host(host) {
            let url = well_known_url(&host, *port);
            if !srv_urls.contains(&url) {
                srv_urls.push(url);
            }
        }
    }
    let mut fallback = Vec::new();
    let push = |fallback: &mut Vec<String>, url: String| {
        if fallback.len() < MAX_CANDIDATES && !srv_urls.contains(&url) && !fallback.contains(&url) {
            fallback.push(url);
        }
    };
    push(&mut fallback, well_known_url(domain, 443));
    push(
        &mut fallback,
        well_known_url(&format!("mail.{domain}"), 443),
    );
    push(
        &mut fallback,
        well_known_url(&format!("jmap.{domain}"), 443),
    );
    push(
        &mut fallback,
        well_known_url(&format!("webmail.{domain}"), 443),
    );
    if let Some(host) = imap_host.and_then(clean_dns_host)
        && !is_known_non_jmap_host(&host)
    {
        push(&mut fallback, well_known_url(&host, 443));
    }
    let mut mx_hosts = Vec::new();
    for raw in mx {
        if let Some(host) = clean_dns_host(raw)
            && !is_known_non_jmap_host(&host)
            && !mx_hosts.contains(&host)
        {
            mx_hosts.push(host);
            if mx_hosts.len() >= 2 {
                break;
            }
        }
    }
    for host in &mx_hosts {
        push(&mut fallback, well_known_url(host, 443));
    }
    // Custom domains hosted on a JMAP provider (e.g. MX is `mx1.provider.example`):
    // check the hosting provider's `_jmap._tcp` SRV and standard JMAP hosts.
    let mut provider_domains = Vec::new();
    for host in mx_hosts
        .first()
        .into_iter()
        .cloned()
        .chain(imap_host.and_then(clean_dns_host))
    {
        if is_known_non_jmap_host(&host) {
            continue;
        }
        for parent in provider_parents(&host, domain) {
            if !is_known_non_jmap_host(&parent) && !provider_domains.contains(&parent) {
                provider_domains.push(parent);
            }
        }
    }
    for provider in provider_domains {
        if fallback.len() >= MAX_CANDIDATES {
            break;
        }
        for Service { host, port } in srv_of(&format!("_jmap._tcp.{provider}")) {
            if let Some(host) = clean_dns_host(&host) {
                push(&mut fallback, well_known_url(&host, port));
            }
        }
        push(
            &mut fallback,
            well_known_url(&format!("jmap.{provider}"), 443),
        );
        push(
            &mut fallback,
            well_known_url(&format!("mail.{provider}"), 443),
        );
        push(&mut fallback, well_known_url(&provider, 443));
    }
    (srv_urls, fallback)
}

/// Probes `urls` concurrently and returns the first (highest-priority) match as soon as
/// every higher-priority candidate has finished without matching.
fn probe_first(urls: Vec<String>, probe: Probe) -> Option<String> {
    if urls.is_empty() {
        return None;
    }
    if urls.len() == 1 {
        return probe(&urls[0]);
    }
    let count = urls.len();
    let (tx, rx) = std::sync::mpsc::channel();
    for (index, url) in urls.into_iter().enumerate() {
        let tx = tx.clone();
        let probe = probe.clone();
        std::thread::spawn(move || {
            let _ = tx.send((index, probe(&url)));
        });
    }
    drop(tx);
    let mut done: Vec<Option<Option<String>>> = vec![None; count];
    let mut next = 0;
    while let Ok((index, found)) = rx.recv() {
        done[index] = Some(found);
        while next < count {
            match &done[next] {
                Some(Some(url)) => return Some(url.clone()),
                Some(None) => next += 1,
                None => break,
            }
        }
    }
    None
}

fn probe_agent() -> ureq::Agent {
    crate::http::agent(
        crate::http::settings()
            .https_only(true)
            .max_redirects(0)
            .http_status_as_error(false)
            .timeout_connect(Some(PROBE_TIMEOUT))
            .timeout_global(Some(PROBE_TIMEOUT))
            .build(),
    )
}

/// Checks whether a JMAP server answers at `url` without credentials: a 200 JSON session
/// containing `urn:ietf:params:jmap:core`, or a 401 requesting authentication. Follows at
/// most `MAX_REDIRECTS` redirects (HTTPS only when `require_https`). Returns the final URL
/// that answered.
fn probe_url_with(agent: &ureq::Agent, url: &str, require_https: bool) -> Option<String> {
    let mut current = url.to_string();
    for _ in 0..=MAX_REDIRECTS {
        let response = agent
            .get(&current)
            .header("Accept", "application/json")
            .call()
            .ok()?;
        let status = response.status().as_u16();
        if status == 200 {
            let mut body = Vec::new();
            let read_ok = response
                .into_body()
                .into_reader()
                .take(MAX_SESSION_BYTES + 1)
                .read_to_end(&mut body)
                .is_ok()
                && body.len() as u64 <= MAX_SESSION_BYTES;
            if read_ok
                && serde_json::from_slice::<serde_json::Value>(&body)
                    .ok()
                    .is_some_and(|session| {
                        session
                            .get("capabilities")
                            .and_then(|c| c.as_object())
                            .is_some_and(|c| c.contains_key(CORE_CAPABILITY))
                    })
            {
                return Some(current);
            }
            return None;
        }
        if (300..400).contains(&status) {
            let location = response
                .headers()
                .get("location")
                .and_then(|v| v.to_str().ok())?;
            let next = url::Url::parse(&current).ok()?.join(location).ok()?;
            if !valid_probe_url(&next, require_https) {
                return None;
            }
            current = next.to_string();
            continue;
        }
        if status == 401 {
            return Some(current);
        }
        return None;
    }
    None
}

fn well_known_url(host: &str, port: u16) -> String {
    match port {
        443 => format!("https://{host}/.well-known/jmap"),
        port => format!("https://{host}:{port}/.well-known/jmap"),
    }
}

fn url_domain(email: &str) -> Option<String> {
    let (_, domain) = email.trim().rsplit_once('@')?;
    clean_dns_host(domain)
}

fn clean_dns_host(host: &str) -> Option<String> {
    let host = host.trim().trim_end_matches('.').to_ascii_lowercase();
    let plain = crate::servers::is_host(&host) && host.parse::<std::net::IpAddr>().is_err();
    plain.then_some(host)
}

fn under(host: &str, domain: &str) -> bool {
    let host = host.to_ascii_lowercase();
    host == domain
        || host
            .strip_suffix(domain)
            .is_some_and(|rest| rest.ends_with('.'))
}

/// Parent/registrable domains of `host` (e.g. `mx1.mail.provider.org` ->
/// `["mail.provider.org", "provider.org"]`), excluding `own_domain`.
fn provider_parents(host: &str, own_domain: &str) -> Vec<String> {
    let mut out = Vec::new();
    let org = crate::mail::organisation(host);
    if let Some((_, parent)) = host.split_once('.')
        && parent != own_domain
        && org.as_deref().is_some_and(|org| under(parent, org))
        && clean_dns_host(parent).is_some()
    {
        out.push(parent.to_string());
    }
    if let Some(org) = org
        && org != own_domain
        && !out.contains(&org)
        && clean_dns_host(&org).is_some()
    {
        out.push(org);
    }
    out
}

fn is_known_non_jmap_host(host: &str) -> bool {
    const NON_JMAP: &[&str] = &[
        "google.com",
        "googlemail.com",
        "gmail.com",
        "outlook.com",
        "mx.microsoft",
        "office365.com",
        "hotmail.com",
        "mail.icloud.com",
        "icloud.com",
        "mail.me.com",
        "zoho.com",
        "zoho.eu",
        "zoho.in",
        "zoho.com.au",
        "zoho.jp",
        "zohocloud.ca",
        "zoho.sa",
        "yahoo.com",
        "aol.com",
        "gmx.com",
        "gmx.net",
        "mail.com",
        "yandex.com",
        "yandex.ru",
    ];
    NON_JMAP.iter().any(|domain| under(host, domain))
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::io::Write as _;
    use std::net::TcpListener;

    #[test]
    fn normalize_jmap_url_accepts_hosts_origins_and_full_urls() {
        assert_eq!(
            normalize_jmap_url("mail.example.org").unwrap(),
            "https://mail.example.org/.well-known/jmap"
        );
        assert_eq!(
            normalize_jmap_url("  mail.example.org:8443  ").unwrap(),
            "https://mail.example.org:8443/.well-known/jmap"
        );
        assert_eq!(
            normalize_jmap_url("mail.example.org/jmap/session").unwrap(),
            "https://mail.example.org/jmap/session"
        );
        assert_eq!(
            normalize_jmap_url("https://mail.example.org").unwrap(),
            "https://mail.example.org/.well-known/jmap"
        );
        assert_eq!(
            normalize_jmap_url("https://mail.example.org/").unwrap(),
            "https://mail.example.org/.well-known/jmap"
        );
        assert_eq!(
            normalize_jmap_url("https://mail.example.org/jmap/session").unwrap(),
            "https://mail.example.org/jmap/session"
        );
        assert_eq!(
            normalize_jmap_url("https://api.fastmail.com/jmap/session").unwrap(),
            "https://api.fastmail.com/jmap/session"
        );
    }

    #[test]
    fn normalize_jmap_url_rejects_empty_http_and_invalid_inputs() {
        assert_eq!(normalize_jmap_url(""), Err(JmapUrlError::Empty));
        assert_eq!(normalize_jmap_url("   "), Err(JmapUrlError::Empty));
        assert_eq!(
            normalize_jmap_url("http://mail.example.org/jmap/session"),
            Err(JmapUrlError::NotHttps)
        );
        assert_eq!(
            normalize_jmap_url("HTTP://mail.example.org"),
            Err(JmapUrlError::NotHttps)
        );
        assert_eq!(
            normalize_jmap_url("ftp://mail.example.org"),
            Err(JmapUrlError::NotHttps)
        );
        assert_eq!(
            normalize_jmap_url("https://user:pass@mail.example.org/jmap/session"),
            Err(JmapUrlError::Invalid)
        );
        assert_eq!(
            normalize_jmap_url("mail example.org"),
            Err(JmapUrlError::Invalid)
        );
    }

    #[test]
    fn discovery_checks_srv_jmap_subdomain_imap_host_mx_and_provider_domain() {
        let (srv_urls, fallback) = candidates_from(
            "acme.example",
            &[Service {
                host: "jmap-srv.acme.example".into(),
                port: 8443,
            }],
            &["mx1.mailhost.org".into()],
            Some("imap.mailhost.org"),
            &|name| {
                if name == "_jmap._tcp.mailhost.org" {
                    vec![Service {
                        host: "api.mailhost.org".into(),
                        port: 443,
                    }]
                } else {
                    Vec::new()
                }
            },
        );
        assert_eq!(
            srv_urls,
            vec!["https://jmap-srv.acme.example:8443/.well-known/jmap"]
        );
        assert_eq!(
            fallback,
            vec![
                "https://acme.example/.well-known/jmap",
                "https://mail.acme.example/.well-known/jmap",
                "https://jmap.acme.example/.well-known/jmap",
                "https://webmail.acme.example/.well-known/jmap",
                "https://imap.mailhost.org/.well-known/jmap",
                "https://mx1.mailhost.org/.well-known/jmap",
                "https://api.mailhost.org/.well-known/jmap",
                "https://jmap.mailhost.org/.well-known/jmap",
                "https://mail.mailhost.org/.well-known/jmap",
                "https://mailhost.org/.well-known/jmap",
            ]
        );
    }

    #[test]
    fn discovery_prefers_srv_and_skips_fastmail_and_known_non_jmap_network_probes() {
        let probed = Arc::new(std::sync::Mutex::new(Vec::<String>::new()));
        let record = |list: Arc<std::sync::Mutex<Vec<String>>>| {
            Arc::new(move |url: &str| {
                list.lock().unwrap().push(url.to_string());
                None
            })
        };
        // Fastmail domains resolve immediately with zero probes.
        let fastmail = discover_jmap_with(
            "jo@fastmail.com",
            None,
            &|_| panic!("no DNS needed"),
            &|_| panic!("no SRV needed"),
            record(probed.clone()),
        )
        .unwrap()
        .unwrap();
        assert!(fastmail.fastmail);
        assert_eq!(fastmail.session_url, FASTMAIL_SESSION);
        assert!(probed.lock().unwrap().is_empty());

        // Known non-JMAP providers resolve to None with zero probes.
        for addr in [
            "jo@gmail.com",
            "jo@outlook.com",
            "jo@icloud.com",
            "jo@zoho.com",
        ] {
            let found = discover_jmap_with(
                addr,
                None,
                &|_| panic!("no DNS needed"),
                &|_| panic!("no SRV needed"),
                record(probed.clone()),
            )
            .unwrap();
            assert_eq!(found, None, "{addr}");
        }
        assert!(probed.lock().unwrap().is_empty());

        // Custom domain on a non-Fastmail JMAP provider via MX parent SRV.
        let found = discover_jmap_with(
            "alice@customdomain.org",
            None,
            &|_| vec!["mx1.jmap-provider.net".into()],
            &|name| {
                if name == "_jmap._tcp.jmap-provider.net" {
                    vec![Service {
                        host: "jmap.jmap-provider.net".into(),
                        port: 443,
                    }]
                } else {
                    Vec::new()
                }
            },
            Arc::new(|url| {
                (url == "https://jmap.jmap-provider.net/.well-known/jmap")
                    .then(|| "https://jmap.jmap-provider.net/jmap/session".to_string())
            }),
        )
        .unwrap()
        .unwrap();
        assert!(!found.fastmail);
        assert_eq!(
            found.session_url,
            "https://jmap.jmap-provider.net/jmap/session"
        );
        assert_eq!(found.foreign.as_deref(), Some("jmap.jmap-provider.net"));
    }

    #[test]
    fn probe_first_respects_priority_order_under_concurrency() {
        let urls = vec![
            "https://slow-miss.example/.well-known/jmap".to_string(),
            "https://winner.example/.well-known/jmap".to_string(),
            "https://fast-lower.example/.well-known/jmap".to_string(),
        ];
        let found = probe_first(
            urls,
            Arc::new(|url| {
                if url.contains("slow-miss") {
                    std::thread::sleep(Duration::from_millis(60));
                    None
                } else if url.contains("winner") {
                    std::thread::sleep(Duration::from_millis(30));
                    Some("https://winner.example/jmap/session".into())
                } else {
                    Some("https://fast-lower.example/jmap/session".into())
                }
            }),
        );
        assert_eq!(
            found.as_deref(),
            Some("https://winner.example/jmap/session")
        );
    }

    fn serve_once(responses: Vec<String>) -> (u16, std::thread::JoinHandle<()>) {
        let listener = TcpListener::bind("127.0.0.1:0").unwrap();
        let port = listener.local_addr().unwrap().port();
        let handle = std::thread::spawn(move || {
            for response in responses {
                let (mut stream, _) = listener.accept().unwrap();
                let mut req = Vec::new();
                let mut chunk = [0u8; 1024];
                while !req.windows(4).any(|end| end == b"\r\n\r\n") {
                    let read = stream.read(&mut chunk).unwrap_or(0);
                    if read == 0 {
                        break;
                    }
                    req.extend_from_slice(&chunk[..read]);
                }
                let _ = stream.write_all(response.as_bytes());
                let _ = stream.shutdown(std::net::Shutdown::Write);
            }
        });
        (port, handle)
    }

    fn http_response(status: &str, headers: &str, body: &str) -> String {
        format!(
            "HTTP/1.1 {status}\r\n{headers}Content-Length: {}\r\n\r\n{body}",
            body.len()
        )
    }

    #[test]
    fn probe_url_accepts_200_jmap_401_and_redirects_and_rejects_html() {
        let agent = crate::http::agent(
            crate::http::settings()
                .max_redirects(0)
                .http_status_as_error(false)
                .timeout_global(Some(Duration::from_secs(5)))
                .build(),
        );
        // 200 with JMAP capabilities.
        let body = r#"{"capabilities":{"urn:ietf:params:jmap:core":{}}}"#;
        let (port, server) = serve_once(vec![http_response(
            "200 OK",
            "Content-Type: application/json\r\n",
            body,
        )]);
        let url = format!("http://127.0.0.1:{port}/.well-known/jmap");
        assert_eq!(probe_url_with(&agent, &url, false), Some(url));
        server.join().unwrap();

        // 301 redirect -> 401 session endpoint returns the redirected URL.
        let (port, server) = serve_once(vec![
            http_response("301 Moved Permanently", "Location: /jmap/session\r\n", ""),
            http_response("401 Unauthorized", "", ""),
        ]);
        let start = format!("http://127.0.0.1:{port}/.well-known/jmap");
        let end = format!("http://127.0.0.1:{port}/jmap/session");
        assert_eq!(probe_url_with(&agent, &start, false), Some(end));
        server.join().unwrap();

        // 200 HTML page is rejected.
        let (port, server) = serve_once(vec![http_response(
            "200 OK",
            "Content-Type: text/html\r\n",
            "<html>hi</html>",
        )]);
        let url = format!("http://127.0.0.1:{port}/.well-known/jmap");
        assert_eq!(probe_url_with(&agent, &url, false), None);
        server.join().unwrap();

        // Redirect loop (> MAX_REDIRECTS) is rejected.
        let (port, server) = serve_once(
            (0..=MAX_REDIRECTS)
                .map(|_| http_response("302 Found", "Location: /.well-known/jmap\r\n", ""))
                .collect(),
        );
        let url = format!("http://127.0.0.1:{port}/.well-known/jmap");
        assert_eq!(probe_url_with(&agent, &url, false), None);
        server.join().unwrap();

        // Redirect to plain HTTP is rejected when HTTPS is required.
        let (port, server) = serve_once(vec![http_response(
            "302 Found",
            "Location: http://evil.example/jmap/session\r\n",
            "",
        )]);
        let url = format!("http://127.0.0.1:{port}/.well-known/jmap");
        assert_eq!(probe_url_with(&agent, &url, true), None);
        server.join().unwrap();
    }
}
