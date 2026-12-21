# NetFusion Connect

Mit NetFusion Connect erreichen Sie Ihr Home Assistant von unterwegs unter einer eigenen Adresse,
z. B. `https://mustermann.nf-connect.de`. Eine Portfreigabe am Router oder ein VPN ist nicht nötig:
Das Add-on baut die Verbindung von Ihrem Zuhause aus zum NetFusion-Server auf.

## Einrichtung

1. In `configuration.yaml` einmalig eintragen und Home Assistant neu starten:

   ```yaml
   http:
     use_x_forwarded_for: true
     trusted_proxies:
       - 172.30.33.0/24
   ```

2. Den Kopplungscode aus Ihrer Bestätigungs-E-Mail (`NC-XXXX-XXXX`) unter **Konfiguration** eintragen.
3. Das Add-on starten. Im **Protokoll** steht danach Ihre Adresse.
4. In der Companion-App und unter **Einstellungen → System → Netzwerk** die Adresse als
   Home-Assistant-URL (Internet) eintragen.

Der Kopplungscode gilt nur einmal. Bei einem Gerätewechsel bekommen Sie bei NetFusion einen neuen Code.

## Sicherheit

Ihr Home Assistant ist damit aus dem Internet erreichbar. Bitte aktivieren Sie:

- die Zwei-Faktor-Anmeldung für alle Benutzer (Profil → Sicherheit),
- die IP-Sperre nach Fehlversuchen (im selben `http:`-Block wie oben ergänzen, `http:` darf nur einmal vorkommen):

  ```yaml
  http:
    use_x_forwarded_for: true
    trusted_proxies:
      - 172.30.33.0/24
    ip_ban_enabled: true
    login_attempts_threshold: 5
  ```

## Häufige Fehler

| Meldung | Lösung |
| --- | --- |
| `400: Bad Request` im Browser | Eintrag `trusted_proxies` fehlt (Schritt 1) |
| `Kopplungscode unbekannt oder abgelaufen` | Code prüfen oder bei NetFusion einen neuen anfordern |
| `Zugang ist gesperrt` | Abo prüfen oder NetFusion kontaktieren |

Support: [net-fusion.eu](https://net-fusion.eu)
