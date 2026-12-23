# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Vaihda JMAPiin
accounts-convert-wait = Viimeistele ensin luonnokset ja odottavat muutokset.
accounts-convert-later = Poista ensin ajastetut ja torkutetut viestit.
accounts-convert-failed = Vaihto ei onnistunut. IMAP on ennallaan.
accounts-convert-busy = Edellinen vaihto on vielä kesken. Yritä hetken päästä uudelleen.
accounts-convert-restart = Käynnistä Nimbra uudelleen, jotta edellinen vaihto valmistuu, ja yritä sitten uudestaan.
accounts-convert-save = Vaihto keskeytyi. IMAP-tiedot säilytettiin.
accounts-check-jmap = Tarkista JMAP-tuki
accounts-checking-jmap = Tarkistetaan JMAP-tukea…
accounts-jmap-missing = Tämä palvelin ei tarjoa JMAPia.
accounts-jmap-unreachable = Palvelimeen ei saatu yhteyttä JMAP-tuen tarkistamiseksi.
accounts-jmap-found = Tämä palvelin tarjoaa myös JMAPin.
accounts-protocol = Protokolla

accounts-no-microsoft = Tämä tili kirjautuu Microsoftilla, jota ei ole määritetty tässä { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Gmail-tilin lisääminen vaatii ensin Google-kirjautumisen määrittämisen.
accounts-sign-in-other = Kirjaudu toiselle tilille selaimessa.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Tiliä ei lisätty: { $error }
accounts-already-there = Tili on jo Nimbrassa.
accounts-picture-not-yet = Nimbra ei voi vielä tallentaa kuvaa tälle tilille. Yritä hetken päästä uudelleen.
# The button of the file picker for an account’s picture.
accounts-choose = Valitse
accounts-continues-in-browser = Nimbra jatkaa pääikkunassaan ja selaimessasi.
accounts-allow-profile = Salli profiilisi käyttö selaimessa ja palaa sitten.
accounts-photo-not-added = Kuvaa ei lisätty: { $error }
accounts-allow-deletion = Salli pysyvä poistaminen selaimessa ja palaa sitten.
accounts-nothing-deleted = Mitään ei poistettu: { $error }
accounts-cleared = Tässä { -device } säilytetyt viestit tyhjennettiin. Ne ladataan uudelleen tarpeen mukaan.
accounts-still-sending = Tältä tililtä lähetetään vielä viestiä. Kirjaudu ulos uudelleen hetken päästä.
# { $email } is the account’s address.
accounts-removed = Poistettu: { $email }. Sen viestejä ei enää säilytetä tässä { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } on pois päältä. Laita se takaisin päälle kohdassa Asetukset › Tilit.
accounts-still-sending-off = Tältä tililtä lähetetään vielä viestiä. Laita se pois päältä uudelleen hetken päästä.
accounts-signed-out-other = Kirjauduit ulos tililtä. Sen viestejä ei enää säilytetä tässä { -device }.
accounts-signed-out = Kirjauduit ulos. Tässä { -device } säilytetyt viestit poistettiin.
accounts-picture-not-opened = Nimbra ei voinut avata tiedostoa. Valitse toinen kuva.
accounts-picture-not-read = Nimbra ei voinut lukea tiedostoa. Valitse toinen kuva.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Yksityinen oletuksena.
accounts-add-inbox = Lisää postilaatikko
accounts-add-another-inbox = Lisää toinen postilaatikko
accounts-another-address = Muu osoite
accounts-close = Sulje
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Tilit
accounts-add-account = Lisää tili
accounts-card-google = Gmail ja Google Workspace. Kirjaudu Googlen sivulla.
accounts-card-google-app-password = Gmail Google-tilisi sovellussalasanalla.
accounts-card-microsoft = Outlook.com, Hotmail ja Microsoft 365. Kirjaudu Microsoftin sivulla.
accounts-card-other = Fastmail, iCloud, Zoho tai oma verkkotunnuksesi. Nimbra löytää palvelimet.
accounts-fastmail-title = Fastmail kirjautuu API-tunnuksella
accounts-fastmail-body = Luo sellainen Fastmailin asetuksissa ja anna sille pääsy kohtiin Mail ja Email submission, jotta Nimbra voi lähettää viestejä. Salasanasi pysyy Fastmaililla.
accounts-jmap-title = Tällä palvelimella on JMAP
accounts-jmap-body = Kirjaudu salasanallasi. Jos palveluntarjoajasi tarjoaa sovellussalasanoja tai API-avaimia, myös ne toimivat.
accounts-jmap-foreign = Osoitteelle { $asked } ilmoitettu JMAP-palvelin on { $name }, joka kuuluu toiselle organisaatiolle. Joku saattaa esiintyä palveluntarjoajanasi saadakseen salasanasi. Jatka sillä palvelimella vain, jos palveluntarjoajasi on antanut sen sinulle.
accounts-make-api-token = Luo API-tunnus
accounts-google-review-title = Google tarkistaa vielä Nimbraa
accounts-google-review-body = Siihen asti lisää Gmail sovellussalasanalla. Se vie minuutin ja vaatii, että kaksivaiheinen vahvistus on käytössä.
accounts-make-app-password = Luo sovellussalasana
accounts-make-app-specific-password = Luo sovelluskohtainen salasana
accounts-step-by-step = Vaihe vaiheelta
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Käytätkö mieluummin IMAPia?
accounts-use-password-instead = Käytä salasanaa
accounts-use-imap-instead = Käytä IMAPia
accounts-takes-tokens = Tämä palvelin hyväksyy myös API-tunnuksia.
accounts-use-token-instead = Käytä API-tunnusta
accounts-has-jmap = Tällä palvelimella on myös JMAP.
accounts-use-jmap-instead = Käytä JMAPia
accounts-manual-prompt = Tiedätkö palvelimen asetukset?
accounts-manual-setup = Määritä käsin

## The form’s fields and buttons.

accounts-email = Sähköposti
accounts-password = Salasana
accounts-app-password = Sovellussalasana
accounts-api-token = API-tunnus
accounts-user-name = Käyttäjänimi
accounts-jmap-server = JMAP-palvelin
accounts-incoming = Saapuva (IMAP)
accounts-outgoing = Lähtevä (SMTP)
accounts-port = Portti
accounts-security = Suojaus
accounts-smtp-own-login = Käytä lähtevän postin palvelimelle (SMTP) eri kirjautumistietoja
accounts-password-hint = Salasana tai sovellussalasana
accounts-username-hint = Yleensä osoitteesi
# The Gmail form’s app password field.
accounts-app-password-hint = 16 kirjainta Googlelta
accounts-token-hint = Liitä tunnus tähän
accounts-secret-hint = Salasana, sovellussalasana tai API-avain
accounts-back = Takaisin
accounts-help = Ohje
accounts-checking = Tarkistetaan…
accounts-add = Lisää

## What the form says under its fields.

accounts-finish-microsoft = Viimeistele Microsoft-kirjautuminen selaimessa…
accounts-checking-token = Etsitään palvelinta ja tarkistetaan tunnusta…
accounts-checking-jmap-password = Etsitään palvelinta ja tarkistetaan salasanaa…
accounts-checking-password = Etsitään palvelimia ja tarkistetaan salasanaa…
accounts-kept-token = Tallessa { $os ->
        [macos] Macisi Avainnipussa
        [windows] Windowsin Tunnistetietojen hallinnassa
       *[linux] kirjautumisavainnipussasi
    }. Voit perua sen Fastmailissa milloin tahansa.
accounts-kept-jmap = Tallessa { $os ->
        [macos] Avainnipussasi
        [windows] Windowsin Tunnistetietojen hallinnassa
       *[linux] kirjautumisavainnipussasi
    }. Kaksivaiheinen kirjautuminen vaatii sovellussalasanan tai API-avaimen.
accounts-kept-password = Tallessa { $os ->
        [macos] Macisi Avainnipussa
        [windows] Windowsin Tunnistetietojen hallinnassa
       *[linux] kirjautumisavainnipussasi
    }. Kaksivaiheinen kirjautuminen vaatii sovellussalasanan.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra ei löytänyt tämän tilin palvelimia. Tarkista ne yllä.
accounts-whole-address = Kirjoita koko sähköpostiosoitteesi.
accounts-paste-token = Liitä API-tunnus.
accounts-type-password = Kirjoita tilin salasana.
accounts-smtp-login-missing = Kirjoita lähtevän postin palvelimen käyttäjänimi ja salasana.
accounts-smtp-login-refused = Lähtevän postin (SMTP) palvelin ei hyväksynyt käyttäjänimeään ja salasanaansa.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Palvelun { $provider } tilit vaativat palvelun oman kirjautumisen, jota Nimbrassa ei vielä ole.
accounts-microsoft-off = Microsoft-kirjautuminen ei ole käytössä tässä esiversiossa.
accounts-microsoft-unreachable = Microsoftin sähköpostipalvelimeen ei saatu yhteyttä. Tarkista yhteys ja yritä uudelleen.
accounts-no-jmap = Nimbra ei löytänyt tälle osoitteelle JMAP-palvelinta. Tarkista osoite tai lisää se salasanalla kohdassa Muu osoite.
accounts-jmap-not-found = Nimbra ei löytänyt tälle osoitteelle JMAP-palvelinta. Kirjoita sen osoite yllä tai vaihda IMAPiin.
accounts-jmap-server-missing = Kirjoita JMAP-palvelimen osoite.
accounts-jmap-server-https = JMAP-palvelimen on käytettävä HTTPS:ää.
accounts-jmap-server-invalid = Tämä ei ole kelvollinen JMAP-palvelimen osoite.
accounts-google-app-password-only = Kirjoita Google-tilisi sovellussalasana. Nimbra ei vielä voi käyttää Google-kirjautumista uusille tileille.
accounts-server-unreachable = Palvelimeen ei saatu yhteyttä. Tarkista yhteys ja yritä uudelleen.
accounts-icloud-custom-domain = iCloud kirjaa oman verkkotunnuksesi osoitteen sisään iCloud-osoitteellasi, ei tällä. Kirjoita se alle käyttäjänimeksi (se päättyy @icloud.com, @me.com tai @mac.com) ja käytä sovelluskohtaista salasanaa osoitteesta account.apple.com.
accounts-use-app-password-google = Käytä Google-tilisi sovellussalasanaa, älä Google-salasanaasi.
accounts-use-app-password-yahoo = Yahoo hyväksyy tässä vain sovellussalasanan, ei Yahoo-salasanaasi. Luo sellainen Yahoon tilin suojausasetuksissa ja liitä se tähän.
accounts-use-app-password-aol = AOL hyväksyy tässä vain sovellussalasanan, ei AOL-salasanaasi. Luo sellainen AOL:n tilin suojausasetuksissa ja liitä se tähän.
accounts-use-app-password-apple = iCloud hyväksyy tässä vain sovelluskohtaisen salasanan, ei Apple-tilisi salasanaa. Luo sellainen osoitteessa account.apple.com kohdassa Kirjautuminen ja suojaus ja liitä se tähän.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Se vastasi: ”{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Saapuvan postin (IMAP) palvelin ei hyväksynyt salasanaa.{ $reason } Tarkista, että IMAP on tilillä käytössä, ja käytä sovellussalasanaa, jos kaksivaiheinen kirjautuminen on päällä.
       *[outgoing] Lähtevän postin (SMTP) palvelin ei hyväksynyt salasanaa.{ $reason } Tarkista, että IMAP on tilillä käytössä, ja käytä sovellussalasanaa, jos kaksivaiheinen kirjautuminen on päällä.
    }
accounts-server-not-reached = { $which ->
        [incoming] Saapuvan postin (IMAP) palvelimeen ei saatu yhteyttä. Tarkista sen nimi ja portti.
       *[outgoing] Lähtevän postin (SMTP) palvelimeen ei saatu yhteyttä. Tarkista sen nimi ja portti.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Saapuvan postin (IMAP) palvelin: { $error }
       *[outgoing] Lähtevän postin (SMTP) palvelin: { $error }
    }
accounts-port-number = { $which ->
        [incoming] Saapuvan postin portti on numero, kuten 993 tai 465.
       *[outgoing] Lähtevän postin portti on numero, kuten 993 tai 465.
    }
accounts-already-with-google = Osoite on jo Nimbrassa Google-kirjautumisella.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Saapuvan postin (IMAP) palvelimen varmenne on toiselle nimelle: { $name }. Nimbra voi käyttää sitä nimeä ja tarkistaa varmenteen tavalliseen tapaan.
       *[outgoing] Lähtevän postin (SMTP) palvelimen varmenne on toiselle nimelle: { $name }. Nimbra voi käyttää sitä nimeä ja tarkistaa varmenteen tavalliseen tapaan.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Saapuvan postin (IMAP) palvelin osoitteelle { $asked } näytti varmenteen nimelle { $name }, joka kuuluu toiselle organisaatiolle. Joku saattaa esiintyä palveluntarjoajanasi saadakseen salasanasi. Jatka sillä nimellä vain, jos palveluntarjoajasi on antanut sen sinulle.
       *[outgoing] Lähtevän postin (SMTP) palvelin osoitteelle { $asked } näytti varmenteen nimelle { $name }, joka kuuluu toiselle organisaatiolle. Joku saattaa esiintyä palveluntarjoajanasi saadakseen salasanasi. Jatka sillä nimellä vain, jos palveluntarjoajasi on antanut sen sinulle.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Tämän tietokoneen saapuvan postin (IMAP) palvelimella ({ $host }) on oma varmenne, kuten Proton Mail Bridgellä. Luota siihen vain, jos olet ottanut tällaisen ohjelman käyttöön. SHA-256: { $fingerprint }
       *[outgoing] Tämän tietokoneen lähtevän postin (SMTP) palvelimella ({ $host }) on oma varmenne, kuten Proton Mail Bridgellä. Luota siihen vain, jos olet ottanut tällaisen ohjelman käyttöön. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Käytä nimeä { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Luota tähän varmenteeseen
accounts-incoming-port-a11y = Portti, Saapuva (IMAP)
accounts-outgoing-port-a11y = Portti, Lähtevä (SMTP)
accounts-incoming-security-a11y = Suojaus, Saapuva (IMAP)
accounts-outgoing-security-a11y = Suojaus, Lähtevä (SMTP)
accounts-outgoing-user-name-a11y = Käyttäjänimi, Lähtevä (SMTP)
accounts-outgoing-password-a11y = Salasana, Lähtevä (SMTP)
