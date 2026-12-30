# MindAnchor: iOS-Merkliste mit SwiftUI und SwiftData

MindAnchor ist eine native iOS-App für das IU-Modul **Apple Mobile Solution Development II (DLAMSD02)**, Aufgabenstellung 2 (*„In der App ist aus dem Kopf“*).

Die App hilft dabei, Notizen, Aufgaben und Fristen schnell festzuhalten, nach Priorität zu ordnen und unterwegs mit einer Hand zu verwalten.

## Hauptfunktionen

* **Merkliste:** Startansicht mit Kategorie-Filterchips, Echtzeitsuche (`.searchable()`) sowie Wischgesten zum Abhaken und Löschen (mit Bestätigung bei Teilaufgaben).
* **SwiftData-Persistenz:** Lokale Speicherung mit `MemoItem`, `CategoryTag` und `SubtaskItem` inklusive Kaskadenlöschung (`deleteRule: .cascade`). Standardkategorien werden beim ersten Start automatisch angelegt.
* **Subtask-Checklisten:** Teilaufgaben pro Eintrag mit Fortschrittsanzeige.
* **Eisenhower-Matrix:** Vier nach Dringlichkeit und Wichtigkeit sortierte Karten mit direkter Verknüpfung zur Detailansicht.
* **Statistik mit Swift Charts:** Kennzahlenkarten, vertikales Säulendiagramm für offene Aufgaben nach Priorität und Donut-Chart mit Kategorie-Legende.
* **Lokale Erinnerungen:** Terminbenachrichtigungen über `UserNotifications`, die beim Erledigen oder Löschen automatisch storniert werden.
* **Barrierefreiheit:** Dynamic Type, Dark Mode, VoiceOver-Labels und Trefferflächen ab 44x44 pt.

## Technische Eckdaten

* **Plattform:** iOS 17.0+ (getestet im iPhone 17 Pro Simulator unter iOS 26.0.1)
* **Stack:** Swift 5.9, SwiftUI, SwiftData, Swift Charts, UserNotifications, `@Observable`, `@MainActor`
* **Tests:** 16 XCTest-Methoden mit 59 Assertions (Modelle, Relationen, Persistenz & Kaskadenlöschung, Filter, Suche, Sortierung, Quadranten)

## Bauen und Ausführen

1. `MindAnchor.xcodeproj` in Xcode öffnen (`open MindAnchor.xcodeproj`).
2. Target `MindAnchor` auf einem iOS-Simulator (ab iOS 17.0) starten (`Cmd + R`).
3. Tests ausführen (`Cmd + U`) oder im Terminal:
   ```bash
   xcodebuild test -project MindAnchor.xcodeproj -scheme MindAnchor -destination 'platform=iOS Simulator,name=iPhone 17 Pro'
   ```

## Autor

* **Studierender:** Meik Eisenbraun (IU14121268)
* **Studiengang:** B.Sc. Software Development, IU Internationale Hochschule
* **Modul:** Apple Mobile Solution Development II (DLAMSD02)
