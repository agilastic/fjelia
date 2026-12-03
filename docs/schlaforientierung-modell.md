---
title: "Wie viel Schlaf könnte heute sinnvoll sein? Ein transparenter Modellvorschlag für Fjelia"
description: "Schlaf-/Wachhistorie, persönliche Messwerte und nachvollziehbare Mathematik für eine automatische Schlaforientierung."
date: 2026-12-01
lang: de
status: draft
version: "0.2"
---

# Wie viel Schlaf könnte heute sinnvoll sein?

## Ein transparenter Modellvorschlag für Fjelia

**Methodenentwurf für einen Blog- und Paper-Beitrag auf fjelia.com.**
Stand: 1. Dezember 2026. Keine begutachtete Publikation und keine abgeschlossene
Validierungsstudie. Das hier beschriebene dynamische Modell ist im lokalen
Entwicklungsstand als `homeostatic-v1` implementiert. Das ist keine Aussage über
eine bereits veröffentlichte App-Version. Datenvoraussetzungen und Umsetzung
werden unten gesondert beschrieben.

## Kurzfassung

Eine kurze Nacht, ein anstrengender Trainingstag und eine niedrige HRV werfen
eine naheliegende Frage auf: Wie lange sollte ich heute schlafen? Eine Uhr kann
Schlafdauer und physiologische Signale schätzen. Einen persönlichen biologischen
Schlafbedarf misst sie damit noch nicht unmittelbar.

Wir schlagen eine automatische Schlaforientierung mit zwei getrennten Aufgaben
vor: Die zeitlich geordnete Schlaf-/Wachhistorie bestimmt einen modellierten
Schlafdruck. Persönliche Vergleichswerte für HRV, Ruhepuls und weitere verfügbare
Metriken entscheiden, aus welchen abgeschlossenen Nächten das Modell lernen
darf. Anschließend wird die Schlafgleichung nach einer Vergleichsdauer aufgelöst.

Das Ergebnis ist eine experimentelle Orientierung mit Herkunft und
Datenqualitätsangaben. Es bestätigt weder einen individuellen Mindestbedarf noch
vollständige Erholung. Die Kombination aus Historienreferenz, Auswahlregeln,
Kalibrierung und Ausgabebegrenzung ist unser Methodenentwurf. Die angeführten
Studien validieren diese Kombination nicht.

## 1. Wissenschaftlicher Hintergrund

### Schlafdruck und innere Uhr erfüllen unterschiedliche Aufgaben

