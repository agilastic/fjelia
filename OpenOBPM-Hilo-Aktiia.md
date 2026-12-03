# OpenOBPM – Hilo / Aktiia offline betreiben

## Ziel

Die proprietäre Cloud-Berechnung des Hilo-/Aktiia-Armbands experimentell nachbilden. Vorhandene RAW-Hex-Daten und zugehörige Hersteller-Blutdruckwerte dienen als Trainingspaare. Die Berechnung soll lokal auf dem Smartphone oder auf einem eigenen Server erfolgen, ohne Übertragung an die Hersteller-Cloud.

Methodik: Black-Box System Identification, Regression und Knowledge Distillation. Ziel ist zunächst die Reproduktion der Herstellerwerte, nicht der Nachweis medizinischer Messgenauigkeit.

## Wissenschaftliche Grundlage

J. Solà et al., *Aktiia Bracelet: Monitoring of Blood Pressure using Off-the-shelf Optical Sensors*, EMBC 2019, bereitgestelltes einseitiges Manuskript.

| Eigenschaft | Erkenntnis |
|---|---|
| Verfahren | Optical Blood Pressure Monitoring (OBPM) |
| Signal | Reflektive Photoplethysmographie (PPG) |
| Sensor im Versuchsaufbau | OSRAM SFH 7072 |
| Messposition | Handgelenk |
| Referenz | OMRON M6, Oberarm |
| Kalibrierung | Initiale Referenzmessung, Re-Offset |
| Verarbeitung | Retrospektive Analyse der optischen Signale |
| Studiendauer | Zwei Monate |
| Probanden | Sechs gesunde Personen |
| Aufzeichnungen | 130 bis zwei Monate nach Initialisierung |

Die Studie nutzte auch isometrische Beinstreckungen zur Erzeugung von Blutdruckvariationen. Die konkreten Modellparameter und Signalmerkmale werden nicht offengelegt. Der damalige Sensor und Algorithmus müssen nicht mit dem heutigen Hilo-Produkt übereinstimmen.

### Berichtete Ergebnisse

| Zeitraum | Mittlerer Fehler | Standardabweichung des Fehlers |
|---|---:|---:|
| Bis zwei Wochen (N=60) | −1,9 mmHg | 6,72 mmHg |
| Bis zwei Monate (N=130) | −0,7 mmHg | 7,31 mmHg |

Das Manuskript vergleicht diese Ergebnisse mit AAMI/ISO 81060-2 (mittlerer Fehler innerhalb ±5 mmHg, Standardabweichung unter 8 mmHg). Die kleine Studie ist kein Nachweis einer vollständigen klinischen Validierung eines eigenen Modells.

## Hypothese zur Kalibrierung

Das Manuskript beschreibt die Initialisierung als „used to re-offset Aktiia OBPM estimations“.

Eine mögliche, nicht bestätigte Nachbildung:

```text
SBP(t) = f_sys(PPG_t) + C_sys
DBP(t) = f_dia(PPG_t) + C_dia
C_sys = SBP_cuff - f_sys(PPG_calibration)
C_dia = DBP_cuff - f_dia(PPG_calibration)
```

Alternativ kann ein persönliches Modell direkt Blutdruckänderungen gegenüber der Kalibrierung vorhersagen. Die heutige Herstellerimplementierung ist unbekannt.

## Architektur

```text
Hilo / Aktiia Bracelet
  -> BLE RAW HEX / HTTP Payload
  -> Binary Decoder
  -> PPG / weitere Sensorinformationen (falls enthalten)
  -> Signal Processing
  -> Feature Extraction
  -> Blood Pressure Model
  -> Personal Calibration
  -> SBP / DBP / HR / Qualitätsindikator
  -> SQLite
```

## Phase 1: Reverse Engineering

- Vollständige BLE-Pakete und gegebenenfalls HTTP-Payloads lokal sichern.
- Service- und Characteristic-UUIDs, Firmware, Zeitstempel und Paketgrenzen dokumentieren.
- Header, Payload, Footer, wiederkehrende Strukturen und Entropie untersuchen.
- Int16, Int24, Int32, Float, signed/unsigned sowie Little-/Big-Endian prüfen.
- Abtastrate, Sample-Anzahl, PPG-Kanäle und mögliche Beschleunigungsdaten identifizieren.
- Delta-Encoding, Kompression oder Verschlüsselung untersuchen.
- Prüfen, ob die Firmware bereits Signalmerkmale oder Blutdruck-Zwischenergebnisse berechnet.
- Einzelne Bytes und dekodierte Merkmale mit den Herstellerwerten korrelieren.

Ob die vorhandenen Hex-Daten tatsächlich dekodierbare PPG-Signale enthalten, ist noch offen.

