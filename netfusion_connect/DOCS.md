# NetFusion Connect

Mit NetFusion Connect erreichen Sie Ihr Home Assistant von unterwegs unter einer eigenen Adresse,
z. B. `https://mustermann.nf-connect.de`. Eine Portfreigabe am Router oder ein VPN ist nicht nötig:
Das Add-on baut die Verbindung von Ihrem Zuhause aus zum NetFusion-Server auf.

Je nach Version können die Menüs in Home Assistant etwas anders heißen. Die englischen Namen stehen in Klammern.

## Einrichtung

### 1. Home Assistant vorbereiten (einmalig)

Home Assistant nimmt Aufrufe über einen Proxy nur an, wenn der Proxy freigegeben ist.

**Ab Home Assistant 2026.8:**

1. *Einstellungen → System → Netzwerk → HTTP-Server* (Settings → System → Network → HTTP server) öffnen.
2. **X-Forwarded-For vertrauen** (Trust X-Forwarded-For) einschalten.
3. Bei **Vertrauenswürdige Proxys** (Trusted proxies) `172.30.33.0/24` hinzufügen. Vorhandene Einträge stehen lassen.
4. Speichern. Home Assistant startet neu.
5. **Innerhalb von 5 Minuten** als Administrator anmelden und die neue Einstellung bestätigen.
   Sonst stellt Home Assistant den alten Stand wieder her.

**Vor 2026.8:** in `configuration.yaml` eintragen und Home Assistant neu starten. `http:` darf nur einmal vorkommen.

```yaml
http:
  use_x_forwarded_for: true
  trusted_proxies:
    - 172.30.33.0/24
```

### 2. Koppeln

1. Im Add-on den Reiter **Konfiguration** öffnen, den Kopplungscode (`NC-XXXX-XXXX`) eintragen und speichern.
2. Das Add-on im Reiter **Info** starten. Dort auch **Beim Booten starten** und **Watchdog** einschalten.
3. Im Protokoll steht `Kopplung erfolgreich` und danach Ihre Adresse.

Der Code gilt 14 Tage und nur einmal. Danach merkt sich das Add-on den Zugang, auch nach einem Neustart.

### 3. Adresse verwenden

- **Browser:** Ihre Adresse öffnen und wie gewohnt anmelden. Testen Sie es am Handy mit ausgeschaltetem WLAN.
- **Home-Assistant-App:** In den Einstellungen der App beim Server die Adresse als externe URL eintragen.
- **Home Assistant:** Unter *Einstellungen → System → Netzwerk* die Adresse als URL für den Zugriff aus dem Internet eintragen.

## Sicherheit

Ihre Anmeldeseite ist damit aus dem Internet erreichbar. Bitte einschalten, bevor Sie das Add-on starten:

- **Zwei-Faktor-Anmeldung** für alle Benutzer: *Profil → Sicherheit*.
- **IP-Sperre nach Fehlversuchen**, z. B. nach 5: ab 2026.8 unter *Einstellungen → System → Netzwerk → HTTP-Server*
  (Enable IP banning, Login attempts before ban). In älteren Versionen im `http:`-Block von oben ergänzen:

  ```yaml
    ip_ban_enabled: true
    login_attempts_threshold: 5
  ```

Gesperrte Adressen stehen in `ip_bans.yaml`. Haben Sie sich selbst ausgesperrt, dort den Eintrag löschen und Home Assistant neu starten.

## Neues Gerät oder Zugang beenden

- **Neues Gerät:** Bei NetFusion einen neuen Code anfordern und im Add-on eintragen. Der alte Zugang wird dabei ungültig.
- **Pausieren:** Add-on stoppen. Ihr Home Assistant ist dann von außen nicht mehr über die Adresse erreichbar.
- **Beenden:** Add-on deinstallieren und den Proxy-Eintrag wieder entfernen.

## Häufige Fehler

| Meldung | Lösung |
| --- | --- |
| `400: Bad Request` im Browser | Proxy ist nicht freigegeben (Schritt 1), oder die Bestätigung innerhalb von 5 Minuten fehlte |
| `The page you requested was not found` (frp) | Das Add-on läuft nicht oder ist nicht verbunden. Protokoll ansehen |
| `502 Bad Gateway` | Home Assistant startet gerade oder läuft nicht über `http` auf Port 8123 |
| `Kopplungscode unbekannt oder abgelaufen` | Code prüfen oder bei NetFusion einen neuen anfordern |
| `Zugang ist gesperrt` | Bei NetFusion melden |
| `Server nicht erreichbar` | Internetverbindung prüfen und das Add-on neu starten |

Support: info@net-fusion.eu, [net-fusion.eu](https://net-fusion.eu)
