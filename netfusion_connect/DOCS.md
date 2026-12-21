# NetFusion Connect

Mit NetFusion Connect erreichen Sie Ihr Home Assistant von unterwegs unter einer eigenen Adresse,
z. B. `https://mustermann.nf-connect.de`. Eine Portfreigabe am Router oder ein VPN ist nicht nötig:
Das Add-on baut die Verbindung von Ihrem Zuhause aus zum NetFusion-Server auf.

Je nach Version können die Menüs in Home Assistant etwas anders heißen. Die englischen Namen stehen in Klammern.

## Einrichtung

Das Add-on ist noch nicht installiert? Der Installationsknopf steht in der
[Beschreibung auf GitHub](https://github.com/VharianJenkins/ha-addons#installation-in-kürze).

### 1. Home Assistant vorbereiten (einmalig)

Home Assistant nimmt Aufrufe über einen Proxy nur an, wenn der Proxy freigegeben ist.

**Ab Home Assistant 2026.8:**

1. *Einstellungen → System → Netzwerk → HTTP-Server* (Settings → System → Network → HTTP server) öffnen.
2. **X-Forwarded-For vertrauen** (Trust X-Forwarded-For) einschalten.
3. Bei **Vertrauenswürdige Proxys** (Trusted proxies) `172.30.33.0/24` hinzufügen. Vorhandene Einträge stehen lassen.
4. **Server-Port** (Server port) prüfen: Das Add-on braucht `8123`. Neue Installationen ab 2026.8 stehen auf `80`, dann auf `8123` ändern.
   Im Heimnetz öffnen Sie Home Assistant danach mit `:8123` am Ende, z. B. `http://homeassistant.local:8123`. Passen Sie auch die Adresse in der App an.
5. Speichern. Home Assistant startet neu.
6. **Innerhalb von 5 Minuten** (nach einem Portwechsel unter der neuen Adresse mit `:8123`) als Administrator anmelden und die neue Einstellung bestätigen.
   Sonst stellt Home Assistant den alten Stand wieder her.

**Vor 2026.8:** in `configuration.yaml` eintragen und Home Assistant neu starten. `http:` darf nur einmal vorkommen.

```yaml
http:
  use_x_forwarded_for: true
  trusted_proxies:
    - 172.30.33.0/24
```

### 2. Anmeldung absichern

Mit dem Start des Add-ons ist Ihre Anmeldeseite aus dem Internet erreichbar. Schalten Sie deshalb vorher ein:

- **Zwei-Faktor-Anmeldung** für alle Benutzer: Jeder schaltet sie im eigenen Profil ein (*Profil → Sicherheit*).
- **IP-Sperre nach Fehlversuchen.** Ab 2026.8 unter *Einstellungen → System → Netzwerk → HTTP-Server*:
  1. **IP-Sperre** (Enable IP banning) einschalten.
  2. **Unbegrenzte Anmeldeversuche** (Unlimited login attempts) **ausschalten**. Sonst wird nie jemand gesperrt.
  3. **Anmeldeversuche bis zur Sperre** (Login attempts before ban) auf `5` setzen.
  4. Speichern und nach dem Neustart wieder innerhalb von 5 Minuten bestätigen.

  Sie können das zusammen mit Schritt 1 einstellen, dann startet Home Assistant nur einmal neu.

  Vor 2026.8 im `http:`-Block von oben ergänzen:

  ```yaml
    ip_ban_enabled: true
    login_attempts_threshold: 5
  ```

Gesperrte Adressen stehen in `ip_bans.yaml`. Haben Sie sich selbst ausgesperrt, dort den Eintrag löschen und Home Assistant neu starten.

### 3. Koppeln und starten

1. Im Add-on den Reiter **Konfiguration** öffnen, den Kopplungscode (`NC-XXXX-XXXX`) eintragen und speichern.
2. Das Add-on im Reiter **Info** starten. Dort auch **Beim Booten starten** und **Watchdog** einschalten.
3. Im Protokoll steht `Kopplung erfolgreich` und danach Ihre Adresse.

Der Code gilt 14 Tage und nur einmal. Danach merkt sich das Add-on den Zugang, auch nach einem Neustart.

### 4. Adresse verwenden

- **Browser:** Ihre Adresse öffnen und wie gewohnt anmelden. Testen Sie es am Handy mit ausgeschaltetem WLAN.
- **Home-Assistant-App:** In den Einstellungen der App beim Server die Adresse als externe URL eintragen.
- **Home Assistant:** Unter *Einstellungen → System → Netzwerk* die Adresse als URL für den Zugriff aus dem Internet eintragen.

## Neues Gerät oder Zugang beenden

- **Neues Gerät:** Bei NetFusion einen neuen Code anfordern und im Add-on eintragen. Der alte Zugang wird dabei ungültig.
- **Pausieren:** Add-on stoppen und **Beim Booten starten** sowie **Watchdog** ausschalten, sonst startet es wieder. Ihr Home Assistant ist dann von außen nicht mehr über die Adresse erreichbar.
- **Beenden:** Add-on deinstallieren und den Proxy-Eintrag wieder entfernen.

## Häufige Fehler

| Meldung | Lösung |
| --- | --- |
| `400: Bad Request` im Browser | Proxy ist nicht freigegeben (Schritt 1), oder die Bestätigung innerhalb von 5 Minuten fehlte |
| `The page you requested was not found` (frp) | Das Add-on läuft nicht oder ist nicht verbunden. Protokoll ansehen |
| `502 Bad Gateway` | Home Assistant startet gerade oder läuft nicht über `http` auf Port 8123 (Schritt 1, Punkt 4) |
| `Kopplungscode unbekannt oder abgelaufen` | Code prüfen oder bei NetFusion einen neuen anfordern |
| `Unbekanntes Token` | Bei NetFusion einen neuen Code anfordern und eintragen |
| `Zugang ist gesperrt` | Bei NetFusion melden |
| `Server nicht erreichbar` | Internetverbindung prüfen und das Add-on neu starten |

Support: info@net-fusion.eu, [net-fusion.eu](https://net-fusion.eu)