## Phase 2: Trainingsdaten

Pro Messung Rohdaten, Herstellerergebnis, Kalibrierung und möglichst unabhängige Referenzmessung speichern. Die Zuordnung muss über Messzeitpunkt oder eindeutige ID erfolgen.

```json
{
  "timestamp": "2026-12-01T20:00:00Z",
  "device": "hilo",
  "firmware": "unknown",
  "capture_session_id": "session-placeholder",
  "recording_id": "recording-placeholder",
  "raw_hex_frames": ["<vollständiger Frame 1>", "<vollständiger Frame 2>", "<weitere Frames>"],
  "mapping_status": "unconfirmed",
  "calibration": {
    "systolic": 125,
    "diastolic": 80
  },
  "hilo": {
    "systolic": 121,
    "diastolic": 77,
    "heart_rate": 58
  },
  "reference": null
}
```

Beispielwerte, keine echten Messdaten. Zusätzlich Kalibrierungszeitpunkt, Körperposition, Messqualität, Paketvollständigkeit und Referenzgerät erfassen, sofern verfügbar.

| Anzahl Messungen | Experimentelles Ziel |
|---:|---|
| 10–30 | Datenformat untersuchen |
| 100–300 | Erste Korrelationen |
| 500–1.000 | Erstes persönliches Regressionsmodell |
| 2.000–5.000 | Umfangreichere persönliche Modelle |
| 10.000+ | Experimente mit komplexeren neuronalen Netzen |

Diese Größenordnungen sind heuristische Orientierungswerte, keine wissenschaftlich belegten Mindestmengen. Variabilität, unabhängige Messtage und Kalibrierungsperioden sind entscheidend.

## Phase 3: Signalverarbeitung

- Rauschfilterung und Baseline-Korrektur
- Bewegungserkennung und Signalqualitätsprüfung
- Pulssegmentierung und Erkennung charakteristischer Punkte
- Ausschluss unbrauchbarer Signalabschnitte

### Kandidaten für PPG-Merkmale

| Merkmal | Beschreibung |
|---|---|
| PPG Amplitude | Amplitude der Pulswelle |
| Systolic / Diastolic Peak | Charakteristische Maxima |
| Rise / Decay Time | Anstiegs- und Abfallzeit |
| Pulse Width | Pulswellenbreite |
| Pulse Area | Fläche unter der Pulswelle |
| Dicrotic Notch | Dikrotischer Einschnitt |
| Augmentation Index | Verhältnis charakteristischer Pulswellenanteile |
| VPG / APG | Erste und zweite Ableitung |
| Heart Rate / Pulse Intervals | Herzfrequenz und Pulsintervalle |
| Perfusion Index | Verhältnis pulsierender zu statischer Signalanteile |
| Pulse Morphology | Gesamte Pulswellenform |
| Spectral Features | Frequenzbasierte Merkmale |

Diese Merkmale sind eigene technische Vorschläge, keine im Aktiia-Paper bestätigten Eingangsgrößen. Forschungsgebiet: Pulse Wave Analysis (PWA), Pulse Wave Morphology Analysis.

## Phase 4: Modelle

| Modell | Einsatz |
|---|---|
| Lineare Regression / Ridge | Baseline und Interpretierbarkeit |
| Random Forest | Nichtlineare Zusammenhänge |
| XGBoost | Regression auf extrahierten Merkmalen |
| LightGBM | Alternative für tabellarische Merkmale |
| 1D-CNN | Direkte PPG-Zeitreihen |
| TCN | Zeitliche Zusammenhänge |
| Transformer | Optional bei umfangreichen Datensätzen |

Empfohlene Reihenfolge: Ridge, XGBoost, 1D-CNN. Alle Modelle können grundsätzlich offline ausgeführt werden. Als zusätzliche Baseline den letzten Kalibrierungswert verwenden, um zu prüfen, ob das Modell tatsächlich zusätzliche Information liefert.

## Phase 5: Evaluation

- Herstellerimitation und Genauigkeit gegenüber validiertem Oberarmmessgerät getrennt bewerten.
- SBP und DBP separat auswerten: MAE, RMSE, Bias, Standardabweichung und Bland-Altman-Diagramm.
- Trainings- und Testdaten nach Tagen bzw. Kalibrierungsperioden trennen; keine zufällige Aufteilung überlappender Signalabschnitte.
- Generalisierung auf bisher ungesehene Tage und Stabilität nach mehreren Wochen untersuchen.
- Signalqualität, Bewegung, Körperposition und Kalibrierungsalter berücksichtigen.
- Bei schlechter Signalqualität oder unbekannten Messbedingungen keine scheinbar verlässlichen Werte ausgeben.

