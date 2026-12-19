# YouTube Skip Helfer

**[⬇ APK 1.4 herunterladen / Download APK 1.4](YouTubeSkipHelfer-1.4.apk)**

SHA-256: `a6d43a1a22d8426c3789908a5d1a7689fef07b5a66d42f1640f6ab2a1183af0a`

[Deutsch](#deutsch) · [English](#english)

---

## Deutsch

Eine kleine Android-App, die in der offiziellen YouTube-App automatisch auf den Button **„Überspringen“** tippt, sobald er erscheint. Sie arbeitet als Android-Bedienungshilfe, die du selbst einschaltest.

**Sie blockiert keine Werbung.** Nicht überspringbare Werbung läuft weiter ab. Auf Wunsch wird sie nur stummgeschaltet und abgedunkelt.

### Funktionen

- **Automatisch überspringen**: auf Deutsch, Englisch und Italienisch, auch im kleinen Fenster (Bild-im-Bild) und im geteilten Bildschirm
- **Werbung stumm**: erkannte Werbung wird stummgeschaltet und optional schwarz überdeckt, danach kommen Ton und Bild automatisch zurück
- **Schwarz-Modus**: schwarzer Bildschirm über YouTube, die Wiedergabe läuft weiter (Mond-Knopf, Schnelleinstellungs-Kachel oder Bedienungshilfe-Taste; Doppeltippen beendet). Das Display bleibt dabei an, es ist nur schwarz.
- **Updates in der App**: sucht beim Öffnen (höchstens alle 6 Stunden) und per Knopf „Nach Updates suchen“ nach einer neuen Version und installiert sie nach Bestätigung
- **Diagnose**: optionales Protokoll, das nur auf dem Gerät bleibt, um die Erkennung zu verbessern
- **Läuft im Hintergrund mit**, auch nach einem Neustart; die App selbst musst du nicht öffnen
- **Fire TV / Android TV**: Testunterstützung, siehe unten

### Datenschutz

- **Internet nur für die Update-Suche.** Die App lädt nur `latest.json` und die APK aus diesem Repository. Es werden keine Daten gesendet.
- Sie liest nur die YouTube-App, keine anderen Apps.
- Gespeichert werden nur Zähler, Einstellungen und, falls eingeschaltet, das Diagnose-Protokoll, alles nur auf dem Gerät.

### Installation (Handy)

1. APK herunterladen und installieren (Installation aus unbekannten Quellen erlauben).
2. Falls Android die Bedienungshilfe sperrt: **Einstellungen → Apps → YouTube Skip Helfer → ⋮ → „Eingeschränkte Einstellungen zulassen“**.
3. **Einstellungen → Bedienungshilfen → YouTube Skip Helfer** einschalten.
4. YouTube öffnen. Die Statusanzeige in der App wird grün, wenn alles läuft.

> **Update von 1.1 oder älter:** Ab 1.2 ist die App mit einem neuen Schlüssel signiert. Deinstalliere die alte Version zuerst. Ab 1.4 kommen weitere Versionen über die Update-Funktion in der App.

### Fire TV (Test)

1. Auf dem Fire TV die App **Downloader** installieren und ihr in den Entwickleroptionen das Installieren unbekannter Apps erlauben.
2. In Downloader den Direktlink zur APK eingeben:
   `https://github.com/Scarhand1988/YouTubeSkipHelfer-APK/raw/refs/heads/main/YouTubeSkipHelfer-1.4.apk`
3. Die Bedienungshilfe einschalten. Fehlt sie in den Fire-TV-Einstellungen, einmalig per ADB:
   ```
   adb shell settings put secure enabled_accessibility_services de.luca.youtubeskip/de.luca.youtubeskip.SkipService
   adb shell settings put secure accessibility_enabled 1
   ```

Ob die Fire-TV-YouTube-App ihre Buttons für Bedienungshilfen sichtbar macht, ist noch nicht bestätigt.

### Hinweise

- Getestet auf einem Google Pixel 7. Andere Geräte und YouTube-Versionen können abweichen. Ändert YouTube seine Beschriftungen, muss die App eventuell angepasst werden.
- Kein offizielles Produkt von Google oder YouTube und nicht mit ihnen verbunden. „YouTube“ ist eine Marke von Google LLC.
- Nutzung auf eigene Verantwortung.

---

## English

A small Android app that automatically taps the **"Skip"** button in the official YouTube app as soon as it appears. It works as an Android accessibility service that you enable yourself.

**It does not block ads.** Non-skippable ads still play. If you want, they are only muted and darkened.

### Features

- **Auto-skip**: German, English and Italian labels, including picture-in-picture and split screen
- **Mute ads**: detected ads are muted and optionally covered in black; sound and picture come back automatically afterwards
- **Black mode**: black screen over YouTube while playback continues (moon button, Quick Settings tile or accessibility button; double-tap to exit). The display stays on, it is just black.
- **In-app updates**: checks on launch (at most every 6 hours) and via the “Nach Updates suchen” button, installs after you confirm
- **Diagnostics**: optional log that stays on the device, used to improve detection
- **Runs in the background**, also after a reboot; you never need to open the app itself
- **Fire TV / Android TV**: experimental support, see below

### Privacy

- **Internet only for update checks.** The app only downloads `latest.json` and the APK from this repository. No data is sent.
- It only reads the YouTube app, no other apps.
- It only stores counters, settings and, if enabled, the diagnostics log, all on the device.

### Installation (phone)

1. Download and install the APK (allow installs from unknown sources).
2. If Android blocks the accessibility service: **Settings → Apps → YouTube Skip Helfer → ⋮ → "Allow restricted settings"**.
3. Turn on **Settings → Accessibility → YouTube Skip Helfer**.
4. Open YouTube. The status in the app turns green when everything is running.

> **Upgrading from 1.1 or older:** Since 1.2 the app is signed with a new key. Uninstall the old version first. From 1.4 on, updates arrive through the in-app update function.

### Fire TV (experimental)

1. On the Fire TV, install the **Downloader** app and allow it to install unknown apps in Developer Options.
2. In Downloader, enter the direct APK link:
   `https://github.com/Scarhand1988/YouTubeSkipHelfer-APK/raw/refs/heads/main/YouTubeSkipHelfer-1.4.apk`
3. Enable the accessibility service. If it is missing from the Fire TV settings, enable it once via ADB:
   ```
   adb shell settings put secure enabled_accessibility_services de.luca.youtubeskip/de.luca.youtubeskip.SkipService
   adb shell settings put secure accessibility_enabled 1
   ```

It is not yet confirmed whether the Fire TV YouTube app exposes its buttons to accessibility services.

### Notes

- Tested on a Google Pixel 7. Other devices and YouTube versions may behave differently. If YouTube changes its labels, the app may need an update.
- Not an official Google or YouTube product and not affiliated with them. "YouTube" is a trademark of Google LLC.
- Use at your own risk.
