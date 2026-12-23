# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Treci la JMAP
accounts-convert-wait = Finalizați mai întâi ciornele și modificările în așteptare.
accounts-convert-later = Eliminați mai întâi trimiterile programate și mesajele amânate.
accounts-convert-failed = Trecerea nu a reușit. IMAP rămâne neschimbat.
accounts-convert-busy = Trecerea anterioară încă se finalizează. Încercați din nou peste câteva momente.
accounts-convert-restart = Reporniți Nimbra pentru a finaliza trecerea anterioară, apoi încercați din nou.
accounts-convert-save = Trecerea a fost întreruptă. Datele IMAP au fost păstrate.
accounts-check-jmap = Căutați JMAP
accounts-checking-jmap = Se caută JMAP…
accounts-jmap-missing = Acest server nu oferă JMAP.
accounts-jmap-unreachable = Serverul nu a putut fi contactat pentru a căuta JMAP.
accounts-jmap-found = Acest server oferă și JMAP.
accounts-protocol = Protocol

accounts-no-microsoft = Acest cont se conectează cu Microsoft, care nu este configurat pe acest { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Pentru a adăuga un cont Gmail, configurați mai întâi conectarea cu Google.
accounts-sign-in-other = Conectați-vă la celălalt cont în browser.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Niciun cont nu a fost adăugat: { $error }
accounts-already-there = Contul este deja în Nimbra.
accounts-picture-not-yet = Nimbra nu poate păstra încă o poză pentru acest cont. Încercați din nou peste câteva momente.
# The button of the file picker for an account’s picture.
accounts-choose = Alege
accounts-continues-in-browser = Nimbra continuă în fereastra principală și în browser.
accounts-allow-profile = Permiteți accesul la profil în browser, apoi reveniți.
accounts-photo-not-added = Poza nu a fost adăugată: { $error }
accounts-allow-deletion = Permiteți ștergerea definitivă în browser, apoi reveniți.
accounts-nothing-deleted = Nu s-a șters nimic: { $error }
accounts-cleared = Mesajele păstrate pe acest { -device } au fost șterse. Se descarcă din nou la nevoie.
accounts-still-sending = Un mesaj din acest cont încă se trimite. Deconectați-vă din nou peste câteva momente.
# { $email } is the account’s address.
accounts-removed = { $email } a fost eliminat. Mesajele lui au fost șterse de pe acest { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } a fost dezactivat. Îl puteți activa din nou în Setări › Conturi.
accounts-still-sending-off = Un mesaj din acest cont încă se trimite. Dezactivați-l din nou peste câteva momente.
accounts-signed-out-other = V-ați deconectat de la acel cont. Mesajele lui au fost șterse de pe acest { -device }.
accounts-signed-out = V-ați deconectat. Mesajele păstrate pe acest { -device } au fost șterse.
accounts-picture-not-opened = Nimbra nu a putut deschide fișierul. Alegeți altă poză.
accounts-picture-not-read = Nimbra nu a putut citi fișierul. Alegeți altă poză.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privat în mod implicit.
accounts-add-inbox = Adaugă un inbox
accounts-add-another-inbox = Adaugă alt inbox
accounts-another-address = Altă adresă
accounts-close = Închide
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Conturi
accounts-add-account = Adaugă un cont
accounts-card-google = Gmail și Google Workspace. Conectare pe pagina Google.
accounts-card-google-app-password = Gmail, cu o parolă de aplicație din contul Google.
accounts-card-microsoft = Outlook.com, Hotmail și Microsoft 365. Conectare pe pagina Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho sau domeniul propriu. Nimbra găsește serverele.
accounts-fastmail-title = Fastmail se conectează cu un token API
accounts-fastmail-body = Creați unul în setările Fastmail, cu acces la Mail și la Email submission, ca Nimbra să poată trimite. Parola rămâne la Fastmail.
accounts-jmap-title = Acest server are JMAP
accounts-jmap-body = Conectați-vă cu parola. Dacă furnizorul oferă parole de aplicație sau chei API, merge și una dintre acestea.
accounts-jmap-foreign = Serverul JMAP indicat pentru { $asked } este { $name }, care aparține altei organizații. Poate cineva se dă drept furnizorul dumneavoastră ca să vă afle parola. Continuați cu acest server doar dacă vi l-a dat furnizorul dumneavoastră.
accounts-make-api-token = Creați un token API
accounts-google-review-title = Google încă verifică Nimbra
accounts-google-review-body = Până atunci, adăugați Gmail cu o parolă de aplicație. Durează un minut și necesită verificarea în doi pași activată.
accounts-make-app-password = Creați o parolă de aplicație
accounts-make-app-specific-password = Creați o parolă specifică aplicației
accounts-step-by-step = Pas cu pas
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Preferați IMAP?
accounts-use-password-instead = Folosiți o parolă
accounts-use-imap-instead = Folosiți IMAP
accounts-takes-tokens = Acest server acceptă și tokenuri API.
accounts-use-token-instead = Folosiți un token API
accounts-has-jmap = Acest server are și JMAP.
accounts-use-jmap-instead = Folosiți JMAP
accounts-manual-prompt = Cunoașteți setările serverului?
accounts-manual-setup = Configurați manual

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Parolă
accounts-app-password = Parolă de aplicație
accounts-api-token = Token API
accounts-user-name = Nume de utilizator
accounts-jmap-server = Server JMAP
accounts-incoming = Primire (IMAP)
accounts-outgoing = Trimitere (SMTP)
accounts-port = Port
accounts-security = Securitate
accounts-smtp-own-login = Folosiți altă autentificare pentru serverul de trimitere (SMTP)
accounts-password-hint = Parolă sau parolă de aplicație
accounts-username-hint = De obicei, adresa dvs.
# The Gmail form’s app password field.
accounts-app-password-hint = 16 litere de la Google
accounts-token-hint = Lipiți tokenul aici
accounts-secret-hint = Parolă, parolă de aplicație sau cheie API
accounts-back = Înapoi
accounts-help = Ajutor
accounts-checking = Se verifică…
accounts-add = Adaugă

## What the form says under its fields.

accounts-finish-microsoft = Finalizați conectarea cu Microsoft în browser…
accounts-checking-token = Se caută serverul și se verifică tokenul…
accounts-checking-jmap-password = Se caută serverul și se verifică parola…
accounts-checking-password = Se caută serverele și se verifică parola…
accounts-kept-token = Păstrat în { $os ->
        [macos] portcheiul Mac-ului
        [windows] Managerul de acreditări Windows
       *[linux] inelul de chei de autentificare
    }. Îl puteți revoca oricând din Fastmail.
accounts-kept-jmap = Păstrată în { $os ->
        [macos] portchei
        [windows] Managerul de acreditări Windows
       *[linux] inelul de chei de autentificare
    }. Conectarea în doi pași cere o parolă de aplicație sau o cheie API.
accounts-kept-password = Păstrată în { $os ->
        [macos] portcheiul Mac-ului
        [windows] Managerul de acreditări Windows
       *[linux] inelul de chei de autentificare
    }. Conectarea în doi pași cere o parolă de aplicație.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra nu a găsit serverele acestui cont. Verificați-le mai sus.
accounts-whole-address = Scrieți adresa de e-mail completă.
accounts-paste-token = Lipiți tokenul API.
accounts-type-password = Scrieți parola contului.
accounts-smtp-login-missing = Scrieți numele de utilizator și parola serverului de trimitere.
accounts-smtp-login-refused = Serverul de trimitere (SMTP) nu a acceptat numele său de utilizator și parola sa.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Conturile { $provider } cer conectarea prin { $provider }, pe care Nimbra nu o are încă.
accounts-microsoft-off = Conectarea cu Microsoft este dezactivată în această versiune de previzualizare.
accounts-microsoft-unreachable = Serverul de e-mail Microsoft nu a putut fi contactat. Verificați conexiunea și încercați din nou.
accounts-no-jmap = Nimbra nu a găsit un server JMAP pentru această adresă. Verificați adresa sau adăugați-o la Altă adresă, cu o parolă.
accounts-jmap-not-found = Nimbra nu a găsit un server JMAP pentru această adresă. Introduceți adresa lui mai sus sau treceți la IMAP.
accounts-jmap-server-missing = Scrieți adresa serverului JMAP.
accounts-jmap-server-https = Serverul JMAP trebuie să folosească HTTPS.
accounts-jmap-server-invalid = Aceasta nu este o adresă validă de server JMAP.
accounts-google-app-password-only = Scrieți o parolă de aplicație din contul Google. Nimbra nu poate folosi încă conectarea cu Google pentru conturi noi.
accounts-server-unreachable = Serverul nu a putut fi contactat. Verificați conexiunea și încercați din nou.
accounts-icloud-custom-domain = iCloud conectează o adresă de pe domeniul propriu cu adresa iCloud, nu cu aceasta. Scrieți-o mai jos la Nume de utilizator (se termină în @icloud.com, @me.com sau @mac.com) și folosiți o parolă specifică aplicației de pe account.apple.com.
accounts-use-app-password-google = Folosiți o parolă de aplicație din contul Google, nu parola Google.
accounts-use-app-password-yahoo = Yahoo acceptă aici doar o parolă de aplicație, nu parola Yahoo. Creați una în setările Account security din Yahoo și lipiți-o aici.
accounts-use-app-password-aol = AOL acceptă aici doar o parolă de aplicație, nu parola AOL. Creați una în setările Account security din AOL și lipiți-o aici.
accounts-use-app-password-apple = iCloud acceptă aici doar o parolă specifică aplicației, nu parola contului Apple. Creați una pe account.apple.com, la Conectare și securitate, și lipiți-o aici.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}A răspuns: „{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Serverul de primire (IMAP) nu a acceptat parola.{ $reason } Verificați dacă IMAP este activat pentru cont și, cu conectarea în doi pași, folosiți o parolă de aplicație.
       *[outgoing] Serverul de trimitere (SMTP) nu a acceptat parola.{ $reason } Verificați dacă IMAP este activat pentru cont și, cu conectarea în doi pași, folosiți o parolă de aplicație.
    }