Ein Qualitätsindikator ist nicht automatisch ein validiertes Konfidenzintervall. Die Imitation von Hilo belegt keine tatsächliche Blutdruckgenauigkeit. Bis zur unabhängigen Validierung ausschließlich experimentell nutzen, nicht für Diagnosen oder Therapieentscheidungen.

## Bibliotheken

| Bibliothek | Aufgabe |
|---|---|
| NumPy | Numerik und Binärdaten |
| SciPy | Signalverarbeitung |
| NeuroKit2 | PPG-Analyse |
| pyPPG | Spezialisierte PPG-Merkmalsextraktion |
| scikit-learn | Regression und Evaluation |
| XGBoost / LightGBM | Gradient Boosting |
| PyTorch | Neuronale Netze |
| ONNX Runtime | Lokale Inferenz |
| Bleak | BLE-Zugriff |
| FastAPI | Optionaler eigener Server |
| SQLite | Lokale Datenspeicherung |

## Integration in Fjelia

```text
Hilo Band -> Bluetooth LE -> Fjelia BLE Decoder
          -> PPG Signal Processing -> ONNX Inference
          -> Blood Pressure Estimation -> SQLite
```

Training lokal in Python, beispielsweise auf dem MacBook Pro M4 Pro mit 48 GB RAM. Export eines kompatiblen Modells nach ONNX und lokale Ausführung auf iOS/Android. Alternativ eigener FastAPI-Service. Ob das Band ohne Hersteller-App dauerhaft Messungen durchführen, synchronisieren und kalibrieren kann, muss separat untersucht werden.

## Ergänzung vom 2026-12-01: Verlustfreies Archiv und Zuordnung

### Ausgangsbefund vor der Implementierung

Die BLE-Synchronisierung sammelt Rohdaten-Frames und separat Kontextdaten
(Contextualization), lädt sie zum Hersteller hoch und sendet nach erfolgreichem
Upload den jeweiligen Löschbefehl an das Band. Die Rohdaten bleiben dabei nicht
als dauerhaftes lokales Archiv erhalten. Protokollausgaben sind kein vollständiger
Ersatz für dieses Archiv. Die bestehende BP-Tabelle enthält normalisierte
Herstellerwerte; vollständige individuelle API-Antworten werden dort nicht abgelegt.

Dieser Ausgangsbefund ist durch den Implementierungsstand weiter unten ergänzt. Die gemeinsame
SQLite-/Drift-Struktur liegt inzwischen in `fjelia_data`; `lib/db/database.dart`
exportiert diese lediglich. Die App verbindet den BLE-Service über
`lib/providers/hilo_sync_provider.dart` mit der nachfolgenden Ergebnisabfrage.

### Eine Messung besteht aus mehreren HEX-Zeilen

**Eine HEX-Zeile ist ein Transport-Frame, keine Blutdruckmessung.** Eine Aufnahme
kann sich über viele Frames erstrecken; ein Sync kann mehrere Aufnahmen enthalten.
Ob Frames auch Grenzen zwischen Aufnahmen überschreiten, ist unbekannt. Daher
muss die Zuordnung bei Bedarf bis auf Bytebereiche reichen können.

```text
Capture-Session: vollständiger BLE-Sync
  -> geordnete Original-Frames mit unveränderten Paketgrenzen
  -> Decoder rekonstruiert einzelne Aufnahmen aus mehreren Frames
  -> Zuordnung zu Herstellerergebnissen: SBP / DBP / HR
```

Die Aufnahmegrenzen werden erst durch Analyse ermittelt. Es gibt bisher keine
belegte feste Anzahl Frames pro Messung. Empfangs- und Uploadzeit sind keine
Ersatzwerte für den eigentlichen Messzeitpunkt.

### Vorgeschlagenes Datenmodell

Separate Tabellen in derselben lokalen Datenbank sind für den ersten Sammler
sinnvoller als eine große HEX-Spalte an jedem BP-Ergebnis. Namen sind Vorschläge.

| Tabelle | Inhalt |
|---|---|
| `hilo_capture_sessions` | Session-ID, Geräteidentität, Firmware, Start/Ende, erwartete/empfangene Frame-Anzahl, Abschlussstatus, Fehler, Uploadstatus |
| `hilo_ble_frames` | Session-ID, laufende Empfangsnummer, Empfangszeit, möglichst monotone Zeit seit Sessionstart, Service-/Characteristic-UUID, Richtung, Ereignistyp, Originalbytes als BLOB |
| `hilo_recordings` | Rekonstruierte Aufnahme-ID, Session-ID, Geräte-Messzeit und Zeitzone falls bekannt, Vollständigkeit, Decoder-Version, erkannte Signalparameter |
| `hilo_recording_frames` | Aufnahme-ID, Frame-ID, Bytebereich und Reihenfolge innerhalb der Aufnahme; ermöglicht mehrere Frames pro Aufnahme und mehrere Aufnahmeanteile pro Frame |
| `hilo_measurement_links` | Aufnahme-ID, Hersteller-BP-ID, Zuordnungsmethode, Status und Unsicherheit; unbestätigte Zuordnungen bleiben ausdrücklich unbestätigt |
| `hilo_calibrations` | Kalibrierungs-ID, Zeitpunkt, Cuff-SBP/DBP/HR, Referenzgerät, zugehörige Aufnahme und Kalibrierungsperiode, soweit verfügbar |
| `hilo_result_payloads` | Vollständige Messwert-/Kalibrierungsantworten ohne Zugangsdaten, Abrufzeit und externe IDs, soweit verfügbar; normalisierte Ergebnisse bleiben in der BP-Tabelle |