Das Zwei-Prozess-Modell beschreibt das Zusammenwirken eines schlaf-/wachabhängigen
homeostatischen Prozesses S und eines zirkadianen Prozesses C. Die grundlegenden
Arbeiten von [Borbély (1982)](https://pubmed.ncbi.nlm.nih.gov/7185792/) und
[Daan, Beersma und Borbély (1984)](https://research.rug.nl/en/publications/timing-of-human-sleep-recovery-process-gated-by-a-circadian-pacem/)
bilden den Ausgangspunkt. S ist eine Modellgröße; daraus folgt keine direkte
Messung eines bestimmten Stoffes oder einer „Erholungsreserve“ durch ein Wearable.

Unser Entwurf verwendet die exponentielle Fortschreibung des homeostatischen
Zustands. **Er enthält noch keine individuelle zirkadiane Phase und keine
zirkadian modulierten Einschlaf- oder Aufwachschwellen.** Er ist deshalb kein
vollständiger Nachbau des Zwei-Prozess-Modells. Schlafbeginn, Tageszeit und
Schichtarbeit bleiben wichtige Grenzen seiner Anwendung.

### Eine längere Nacht bestätigt keine vollständige Wiederherstellung

[Belenky et al. (2003)](https://doi.org/10.1046/j.1365-2869.2003.00337.x)
untersuchten 66 Teilnehmende mit sieben Tagen unterschiedlicher Schlafgelegenheit
und anschließenden Erholungsnächten. Bestimmte Leistungseinbußen blieben während
der untersuchten Erholungsphase bestehen. Daraus folgt für unseren Entwurf:
Ein niedriger modellierter Schlafdruck nach einer längeren Nacht darf keine
Aussage wie „vollständig erholt“ auslösen. Die Studie liefert jedoch weder
unsere Auswahlgrenzen noch eine feste Umrechnung verlorener Schlafstunden in
Zusatzminuten.

Erweiterte Modelle wie das
[Unified Model of Performance von Rajdev et al. (2013)](https://bhsai.org/pubs/Rajdev_2013_A_Unified_Mathematical_Model.pdf)
adressieren Leistungsbeeinträchtigungen durch unterschiedliche Schlaf-/Wachverläufe.
Wir implementieren diese Erweiterungen hier nicht. Der einfache Zustand S allein
bildet die länger anhaltenden Folgen chronischer Schlafrestriktion nicht vollständig
ab.

### Persönliche Unterschiede sind relevant, aber schwer zu identifizieren

[Kitamura et al. (2016)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5075948/)
schätzten individuelle asymptotische Schlafdauern aus einem kontrollierten
Schlafverlängerungsprotokoll: 15 junge Männer erhielten über neun aufeinanderfolgende
Labornächte jeweils zwölf Stunden Schlafgelegenheit. Bei zwei Personen konvergierte
die Kurvenanpassung nicht. Gewöhnliche Wochenendnächte sind daher nicht automatisch
ein gleichwertiges Kalibrierungsprotokoll. Unser Verfahren beansprucht keine
Reproduktion dieser individuellen Optimaldauer-Schätzung.

### HRV und Ruhepuls sind Hinweise, keine alleinige Zielgröße

[Roberts et al. (2022)](https://pubmed.ncbi.nlm.nih.gov/34711770/)
beobachteten Änderungen der Ausdauerleistung unter Schlafverlängerung und
Schlafrestriktion, ohne entsprechende Unterschiede der Ruhepuls- und HRV-Werte
zwischen den Bedingungen. Wir dürfen aus unauffälligen Werten deshalb nicht auf
ausreichenden Schlaf oder vollständige Leistungswiederherstellung schließen.

Im vorgeschlagenen Verfahren steuern diese Metriken die Vergleichbarkeit der
Kalibrierungsdaten. Eine direkte Umrechnung von HRV, Ruhepuls oder Atemfrequenz in
eine persönliche biologische Erholungsrate wird nicht vorgenommen.

## 2. Welche Daten gehen ein?

| Eingabe | Verwendung | Grenze |
| --- | --- | --- |
| Zeitgestempelte Schlaf-/Wachabschnitte | Fortschreibung des Modellzustands S | Ruhiges Liegen und Schlaf können verwechselt werden |
| Nächtliche Schlafdauer | Historische Ausgangsreferenz B | Habitualdauer ist kein nachgewiesener Bedarf |
| HRV, vorzugsweise RMSSD | Persönlicher Vergleich für die Kalibrierung | Messverfahren, Quelle und Artefakte beachten |
| Nächtlicher Ruhepuls | Persönlicher Vergleich für die Kalibrierung | Veränderungen haben mehrere mögliche Ursachen |
| Temperaturabweichung und Atemfrequenz | Auffällige Nächte geringer gewichten oder ausschließen | Keine Diagnose und keine direkte Phasenmessung |
| Trainingslast und Stress | Vergleichbarkeit der Nächte beurteilen | Kein fester Schlafminutenzuschlag |
| Vorhandene Müdigkeitsangaben oder RPE | Zusätzlicher Kontext | Anstrengung und Schläfrigkeit sind unterschiedliche Größen |
| Messabdeckung und Quellenwechsel | Verwendbarkeit und Unsicherheit beurteilen | Fehlende Werte sind nicht gleich null |

HRV-Daten unterschiedlicher Messmethoden, etwa Brustgurt-RMSSD und anders
verarbeitete Uhrendaten, werden nicht ohne Prüfung zusammengeführt. Ein
Quellenwechsel unterbricht gegebenenfalls die persönliche Kalibrierung. Ein
Hardware- oder Protokollwechsel innerhalb derselben Quellenkennung ist ohne
zusätzliche Metadaten nicht zuverlässig erkennbar.
Fehlendes Feedback wird nicht als Beschwerdefreiheit interpretiert.

Der Entwurf benötigt keine manuelle Einstellung eines Schlafziels. Zusätzliche
Angaben können Unsicherheit reduzieren, sind aber keine Voraussetzung für die
automatische Ausgangsreferenz.

## 3. Begriffe und Einheiten

| Symbol | Bedeutung | Einheit |
| --- | --- | --- |
| B | Automatische historische Ausgangsreferenz | Stunden |
| S | Modellierter homeostatischer Zustand, zwischen 0 und 1 | Dimensionslos |
| T | Kalibrierter morgendlicher Vergleichszustand im Modell | Dimensionslos |
| Δt | Tatsächlich verstrichene Zeit eines Abschnitts | Stunden |
| D | Ausgegebene Orientierung für die Schlafdauer | Stunden |
| τw, τs | Zeitkonstanten für Wachzustand beziehungsweise Schlaf | Stunden |

`clip(x, lo, hi)` begrenzt x auf das Intervall von lo bis hi. Alle Gleichungen
verwenden natürliche Exponentialfunktionen und natürliche Logarithmen.

Die vorgeschlagenen Zeitkonstanten sind:

$$
\tau_w=18{,}2\;\mathrm{h},\qquad \tau_s=4{,}2\;\mathrm{h}.
$$

Diese Werte werden in Darstellungen der Modellfamilie verwendet; sie sind keine
persönlich gemessenen Konstanten. Ein zahlenmäßiger Bezug ist auch in der
[mathematischen Originalanalyse des Zwei-Prozess-Modells von 2025](https://www.nature.com/articles/s44323-025-00039-z)
dokumentiert. Die Übertragung in unseren begrenzten Dauer-Schätzer ist nicht durch
diese Veröffentlichung validiert.

## 4. Die Berechnung

### Schritt A: Automatische Ausgangsreferenz B

Wir betrachten die 28 Kalendernächte **vor** der bewerteten Nacht. Ausreichende
Historie bedeutet hier mindestens 14 unterschiedliche, gültige Nächte. Pro Datum
wird höchstens ein zusammengeführter Haupteintrag berücksichtigt.

Für die erste Version gelten Dauern zwischen drei und 14 Stunden als technisch
verwendbare Haupteinträge. Diese Auswahl ist ein Artefakt-/Teildatenfilter,
keine Aussage darüber, welche Schlafdauern gesundheitlich angemessen sind.

$$
B=\operatorname{clip}\left(P_{75}(D_1,\ldots,D_n),\,8,\,10\right).
$$

Das obere Quartil wird über den Nearest-Rank-Ansatz bestimmt:
Sortiere die Dauern aufsteigend und verwende den Eintrag mit dem einsbasierten
Index `ceil(0.75 * n)`. B wird auf Viertelstunden gerundet. Bei weniger als
14 gültigen Nächten setzen wir B auf acht Stunden.

Die Acht-Stunden-Untergrenze verhindert innerhalb dieses Entwurfs, dass
gewohnheitsmäßig kurze Nächte allein einen immer kürzeren Vergleichswert
erzeugen. Sie ist keine universelle biologische Mindestdauer. Ebenso wenig
belegt die Zehn-Stunden-Begrenzung, dass darüber hinausgehender Schlaf unnötig
wäre. Beide Werte sind ausdrücklich Heuristiken für diesen Erwachsenen-Prototyp.

### Schritt B: Schlaf-/Wachhistorie in S überführen

Für einen bekannten Wachabschnitt:

$$
S_{\mathrm{neu}}=1-(1-S_{\mathrm{alt}})\exp(-\Delta t/\tau_w).
$$

Für einen bekannten Schlafabschnitt:

$$
S_{\mathrm{neu}}=S_{\mathrm{alt}}\exp(-\Delta t/\tau_s).
$$

Wir verarbeiten alle Abschnitte in Zeitreihenfolge. Ein verlässlich erkannter
Nap senkt S im Modell; eine verlässlich erkannte nächtliche Wachphase lässt S
wieder steigen. Schlafstadien erhalten keine erfundenen Beschleunigungsfaktoren
für den Abbau von S.

Vor der Verarbeitung werden überlappende Aufzeichnungen zusammengeführt.
Widersprüchliche Zustände bleiben ungeklärt, bis eine Quellenentscheidung
möglich ist. Außerhalb aufgezeichneter Schlafereignisse wird nur dann Wachzeit
angenommen, wenn die Datengrundlage diese Annahme stützt.

**Für Datenlücken führen wir ein Zustandsintervall fort.** Für eine Lücke der
Länge Δt gilt als konservative Spannweite:

$$
S_{\min,\mathrm{neu}}=S_{\min,\mathrm{alt}}\exp(-\Delta t/\tau_s),
$$

$$
S_{\max,\mathrm{neu}}=1-(1-S_{\max,\mathrm{alt}})\exp(-\Delta t/\tau_w).
$$

Beim Start ohne bekannte Vorgeschichte kann das Intervall zunächst [0, 1]
betragen. Nachfolgende bekannte Abschnitte engen es ein. Aus dem unbekannten
Startzustand wird keine präzise persönliche Empfehlung abgeleitet.
Verstrichene Zeit wird anhand eindeutiger Zeitstempel berechnet; Sommerzeit und
Reisen dürfen keine künstlichen Wach- oder Schlafstunden erzeugen.

Liegen nur nächtliche Summen ohne zeitliche Anordnung der Wachphasen vor, ist
der genaue Endzustand nicht eindeutig bestimmbar. Die Reihenfolge darf nicht
stillschweigend erfunden werden.

### Schritt C: Persönliche Messwerte robust normalisieren

Für jede Metrik x verwenden wir ausschließlich ihre jeweils vorherigen
28 vergleichbaren Nächte:

$$
z_x=\frac{x-\operatorname{Median}(x)}
{\max\left(1{,}4826\operatorname{MAD}(x),\varepsilon_x\right)},
$$

$$
\operatorname{MAD}(x)=\operatorname{Median}
\left(\left|x-\operatorname{Median}(x)\right|\right).
$$

Für HRV wird `ln(RMSSD)` verwendet; RMSSD muss dafür positiv und technisch
gültig sein. Der Faktor 1,4826 ist die übliche Normalverteilungs-Skalierung der
Medianabweichung. Der resultierende robuste Vergleich ist kein medizinischer
Test und liefert keine garantierten Wahrscheinlichkeiten.

Vorgeschlagene technische Untergrenzen für den Nenner:

| Metrik | ε |
| --- | ---: |
| ln(RMSSD) | 0,05 |
| Ruhepuls | 2 bpm |
| Atemfrequenz | 0,5 Atemzüge/min |
| Temperaturabweichung | 0,15 °C |
| Stress innerhalb derselben Quellenskala | 1 |
| ln(1 + Trainingslast) innerhalb derselben Berechnung | 0,1 |

Diese Untergrenzen verhindern instabile Quotienten bei sehr kleiner Streuung.
Ihre konkrete Wahl muss mit realen Daten untersucht werden. Trainingslast kann
bei stark schiefer Verteilung über `ln(1 + Last)` verglichen werden; Stress nur
innerhalb derselben Quelle und Skala. Auch dafür wird keine universelle
Geräteübergreifbarkeit unterstellt.

### Schritt D: Kalibrierungsnächte auswählen

Die Grundidee lautet: Wir lernen aus abgeschlossenen Nächten, deren Folgemorgen
physiologisch vergleichbar erscheint und deren Aufzeichnung verwendbar ist.
Für einen ersten überprüfbaren Prototyp schlagen wir folgende Kriterien vor:

| Prüfung | Vorgeschlagene Bedingung |
| --- | --- |
| HRV | zHRV ≥ −0,5 |
| Ruhepuls | zRHR ≤ 0,5 |
| Atemfrequenz, wenn vorhanden | Betrag des z-Werts ≤ 2 |
| Temperatur, wenn vorhanden | Betrag des z-Werts ≤ 2 |
| Trainingslast und Stress, wenn vorhanden | Kein oberer Ausreißer; zunächst z ≤ 1,5 |
| Zeitliche Zustandszuordnung | Mindestens 90 % des ausgewerteten Nachtfensters eindeutig zugeordnet |
| Fehlende Werte | Nicht als unauffällige Messung einsetzen |

Die Grenzen sind Hypothesen für eine Methodenprüfung. Sie diagnostizieren
weder einen Infekt noch ausreichenden Schlaf. Für eine erste persönliche
Kalibrierung verlangen wir gültige HRV- und Ruhepulswerte mit ausreichender
eigener Vergleichshistorie. Fehlende zusätzliche Metriken werden mit ihrer
Abwesenheit dokumentiert; sie verbessern nicht die Aussagekraft.

Müdigkeit oder ungewöhnlich hohes RPE können eine zusätzliche Ausnahmemarkierung
begründen, wenn entsprechende Angaben bereits vorliegen. Daraus werden keine
Schlafminuten berechnet.

### Schritt E: Den morgendlichen Vergleichszustand T kalibrieren

Für Kalibrierungsnächte darf die Unsicherheit des Zustands höchstens 0,02
betragen. Zusätzlich verlangen wir
`4,2 × ln(Smax / Smin) ≤ 0,75 Stunden`. Ein absolut kleiner Bereich nahe null
kann sonst trotzdem mehrere Stunden Modellunsicherheit bedeuten. Bei
`Smin = 0` wird die Nacht nicht zur persönlichen Kalibrierung verwendet.

Zunächst berechnen wir einen rein modellinternen Startwert. Für einen regelmäßigen
24-Stunden-Rhythmus mit B Stunden Schlaf definieren wir:

$$
a=\exp(-(24-B)/\tau_w),\qquad b=\exp(-B/\tau_s).
$$

Im periodischen Gleichgewicht gilt für den Zustand beim Aufwachen:

$$
T_{\mathrm{Referenz}}=\frac{b(1-a)}{1-ab}.
$$

Diese Gleichung folgt aus der Fortschreibung eines Wachabschnitts und eines
Schlafabschnitts über einen vollständigen Modelltag. Sie bestimmt keinen
zirkadianen Phasenwinkel. Für B = 8 ergibt sich ungefähr
`TReferenz = 0,0928`.

Aus mindestens zehn geeigneten abgeschlossenen Nächten im vorherigen
28-Tage-Fenster bilden wir anschließend:

$$
T_{\mathrm{beobachtet}}=
\operatorname{Median}\left(S_{\mathrm{Aufwachen},i}\right).
$$

Nur ausreichend bestimmte Zustände werden verwendet. Die Zahl zehn ist eine
vorläufige Mindestanforderung, kein Beleg für statistisch ausreichende
Personalisierung. Bei weniger geeigneten Nächten verwenden wir den
Referenzzustand und kennzeichnen die fehlende Kalibrierung.

In der implementierten Version darf die Zustandsbreite beim Aufwachen höchstens
0,02 betragen; der Mittelpunkt dieses engen Intervalls geht in den Median ein.
Die robuste HRV- und Ruhepuls-Normalisierung verlangt jeweils mindestens
14 gültige frühere Werte aus einer vergleichbaren Quelle. Alle Grenzwerte
bleiben technische Heuristiken.

Für eine einseitig begrenzte Anpassung setzen wir:

$$
T_{\mathrm{Kandidat}}=
\min\left(T_{\mathrm{beobachtet}},T_{\mathrm{Referenz}}\right),
$$

$$
T_{\mathrm{neu}}=
\min\left(T_{\mathrm{Referenz}},\,
0{,}9T_{\mathrm{alt}}+0{,}1T_{\mathrm{Kandidat}}\right).
$$

Die äußere Begrenzung berücksichtigt auch einen Wechsel von B zwischen zwei
Auswertungstagen. Jeder abgeschlossene Nacht-/Folgemorgen-Datensatz darf eine
Aktualisierung höchstens einmal auslösen; häufiges Öffnen der App darf die
Kalibrierung nicht beschleunigen. Ohne geeigneten neuen Datensatz bleibt eine
vorhandene Kalibrierung unverändert, solange Quelle und Modellversion passen.
Beim Zurücksetzen beginnt sie wieder bei TReferenz.

Die gewählten 90/10-Prozent-Gewichte sind eine Glättungsheuristik. Der Wert T
bleibt ein aus derselben Modellrechnung abgeleiteter Vergleichszustand. Ihn
auszuwählen oder zu glätten liefert keine unabhängige biologische Validierung.

### Schritt F: Schlafdauer aus der Schlafgleichung ableiten

Für einen bewerteten Schlafbeginn kennen wir den modellierten Zustand SBett.
Wir bestimmen die Zeit, nach der die Schlafgleichung den Vergleichszustand T
erreichen würde:

$$
D_{\mathrm{roh}}=\tau_s
\max\left(0,\ln\frac{S_{\mathrm{Bett}}}{T}\right).
$$

Für SBett = 0 ist die Modellzeit null. T muss strikt positiv sein. Negative,
nicht endliche oder inkonsistente Eingaben werden verworfen. Die berechnete
Zeit setzt einen zusammenhängenden Schlafabschnitt voraus; noch nicht bekannte
zukünftige Wachphasen werden dadurch nicht vorhergesagt.

Für die Ausgabe des ersten Prototyps gilt:

$$
D=\operatorname{clip}
\left(D_{\mathrm{roh}},\,B,\,\min(B+1,10)\right).
$$

D wird auf die nächste Viertelstunde gerundet. Mehr als eine Stunde über B
wird durch diese erste Version nicht ausgegeben. Ein häufig erreichtes Limit
ist ein Signal zur Modellprüfung, kein Beleg, dass die Begrenzung biologisch
richtig wäre.

Eine dynamische Ausgabe wird in `homeostatic-v1` nur verwendet, wenn mindestens
14 Referenznächte vorhanden sind, mindestens 90 % der vorherigen 24 Stunden
klassifiziert sind, die Zustandsbreite am Schlafbeginn höchstens 0,05 beträgt
und die unbeschnittene Modell-Dauerspanne höchstens 45 Minuten breit ist.
Die Prüfung erfolgt vor der Begrenzung auf B bis B+1: Ein Ausgabelimit darf
Unsicherheit nicht nur scheinbar beseitigen. Andernfalls bleibt die eigene
historische Fjelia-Referenz der Hauptwert. Die Geräteschätzung wird separat
angezeigt.

Weil S vom Schlafbeginn abhängt, muss eine Vorhersage für einen späteren Abend
ihren angenommenen Zeitpunkt nennen. Aus dem Modell folgt noch keine optimale
Bettzeit. Auch Zeit im Bett und tatsächliche Schlafzeit bleiben getrennte
Größen; eine unbekannte Einschlaflatenz wird nicht ergänzt.

## 5. Ein vollständig durchgerechnetes Beispiel

Die folgenden Werte sind synthetisch und stammen nicht aus Nutzerdaten:

| Größe | Wert |
| --- | ---: |
| Automatische Ausgangsreferenz B | 8 h |
| Modellierter Abendzustand SBett | 0,72 |
| Bereits kalibrierter Vergleichszustand T | 0,09 |
| Zeitkonstante τs | 4,2 h |

T = 0,09 liegt unter dem Referenzwert von ungefähr 0,0928 und ist damit mit
der vorgeschlagenen Begrenzung vereinbar. Für das Beispiel wird eine bereits
stabile Kalibrierung angenommen; der Wert wird nicht erst aus dieser einen
Nacht gelernt.

$$
D_{\mathrm{roh}}=4{,}2\ln(0{,}72/0{,}09)
=4{,}2\ln(8)
\approx8{,}73365\;\mathrm{h}.
$$

Die zulässige Ausgabespanne ist hier [8, 9] Stunden. Nach Viertelstundenrundung
ergibt sich **8 Stunden 45 Minuten**.

Eine passende Formulierung wäre:

> Modellorientierung für den angenommenen Schlafbeginn: ungefähr 8 Stunden
> 45 Minuten Schlaf. Aus Schlaf-/Wachhistorie und einer persönlichen
> Kalibrierung abgeleitet; kein Nachweis vollständiger Erholung.

### Rechenkontrolle mit Python

Der folgende Code reproduziert die Kernarithmetik des Beispiels. Er ist keine
vollständige Datenpipeline und nicht der aktuelle Fjelia-Produktcode.

```python
from math import exp, floor, isfinite, log

TAU_WAKE = 18.2
TAU_SLEEP = 4.2


def advance(s: float, hours: float, asleep: bool) -> float:
    if not (isfinite(s) and 0 <= s <= 1):
        raise ValueError("Invalid model state")
    if not (isfinite(hours) and hours >= 0):
        raise ValueError("Invalid elapsed time")
    if asleep:
        return s * exp(-hours / TAU_SLEEP)
    return 1 - (1 - s) * exp(-hours / TAU_WAKE)


def reference_wake_state(base_hours: float) -> float:
    if not (isfinite(base_hours) and 8 <= base_hours <= 10):
        raise ValueError("Reference outside this prototype's range")
    a = exp(-(24 - base_hours) / TAU_WAKE)
    b = exp(-base_hours / TAU_SLEEP)
    return b * (1 - a) / (1 - a * b)


def duration_hours(base: float, bedtime_s: float, target_s: float) -> float:
    reference_wake_state(base)  # Validate the prototype's base range.
    if not (isfinite(bedtime_s) and 0 <= bedtime_s <= 1):
        raise ValueError("Invalid bedtime state")
    if not (isfinite(target_s) and 0 < target_s <= 1):
        raise ValueError("Invalid comparison state")
    raw = 0.0 if bedtime_s == 0 else max(0.0, TAU_SLEEP * log(bedtime_s / target_s))
    bounded = min(max(raw, base), min(base + 1, 10.0))
    return floor(bounded * 4 + 0.5) / 4


print(reference_wake_state(8.0))
print(duration_hours(8.0, 0.72, 0.09))
```

Erwartete gerundete Werte: `0.0928` und `8.75`.

## 6. Was passiert nach wiederholt kurzen Nächten?

Der Zustand S kann nach einem längeren Schlafabschnitt deutlich sinken. Daraus
folgt nicht, dass die längerfristigen Folgen vorheriger Restriktion verschwunden
sind. Deshalb bleibt ein separater Verlaufshinweis bestehen, etwa zur Zahl
aufgezeichneter kurzer Nächte und zur Datenabdeckung im vergangenen
Sieben-Tage-Fenster. Fehlende Nächte werden dabei nicht als kurz oder ausreichend
klassifiziert.

Dieser Hinweis wird nicht in einen zweiten Schlafminuten-Aufschlag umgewandelt.
Er kann die Aussagekraft der Orientierung begrenzen. Eine Ausgabe von acht
Stunden oder eine unauffällige HRV erzeugt keine automatische Entwarnung.

## 7. Unsicherheit und Grenzen

- **Modellzustand statt Messung:** S und T werden berechnet. Sie sind weder
  gemessene Adenosinkonzentrationen noch validierte individuelle Erholungsgrade.
- **Unvollständige Historie:** Unsicherheit überträgt sich auf die Zustands-
  und Dauerspanne. Bei zu breiter Spanne bleibt nur die gekennzeichnete
  Ausgangsreferenz. Ein numerisches Zustandsintervall ist noch kein statistisch
  kalibriertes Konfidenzintervall.
- **Keine vollständige innere Uhr:** Schichtarbeit, Jetlag und stark wechselnde
  Schlafzeiten können mit diesem Entwurf nicht ausreichend beschrieben werden.
- **Keine freie Schlafgelegenheit nachgewiesen:** Lange Nächte identifizieren
  nicht automatisch freien, ungestörten Schlaf ohne soziale Einschränkungen.
- **Zirkuläre Kalibrierung:** Gute Auswahlwerte am Folgemorgen und ein passender
  Modellzustand beweisen noch keinen kausalen Nutzen der vorgeschlagenen Dauer.
- **Einseitige Grenzen:** Die Acht-Stunden-Untergrenze erlaubt keine Erkennung
  eines tatsächlich niedrigeren individuellen Bedarfs; die Zehn-Stunden-Grenze
  erlaubt keine Erkennung eines tatsächlich höheren Bedarfs.
- **Begrenzte Zielgruppe:** Die Zahlen dieses Entwurfs dürfen nicht ungeprüft
  auf Kinder, besondere Erkrankungen oder andere spezielle Situationen
  übertragen werden. Das Verfahren ist keine Behandlung einer Schlafstörung.

## 8. Was ist in Fjelia bereits implementiert?

Im lokalen Entwicklungsstand vom 1. Dezember 2026 sind die historische
Ausgangsreferenz sowie die S/T-Rechnung als `homeostatic-v1` implementiert.
Ein gemeinsamer Leser rekonstruiert bis zu 84 Tage Vorgeschichte für
Tagesansicht, Synchronisation, gemeinsamen Health-View und KI-Kontext. So stehen
auch die früheren Vergleichsfenster zur Verfügung, die für eine Kalibrierung
innerhalb der jüngsten 28 Tage benötigt werden.

Die Kalibrierung wird bei jeder Auswertung aus den abgeschlossenen Daten
rekonstruiert. Häufiges Öffnen der App erzeugt keine zusätzlichen Updates.
Quellenwechsel, unklare Intervalle und fehlende optionale Werte bleiben im
Ergebnis nachvollziehbar. Die Herkunft einzelner Metriken wird berücksichtigt,
soweit die gespeicherten Quellenmetadaten dies erlauben.

**Vollständige Nachtdaten sind keine vollständige Tageshistorie.** Der Leser
verwendet gespeicherte Quell-Schlafphasen und tatsächlich abgeschlossene
Trainingsaufzeichnungen als bekannte Wachintervalle. Eine aus Summenwerten
nachträglich erzeugte Schlafphasengrafik wird nicht als gemessene Zeitfolge
eingesetzt. Unbeobachtete Tagesabschnitte bleiben unbekannt. Bei normalen
nächtlichen Garmin-Daten ohne ausreichende Tagesklassifikation kann deshalb
die historische Referenz statt einer dynamischen Anpassung erscheinen.

Hauptwert ist Fjelias eigene Orientierung; bei unzureichenden Daten ist sie
ausdrücklich als Referenz erkennbar. Ein importierter Garmin- oder anderer
Gerätebedarf bleibt unverändert gespeichert und wird daneben als Vergleich
mit seiner Quelle angezeigt. Der importierte Schlafscore ist eine separate
Größe und wird durch die neue Dauerorientierung nicht neu validiert.

Numerische, Integrations- und Oberflächentests prüfen die Implementierung.
Sie sind keine wissenschaftliche Validierung dieses Modells. Aus dem lokalen
Stand folgt keine Aussage darüber, welche veröffentlichte App-Version ihn
enthält; die Voraussetzungen einer prospektiven Studie bleiben bestehen.

## 9. Wie müsste der Vorschlag geprüft werden?

Eine belastbare Prüfung benötigt mehr als ein plausibles Zahlenbeispiel:

1. **Numerische Reproduktion:** Exponentialverläufe, periodischer Referenzzustand,
   Naps, Wachphasen, Nullzeiten und Datenlücken müssen konsistent berechnet werden.
2. **Zeitliche Trennung:** Jede historische Vorhersage darf nur Daten verwenden,
   die vor ihrem Ausgabezeitpunkt verfügbar waren. Der Folgemorgen einer
   Testnacht darf nicht in deren vorherige Kalibrierung gelangen.
3. **Vergleich gegen einfache Verfahren:** Die neue Methode muss einen Vorteil
   gegenüber einer festen Referenz und der bestehenden Quartilsreferenz zeigen.
4. **Unabhängige Ergebnisse:** Neben Wearable-Werten sind beispielsweise
   Schläfrigkeit und standardisierte Leistungsmaße nötig. HRV allein reicht als
   Erfolgskriterium nicht aus.
5. **Prospektive Prüfung:** Zunächst verdeckt berechnete Prognosen, danach ein
   geeignetes Studienprotokoll für tatsächlich befolgte Orientierungen. Ein
   beobachteter Zusammenhang allein belegt keine wirksame Intervention.
6. **Prüfung der Heuristiken:** Fensterlänge, Mindestzahlen, Zeitkonstanten,
   Auswahlgrenzen und Ausgabelimits benötigen Sensitivitätsanalysen und eine
   Bewertung bei Quellenwechseln und unterschiedlichen Personengruppen.

Bis entsprechende Ergebnisse vorliegen, bleiben sowohl der Blogbeitrag als
auch das Verfahren ein transparent dokumentierter Methodenentwurf.

## Literatur und Quellen

Die Quellen stützen unterschiedliche Teile des Hintergrunds. Keine der folgenden
Arbeiten validiert die gesamte hier vorgeschlagene Fjelia-Berechnung.

1. **Borbély AA (1982).** A two process model of sleep regulation.
   *Human Neurobiology*, 1(3), 195–204.
   [PubMed](https://pubmed.ncbi.nlm.nih.gov/7185792/).
2. **Daan S, Beersma DGM, Borbély AA (1984).** Timing of human sleep:
   recovery process gated by a circadian pacemaker.
   *American Journal of Physiology*, 246(2), R161–R178.
   [Universität Groningen: Originalpublikation und Abstract](https://research.rug.nl/en/publications/timing-of-human-sleep-recovery-process-gated-by-a-circadian-pacem/).
3. **Borbély AA, Achermann P (2000).** Sleep Homeostasis and Models of Sleep
   Regulation. In: *Principles and Practice of Sleep Medicine*, 3. Auflage.
   [Autorenkapitel, bereitgestellt von der University of Pennsylvania](https://www.med.upenn.edu/cbti/assets/user-content/documents/TwoProcessModel--PPSChapter-Borbley.pdf).
4. **Belenky G et al. (2003).** Patterns of performance degradation and
   restoration during sleep restriction and subsequent recovery: a sleep
   dose-response study. *Journal of Sleep Research*, 12(1), 1–12.
   [DOI: 10.1046/j.1365-2869.2003.00337.x](https://doi.org/10.1046/j.1365-2869.2003.00337.x).
5. **Kitamura S et al. (2016).** Estimating individual optimal sleep duration
   and potential sleep debt. *Scientific Reports*, 6, 35812.
   [Originalarbeit](https://pmc.ncbi.nlm.nih.gov/articles/PMC5075948/),
   [DOI: 10.1038/srep35812](https://doi.org/10.1038/srep35812).
6. **Rajdev P et al. (2013).** A unified mathematical model to quantify
   performance impairment for both chronic sleep restriction and total sleep
   deprivation.
   [Originalarbeit beim Forschungsinstitut](https://bhsai.org/pubs/Rajdev_2013_A_Unified_Mathematical_Model.pdf).
7. **Roberts SSH, Aisbett B, Teo WP, Warmington SA (2022).** Monitoring Effects
   of Sleep Extension and Restriction on Endurance Performance Using Heart Rate
   Indices. *Journal of Strength and Conditioning Research*, 36(12), 3381–3389.
   [PubMed](https://pubmed.ncbi.nlm.nih.gov/34711770/),
   [DOI: 10.1519/JSC.0000000000004157](https://doi.org/10.1519/JSC.0000000000004157).
8. **Skeldon AC, Dijk DJ (2025).** The complexity and commonness of the
   two-process model of sleep regulation from a mathematical perspective.
   *npj Biological Timing and Sleep*, 2, 24.
   [Originalanalyse und DOI: 10.1038/s44323-025-00039-z](https://www.nature.com/articles/s44323-025-00039-z).
