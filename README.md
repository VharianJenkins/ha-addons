# NetFusion Connect für Home Assistant

Home Assistant von unterwegs erreichen, unter einer eigenen Adresse wie `https://mustermann.nf-connect.de`.
Ohne Portfreigabe am Router, ohne VPN und ohne eigene Domain.

[![App in Home Assistant öffnen](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_app/?app=ec0935d2_netfusion_connect&repository_url=https%3A%2F%2Fgithub.com%2FVharianJenkins%2Fha-addons)

> **Stand Dezember 2026: Pilotbetrieb.** Zum Verbinden brauchen Sie einen Kopplungscode von
> NetFusion Systems. Frei bestellen kann man den Zugang noch nicht. Fragen: info@net-fusion.eu

## Was es bringt

- **Zugriff von überall:** im Browser und in der Home-Assistant-App, auch über Mobilfunk.
- **Kein Eingriff am Router:** Das Add-on baut die Verbindung von innen nach außen auf. Das klappt auch
  an Anschlüssen ohne eigene öffentliche IPv4-Adresse.
- **HTTPS inklusive:** Das Zertifikat für Ihre Adresse wird automatisch geholt und erneuert.
- **Sperre trifft den Richtigen:** Home Assistant bekommt die IP-Adresse des Besuchers mitgeteilt.
  So kann die IP-Sperre nach Fehlversuchen den Angreifer aussperren.

Nicht enthalten sind Sprachassistenten (Alexa, Google), Datensicherungen und die Einrichtung von Home Assistant selbst.

## Voraussetzungen

- Home Assistant **OS** auf einem 64-Bit-Gerät (Raspberry Pi 4/5, Home Assistant Green, Mini-PC, virtuelle Maschine).
  Mit Home Assistant Container geht es nicht, dort gibt es keine Apps.
- Home Assistant läuft im Heimnetz über `http` auf Port **8123**. Neue Installationen ab Version 2026.8 nutzen Port 80,
  dort muss der Port umgestellt werden (siehe Anleitung). Ein eigenes SSL-Zertifikat in Home Assistant wird derzeit nicht unterstützt.
- Ein Kopplungscode (`NC-XXXX-XXXX`).

## Installation in Kürze

Add-ons heißen in neueren Home-Assistant-Versionen „Apps“.

1. Oben auf den Knopf klicken und das Hinzufügen des Repositorys bestätigen, dann **Installieren**.
2. In Home Assistant den Proxy freigeben, Zwei-Faktor-Anmeldung und IP-Sperre einschalten (einmalig, siehe Anleitung).
3. Kopplungscode eintragen und das Add-on starten.
4. Die Adresse aus dem Protokoll öffnen und anmelden.

**[Ausführliche Anleitung mit allen Schritten, Sicherheit und Fehlerhilfe](netfusion_connect/DOCS.md)**

Ohne Knopf: *Einstellungen → Apps → App installieren → Menü (⋮) → Repositories → Hinzufügen* und diese Adresse eintragen:

```text
https://github.com/VharianJenkins/ha-addons
```

## So funktioniert es

```text
Handy/Browser ── HTTPS ──► NetFusion-Server ── verschlüsselter Tunnel ──► Add-on ──► Home Assistant
```

Der Tunnel nutzt das freie Programm [frp](https://github.com/fatedier/frp).

## Gut zu wissen

- Ihre Anmeldeseite ist damit im Internet erreichbar. Schalten Sie die Zwei-Faktor-Anmeldung ein.
- Der Server steht in Deutschland. Er entschlüsselt den Datenverkehr kurz, um ihn weiterzuleiten, speichert die Inhalte aber nicht.
- Der Name Ihrer Adresse erscheint in öffentlichen Zertifikatslisten. Wählen Sie ihn entsprechend.

NetFusion Connect ist ein Angebot von [NetFusion Systems](https://net-fusion.eu) und gehört nicht zum Projekt Home Assistant.