Unabhängige Referenzmessungen mit eigenem Messzeitpunkt, Gerät und Messbedingungen
zusätzlich verknüpfen. Sie sind von Herstellerwerten und Kalibrierungswerten zu
unterscheiden. Spätere lokale Schätzungen brauchen eigene Provenienz einschließlich
Modell-/Decoder-Version und dürfen Herstellerergebnisse nicht überschreiben.

### Regeln für die Erfassung

- Originalbytes vor der Interpretation sichern, einschließlich Kontext-, Kontroll-
  und Endnachrichten sowie unbekannter und unvollständiger Transfers.
- GATT-Leseergebnisse und gesendete Steuerbefehle mit erfassen. Das erfasst, was
  Fjelia auf Anwendungsebene sieht, keinen vollständigen Funkmitschnitt und keine
  ausschließlich durch die Hersteller-App übertragenen Daten.
- Bytes als SQLite-BLOB speichern; HEX nur für Anzeige und Export erzeugen.
  HEX benötigt etwa doppelt so viele Zeichen wie die binäre Nutzlast Bytes.
- Ursprünglicher Entwurf: vor dem Löschbefehl lokal committen. **Nicht als
  Produktionsänderung übernommen:** Der Nutzer verlangt ausdrücklich, den
  produktionsreifen Hilo-Sync bis auf einen ergänzenden Speicher-Hook zu erhalten.
  Der implementierte Hook schreibt daher asynchron; Archivfehler verhindern
  weder Hersteller-Upload noch den bisherigen Löschbefehl. Details siehe unten.
- Teilübertragungen und Wiederholungen behalten. Identische Nutzlasten können
  legitime Wiederholungen oder gleiche Samples sein; nicht nur anhand der Bytes
  deduplizieren. Hashes eignen sich für Integritätsprüfung und Erkennung möglicher
  Duplikate, nicht als alleiniger Grund zum Verwerfen eines Frames.
- Aufnahme und BP-Ergebnis möglichst über Geräte-Mess-ID bzw. dekodierten
  Messzeitpunkt zuordnen. Zeitabstand und Matching-Methode dokumentieren.
  Keine erzwungene Zuordnung anhand der Sync-Reihenfolge.
- Auch verworfene Aufnahmen ohne Hersteller-BP erhalten. Ein ausbleibendes
  Ergebnis ist kein BP-Wert von null.
- Export für Python: geordnete Frames, Session-Metadaten, Zuordnungen,
  Herstellerwerte, Kalibrierung und Referenzen. Zugangsdaten gehören nicht hinein.
  Archiv bei Backup/Restore ausdrücklich berücksichtigen; Coaching-Freigaben
  dürfen nicht automatisch um Rohsignale erweitert werden.

### HEX-Tabelle mit zugehörigen BP-/HR-Werten

**Vorlage, keine echten Messdaten:** Im bisherigen Gespräch wurden keine
vollständigen HEX-Aufnahmen mit belegten Herstellerwerten bereitgestellt.
Die Platzhalter unten sind kein gültiger HEX-Inhalt. BP/HR bleiben leer bzw.
`—`, bis echte, bestätigte Daten vorliegen.

Eine Zeile dieser Tabelle steht für eine ganze Aufnahme und enthält mehrere
HEX-Frames in ihrer ursprünglichen Reihenfolge. Die Originaldaten gehören ins
Archiv; die Tabelle dient als Analyseübersicht.

| Aufnahme-ID | Session-ID | Geräte-Messzeit / Zeitzone | Frame-IDs in Reihenfolge | Vollständige HEX-Frames | Hersteller-SBP (mmHg) | Hersteller-DBP (mmHg) | Hersteller-HR (bpm) | Kalibrierungs-ID | Zuordnung / Vollständigkeit |
|---|---|---|---|---|---:|---:|---:|---|---|
| `<Aufnahme A>` | `<Session>` | unbekannt | `<Frame 1>, <Frame 2>, …` | `<HEX Frame 1>`<br>`<HEX Frame 2>`<br>`<weitere vollständige Frames>` | — | — | — | unbekannt | unbestätigt / unbekannt |
| `<Aufnahme B>` | `<Session>` | unbekannt | `<weitere Frame-IDs>` | `<alle Frames dieser Aufnahme>` | — | — | — | unbekannt | unbestätigt / unbekannt |