accounts-server-not-reached = { $which ->
        [incoming] Serverul de primire (IMAP) nu a putut fi contactat. Verificați numele și portul.
       *[outgoing] Serverul de trimitere (SMTP) nu a putut fi contactat. Verificați numele și portul.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Serverul de primire (IMAP): { $error }
       *[outgoing] Serverul de trimitere (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Portul de primire este un număr, de exemplu 993 sau 465.
       *[outgoing] Portul de trimitere este un număr, de exemplu 993 sau 465.
    }
accounts-already-with-google = Adresa este deja în Nimbra, cu Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Certificatul serverului de primire (IMAP) este pentru alt nume: { $name }. Nimbra poate folosi acest nume și verifică certificatul ca de obicei.
       *[outgoing] Certificatul serverului de trimitere (SMTP) este pentru alt nume: { $name }. Nimbra poate folosi acest nume și verifică certificatul ca de obicei.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Serverul de primire (IMAP) pentru { $asked } a prezentat un certificat pentru { $name }, care aparține altei organizații. Poate cineva se dă drept furnizorul dumneavoastră ca să vă afle parola. Continuați cu acest nume doar dacă vi l-a dat furnizorul dumneavoastră.
       *[outgoing] Serverul de trimitere (SMTP) pentru { $asked } a prezentat un certificat pentru { $name }, care aparține altei organizații. Poate cineva se dă drept furnizorul dumneavoastră ca să vă afle parola. Continuați cu acest nume doar dacă vi l-a dat furnizorul dumneavoastră.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Serverul de primire (IMAP) de pe acest computer ({ $host }) are un certificat propriu, ca Proton Mail Bridge. Aveți încredere în el doar dacă ați configurat un astfel de program. SHA-256: { $fingerprint }
       *[outgoing] Serverul de trimitere (SMTP) de pe acest computer ({ $host }) are un certificat propriu, ca Proton Mail Bridge. Aveți încredere în el doar dacă ați configurat un astfel de program. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Folosiți { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Aveți încredere în acest certificat
accounts-incoming-port-a11y = Port, Primire (IMAP)
accounts-outgoing-port-a11y = Port, Trimitere (SMTP)
accounts-incoming-security-a11y = Securitate, Primire (IMAP)
accounts-outgoing-security-a11y = Securitate, Trimitere (SMTP)
accounts-outgoing-user-name-a11y = Nume de utilizator, Trimitere (SMTP)
accounts-outgoing-password-a11y = Parolă, Trimitere (SMTP)