Ergänzende Detailtabelle für Paketgrenzen und Decoderarbeit:

| Session-ID | Frame-ID / Empfangsnummer | Empfangszeit | Richtung / Ereignis | Characteristic-UUID | Original-HEX | Aufnahme-ID / verwendeter Bytebereich |
|---|---|---|---|---|---|---|
| `<Session>` | `<Frame 1>` | unbekannt | `<RX notification / TX write / read result>` | unbekannt | `<vollständiges HEX>` | noch nicht dekodiert |
| `<Session>` | `<Frame 2>` | unbekannt | `<RX notification / TX write / read result>` | unbekannt | `<vollständiges HEX>` | noch nicht dekodiert |

BP/HR nicht pro Frame als scheinbar eigenständige Messung wiederholen. Sobald
Grenzen bekannt sind, die Aufnahme-Tabelle und ihre Frame-Verknüpfungen ergänzen.
Tagesmittelwerte sind keine gleichwertigen Labels für einzelne Aufnahmen.

## Webrecherche: Bereits vorhandene Berechnungen

Recherche am 2026-12-01: Es wurde keine öffentliche, verifizierte Implementierung
gefunden, die Hilo-/Aktiia-Armband-HEX direkt und vollständig offline in Blutdruck
umwandelt. Das ist ein Recherchebefund, kein Beweis, dass keine solche Software
existiert. Die folgenden Projekte wurden anhand ihrer öffentlichen Dokumentation
geprüft, nicht lokal ausgeführt oder mit Hilo-Daten validiert.

| Projekt | Verfügbarer Ansatz | Nutzen und Grenze für dieses Vorhaben |
|---|---|---|
| [ppg2bp](https://github.com/mkucukos/ppg2bp) | Vorverarbeitung, Pulsschläge, PPG/VPG/APG und CNN für SBP/DBP; Aufteilung nach Personen | Konkreter experimenteller Ausgangspunkt nach der Signaldekodierung; kein Hilo-Decoder |
| [Pulse-PPG](https://github.com/maxxu05/pulseppg) | Auf Wearable-Signalen vortrainiertes PPG-Modell, veröffentlichte Gewichte und Auswertungscode | Kandidat für übertragbare Merkmale; persönliche BP-Abbildung und Hilo-Evaluation erforderlich |
| [PaPaGei](https://github.com/Nokia-Bell-Labs/papagei-foundation-model) | Vortrainierter PPG-Encoder, Vorverarbeitung und Beispiel zur BP-Auswertung | Merkmalsextraktion für ein nachgeschaltetes Regressionsmodell; kein direktes Hilo-HEX-zu-BP-System |
| [antirez/bplog](https://github.com/antirez/bplog) | BLE-Client für die aufblasbare Hilo-/Aktiia-Manschette | Liest bereits berechnete Cuff-Werte; rekonstruiert nicht die optische Blutdruckberechnung des Armbands |

Pulse-PPG verlinkt [vortrainierte Gewichte](https://doi.org/10.5281/zenodo.17270930).
PaPaGei stellt ebenfalls [Gewichte](https://zenodo.org/records/13983110) und ein
BP-Beispiel bereit. Die Verfügbarkeit von Modellgewichten bedeutet nicht, dass
damit ohne Anpassung zuverlässige BP-Werte für dieses Band entstehen.

Die eigene [Hilo-Backend-Beschreibung](https://hilo.com/en-gb/pages/legal)
bestätigt die Verarbeitung übertragener PPG-Daten zu BP und HR in der Cloud.
Sie beschreibt kein BLE-Binärformat. Die Studie
[Generalizable deep learning for photoplethysmography-based blood pressure estimation](https://arxiv.org/abs/2502.19167)
zeigt deutliche Probleme beim Übertragen solcher Modelle auf andere Datensätze.
Eine Hilo-spezifische Prüfung bleibt deshalb erforderlich.

Arbeitsfolge: vollständige Sessions archivieren, eine Aufnahme rekonstruieren,
Samples und Abtastrate identifizieren, eine plausible PPG-Kurve darstellen,
danach einfache persönliche Modelle mit ppg2bp bzw. vortrainierten Merkmalen
vergleichen. Lizenz und Nutzungsbedingungen von Code, Gewichten und Datensätzen
vor einer Übernahme jeweils gesondert prüfen.

## Hardware-Hinweis: OSRAM SFH 7072

Quelle: [SFH-7072-Datenblatt, Version 1.6 vom 2023-08-11](https://look.ams-osram.com/m/682b32d8c8dd3713/original/SFH-7072.pdf).
Das Bauteil enthält vier LEDs und zwei Photodioden. Die Pinbelegung auf Seite 19
zeigt ausschließlich deren Anschlüsse: kein digitaler Bus, ADC oder Prozessor.
Es erzeugt daher weder BLE-Pakete noch Blutdruckwerte. Seiten 8–9 beschreiben
die analogen Detektoreigenschaften.

**Abgeleitete Architektur, nicht am konkreten Band nachgewiesen:**

```text
SFH 7072: Licht und analoger Photostrom
  -> separate Verstärkung / Analog-Frontend / ADC
  -> digitale Samples
  -> Band-Firmware: mögliche Verarbeitung, Kompression und Paketbildung
  -> mehrere BLE-Frames
  -> Rekonstruktion / PPG-Verarbeitung / BP-Modell
```

Die HEX-Daten könnten somit digitalisierte oder weiterverarbeitete optische
Signale repräsentieren. Ihr Format folgt aber nicht aus diesem Datenblatt.
Als Nächstes wäre das Analog-Frontend/ADC im konkreten Band zu identifizieren;
dessen Datenblatt könnte Samplebreiten und FIFO-Anordnung erklären. Firmware
kann dieses Format vor der Übertragung verändern.

Vier LEDs belegen weder vier gespeicherte Kanäle noch eine bestimmte Abtastrate.
Zu prüfen bleiben Samplebreite, Vorzeichen, Endianness, Kanalreihenfolge,
Aufnahmegrenzen und Kodierung. Der SFH 7072 ist im oben beschriebenen
Versuchsaufbau von 2019 genannt; seine Verwendung im aktuellen persönlichen
Hilo-Band wurde hier nicht unabhängig bestätigt.

## Implementierungsstand: passiver Archiv-Hook (2026-12-01)

### Implementiert

- Separates SQLite-/Drift-Archiv `hilo_archive`, Schema 1, mit den Tabellen
  `sessions`, `events`, `results`, `calibrations`, `recordings`, `recording_frames`
  und `measurement_links`. **Keine Migration der produktiven Gesundheitsdatenbank.**
- Ergänzender Hook im bestehenden BLE-Sync. Er erhält Originalbytes vor der
  bisherigen Filterung: Raw-/Kontext-Notifications einschließlich Wiederholungen,
  unbekannter, leerer und Endnachrichten; Frame-Count-Leseantwort und Zeit-/
  Kontext-/Lösch-Schreibversuche. Schreibversuche werden als `tx_attempt`
  bezeichnet, nicht als bewiesener Empfang des Geräts.
- Session-Metadaten enthalten Geräte-ID, Firmware-/Serieninformationen,
  MTU, UTC-Empfangszeit, monotone Zeit seit Sessionbeginn, UUIDs und Sequenznummer.
  Erwartete Frame-Anzahlen, Transferabschluss, Upload-/Löschstatus und Fehlerart
  stehen als eigene Ereignisse im Archiv. Authentifizierung und Zugangsdaten
  werden nicht mitgeschnitten. Der Hook beginnt nach der Geräteauthentifizierung.
- Die vom bestehenden Messwertabruf gelieferten individuellen Herstellerantworten
  werden zusätzlich unverändert als JSON-Einträge mit SBP/DBP/HR archiviert.
  Wiederholte identische Antworten werden pro Konto über einen Inhalts-Hash
  dedupliziert, geänderte Antworten bleiben als neue Revision erhalten.
- Kontozuordnung erfolgt über SHA-256 der normalisierten Konto-E-Mail; die
  Klartext-E-Mail wird vom Archiv-Hook nicht zusätzlich gespeichert. Der Hash
  ist eine Zuordnungshilfe, keine Anonymisierung. Ohne bekannte Kontozuordnung
  bleiben Sessions ausdrücklich `unknown:<Session-ID>`.
- Explizite Aufnahmezuordnung über mehrere Frames bzw. `[start, end)`-Bytebereiche.
  Derselbe Frame kann Anteile mehrerer Aufnahmen liefern. Bytebereiche,
  Fremdschlüssel und Kontozuordnung werden geprüft. Eine Aufnahme kann als
  `unknown`, `partial` oder `complete` markiert werden.
- Hersteller-Verknüpfungen mit Methode, Notizen und Status `candidate`,
  `confirmed` oder `rejected`. **Kein automatisches Matching anhand von
  Uploadzeit oder Frame-Reihenfolge.**
- Manuelle Kalibrierungseinträge mit Gerät, Zeitpunkt, Cuff-Werten und Metadaten.
  Sie werden nicht automatisch aus jeder Cuff-Messung als Kalibrierung abgeleitet.
- Atomarer JSON-Import/Restore mit Aufnahmeannotationen; widersprüchliche
  Originalbytes können vorhandene Frames nicht überschreiben. Kalibrierungen
  sind unveränderlich; Korrekturen bekommen eine neue ID.
- JSON-Gesamtexport und Markdown-Export mit HEX/BP/HR-Tabelle, Originalframes,
  unzugeordneten Herstellerwerten und Session-Vollständigkeit. Es werden nur
  tatsächlich gespeicherte Werte ausgegeben, keine erfundenen Messpaare.
- Bedienung über **Einstellungen → System → Entwickler → OpenOBPM · Hilo**.
  Der Entwicklerbereich muss im Build aktiviert sein. Die Erfassung selbst ist
  davon unabhängig und hängt am regulären Hilo-Sync eines Builds mit privatem
  Service-Paket; das öffentliche Stub-Paket hat keine Geräteimplementierung.

### Produktionsverhalten und Grenzen

Die bisherigen BLE-Befehle, Timeouts, Upload-Nutzlasten, Reihenfolgen,
Löschbedingungen und verzögerten Ergebnisabfragen bleiben erhalten. Der neue
Listener darf keine Ausnahme in den produktiven Sync weitergeben. Es gibt
keine zusätzliche BLE-Messung und keinen zusätzlichen Cloud-Endpunkt.

Der Archivschreiber bündelt bis zu 128 Ereignisse pro Transaktion und schreibt
spätestens nach einem 250-ms-Timer, soweit die App weiterläuft. Die Warteschlange
ist auf 8.192 ausstehende Einträge begrenzt. Bei Schreibfehlern bleibt der Batch
für einen erneuten Versuch erhalten; bei Überlauf werden weitere Ereignisse
verworfen und ein Fehler angezeigt. Fehlende Sequenznummern und nicht beendete
Sessions werden beim Markdown-Export sichtbar gemacht.

**Damit ist dies eine bestmögliche passive Erfassung, keine Garantie
„Archiv-Commit vor Band-Löschung“.** Bei Speicherfehler, Überlauf oder Prozessabbruch
können Rohdaten fehlen, während der bestehende Produktions-Sync weiterläuft.
Der Entwicklerbereich zeigt Archivfehler; ein Export versucht ausstehende Daten
nochmals zu schreiben und verweigert einen scheinbar vollständigen Export,
wenn noch nicht gespeicherte Einträge vorhanden sind.

Das separate Archiv wird nicht automatisch in Coaching-/Geräte-Sync oder das
bestehende App-ZIP-Backup aufgenommen. **Der vollständige JSON-Export ist sein
separates Backup** und lässt sich über denselben Bildschirm wieder importieren.
„Alle Daten löschen“ schließt das Archiv vor dem Entfernen der lokalen Dateien.
Markdown ist eine Analyseansicht, kein vollständiger Restore-Ersatz.

Die Erfassung gilt ab Installation dieses Codes und nur für Daten, die Fjelia
selbst empfängt. Bereits vom Band gelöschte Aufnahmen werden dadurch nicht
zurückgeholt. Der bestehende begrenzte Zeitraum und die bestehende Pagination
beim Herstellerabruf werden nicht verändert; es wird kein vollständiger
historischer Herstellerexport versprochen.

### Aufnahmezuordnungen ergänzen

1. Vollständiges JSON exportieren und Original unverändert als Backup behalten.
2. In `events` die tatsächlichen Frame-IDs (`sessionId`, `sequence`) und HEX prüfen.
3. Unter `recordings` eine ausdrücklich rekonstruierte Aufnahme mit Bytebereichen
   eintragen. Das folgende Beispiel zeigt nur die Struktur und ist kein reales
   Messpaar. IDs, Grenzen und Zeiten müssen aus den echten Daten stammen.
4. Eine tatsächliche `results[].id` als `resultId` verwenden; bei unsicherer
   Zuordnung `candidate` wählen. `confirmed` erfordert eine belegte Zuordnung.
5. Das annotierte JSON über den Archivbildschirm importieren und die erzeugte
   Markdown-Tabelle prüfen. Es entstehen keine Einträge im normalen BP-Verlauf.

```json
{
  "id": "<eigene Aufnahme-ID>",
  "sessionId": "<tatsächliche Session-ID>",
  "measuredAt": null,
  "decoderVersion": "manual-analysis-v1",
  "completeness": "unknown",
  "calibrationId": null,
  "parts": [
    {"sequence": 1, "start": 0, "end": 20},
    {"sequence": 2, "start": 0, "end": 20}
  ],
  "links": [
    {
      "resultId": "<tatsächliche Herstellerergebnis-ID>",
      "method": "<Begründung der Zuordnung>",
      "status": "candidate",
      "notes": "<offene Fragen>"
    }
  ]
}
```

### Verifikation

- 10 Archivtests: Originalbytes und Wiederholungen, Multi-Frame-Bytebereiche,
  unzugeordnete BP/HR-Antworten, verlustfreier JSON-Roundtrip, atomarer Rollback,
  unveränderliche Frames, Kontotrennung, unterbrochene Sessions und Wiederholung
  nach Speicherfehlern.
- 1 Widgettest für den Archivbildschirm bei schmalem Display und großer Schrift.
- Bestehende Authentifizierungs-, Lösch-, BP-Import-, Architektur- und
  Lokalisierungsprüfungen erfolgreich (zusammen 45 App-Tests einschließlich
  der Archivtests; der korrigierte Widgettest wurde separat erneut ausgeführt).
- 19 Tests im optionalen Service-Paket erfolgreich, einschließlich vorhandener
  Protokoll-/Pairing-/Lock-/Cloud-Tests und neuer Listener-Fehlerisolation.
- Statische Analyse der betroffenen App-/Service-Dateien ohne Befund.
- Noch kein Build auf dem persönlichen Band physisch geprüft; keine Änderung
  an einem installierten Produktions-Build und kein Deployment durchgeführt.

### Noch nicht implementiert / nicht belegt

- Automatischer Decoder für Aufnahmegrenzen, Abtastrate, Kanäle oder PPG-Samples.
- Automatische Verknüpfung von Aufnahmen und Herstellerergebnissen.
- Automatische Abfrage der Hersteller-Kalibrierungshistorie.
- Trainiertes persönliches Modell oder lokale Blutdruckberechnung.
- Physischer Nachweis der Erfassung auf dem konkreten Band mit dieser Änderung.

Dazu fehlen weiterhin echte vollständige Rohaufnahmen und eine belegte
Zuordnung. `recordingBytes()` kann ausdrücklich zugeordnete Bytebereiche in
Reihenfolge zusammensetzen, interpretiert diese aber noch nicht als PPG.

## Weitere Forschung

- Aktiia-Patente zur optischen Blutdruckmessung
- CSEM Optical Blood Pressure Monitoring
- Veröffentlichungen von Josep Solà
- Single-site PPG Blood Pressure Estimation
- Calibration-based Cuffless Blood Pressure Estimation
- Pulse Wave Morphology Blood Pressure Regression

### Quellen

- Solà et al., *Aktiia Bracelet: Monitoring of Blood Pressure using Off-the-shelf Optical Sensors*, EMBC 2019. Bereitgestellte Datei: `aktiia-EMBC2019-Sola-AktiiaBraceletMonitoringofBloodPressureusingOff-the-shelfOpticalSensors.pdf`.
- Im Manuskript referenzierte Veröffentlichung: J. Solà et al., IEEE Pulse, 2018, https://doi.org/10.1109/MPUL.2018.2856960 (noch nicht separat ausgewertet).
- AAMI/ISO 81060-2:2018 (im Manuskript referenziert).

## Nächste Schritte

- [x] Passives Archiv mit Session-/Frame-Erfassung und expliziter Aufnahme-Zuordnung umsetzen; produktive Löschbedingungen unverändert lassen.
- [ ] HEX-/BP-/HR-Tabelle oben mit echten vollständigen Aufnahmen und bestätigten Herstellerwerten füllen.
- [ ] Konkretes Bandmodell, Firmware und Analog-Frontend/ADC identifizieren.
- [ ] 5–10 vollständige RAW-Hex-Datensätze mit zugehörigen Blutdruckwerten bereitstellen.
- [ ] BLE-UUIDs bzw. Herkunft der HTTP-Payloads dokumentieren.
- [ ] Binärformat analysieren und dekodierbare Signale identifizieren.
- [x] Lokalen Datensammler ergänzen (passiv, mit dokumentierten Ausfallgrenzen).
- [ ] Kalibrierungsdaten und unabhängige Referenzmessungen erfassen.
- [ ] Baseline und XGBoost-Modell trainieren.
- [ ] Zeitlich getrennte Evaluation durchführen.
- [ ] Offline-Inferenz und optional eigenen Server implementieren.

**Projektstatus:** Passiver lokaler Datensammler, separate Datenbank, explizite Multi-Frame-Zuordnungen und JSON-/Markdown-Import/Export implementiert. Noch keine echten RAW-Datensätze analysiert, kein automatischer Signaldecoder implementiert und kein Modell trainiert. Die vorgeschlagenen Formeln und Modelle sind Hypothesen, keine rekonstruierte Herstellerimplementierung.
