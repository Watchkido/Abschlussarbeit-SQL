# 🧠 Kreditrisikoanalyse & Risikoadjustiertes Pricing

**SQL Abschlussprojekt von Frank Albrecht – Untersuchung von Kreditvergabe, Risikoklassifikation und Preisgestaltung**

---

## 📋 Projektkontext

Das Kerngeschäft der Bank liegt in der Vergabe unbesicherter Konsumentenkredite an Privatkunden.  
Vor dem Hintergrund steigender Anforderungen an Risikotransparenz und Effizienz wurden zwei strategische Anliegen des Vorstands identifiziert:

---

### **A. Optimierung der Kreditüberwachung (Post-Loan-Monitoring)**

**Status quo:**  
Der aktuelle Überwachungsprozess folgt einem undifferenzierten, standardisierten Ansatz („One-size-fits-all“).  
Das führt zu unverhältnismäßig hohen Monitoring-Kosten – unabhängig vom individuellen Risikoprofil des Kreditnehmers.

**Ziel:**  
Einführung eines risikodifferenzierten Monitorings mit adaptiver Intensität –  
Hochrisikokredite sollen engmaschiger, Niedrigrisikoengagements ressourcenschonender überwacht werden.

**Beitrag der Datenanalyse:**

- Identifikation bonitätsrelevanter Merkmale und Risikofaktoren
- Bildung homogener Risikogruppen (Segmentierung)
- Entwicklung eines datengetriebenen Monitoringsystems

---

### **B. Überprüfung von Kreditvergabeprozessen & Risikoadjustiertem Pricing**

**Beobachtung:**  
Es bestehen Hinweise auf Abweichungen von internen Kreditvergaberichtlinien – insbesondere bzgl. Kredithöhe und Zinssatzvergabe.

**Spezifisches Risiko:**  
Kreditnehmer mit erhöhtem Risikoprofil erhalten potenziell überproportionale Kreditbeträge oder zu günstige Konditionen.  
Dies deutet auf eine risikoblinde Bepreisung („non-risk-adjusted pricing“) hin.

**Beitrag der Datenanalyse:**

- Quantitative Prüfung der Einhaltung interner Richtlinien
- Analyse der Risikosensitivität des Pricings anhand von Credit Score, Einkommen und Verschuldung

---

## 🎯 Zielsetzung der Analyse

Die datengetriebene Untersuchung auf Basis des Datensatzes  
[`credit_risk_dataset.csv`](data/credit_risk_dataset.csv) soll:

- eine **risikoorientierte Kreditüberwachung** ermöglichen
- die **Regelkonformität & Risikosensitivität** der Kreditvergabe evaluieren
- Handlungsempfehlungen für das Management ableiten

---

## 🧹 Datenaufbereitung

- Nullwerte wurden durch Durchschnittswerte ersetzt
- Altersangaben korrigiert (z. B. unrealistische Werte > 100 Jahre bereinigt)
- Berufserfahrung auf statistisch plausible Mittelwerte normalisiert

---

## 📊 Analyseergebnisse

### Zinssätze & Kreditbewertung

- Minimaler Zinssatz für Loan Grade B–E: **ab 6 %**
- Durchschnittliche Zinssätze B–G: **11 %–19 %**
- Kredite bis max. **35.000 €**, niedrigster Zinssatz: **5,42 %**
- Kreditanteil am Einkommen (D–G): **21–24 %**

---

## 💶 Kreditsummen & Einkommen

- Auffällige Muster bei Kreditbeträgen (häufig auf „00“, „25“, „50“ oder „75“)
- Einkommens-Endziffern 3, 5 oder 7 → höhere Ausfallraten
- Negative Korrelation zwischen Einkommen und Kreditlast (r = −0,25)
- Positive Korrelation zwischen Einkommen und Kredithöhe (r = 0,6)
- Berufserfahrung korreliert nur schwach mit Einkommen (r = 0,14)

---

## 📉 Neue Risikostufen-Definition

Auf Basis der ermittelten Muster wurden neue Risikostufen definiert:

![Diagramm der neuen Risikostufen](images/Neue Risikostufen.png)

---

## 📈 Durchschnittliche Ausfallwahrscheinlichkeit nach Einkommens-Endziffer

![Durchschnittliche Ausfallwahrscheinlichkeit nach Centbetrag des Einkommens](images/einkommen_endziffern.png)

---

## 📊 Ausfallrate nach Einkommens-Endziffer

![Ausfallrate nach Einkommens-Endziffer](images/ausfallrate.png)

---

## 🏦 Ablauf der Kreditprüfung im Unternehmen

![Ablauf der Kreditprüfung im Unternehmen](images/pruefungsablauf.png)

---

## 🔍 Auffällige Muster in den Daten

**Hauptbefund:**  
Auffällige Markierungsmuster in Einkommens- & Kreditbeträgen.

**Hypothese:**  
Umgehung interner Richtlinien durch kosmetische Anpassungen der Bonität.

**Beispiele verdächtiger Muster:**

- Einkommen endet auf: 50, 25, 16, 64, 75, 83, 97
- Kreditbetrag endet auf: 50, 75, 25, 00

---

## 🧾 Datenquellen

- [📁 Auffällige Endziffern – CSV](data/auffaellige_endziffern.csv)
- [📁 Endziffer & Ausfallrate – CSV](data/endziffer_ausfallrate.csv)
- [📁 2-Ziffern-Auswertung – CSV](data/2_ziffern_zu_anzahl_zuausfallrate.csv)

---

## 🧮 Fazit & Empfehlung für den Vorstand

Selbst innerhalb der Kreditklassen A–C – traditionell als „sicher“ eingestuft –  
zeigen sich systematische Risikomuster bei bestimmten Endziffern (z. B. 76, 50, 25, 86, 90, 64).

**Empfehlung:**

- Einführung einer **Mikrosegmentierung** auf Basis von Ziffern-Endungen
- Frühzeitige Identifikation von Risikoindikatoren
- Anpassung der Preisstrategie und Risikomodelle

Ziel:

- Risiken früh erkennen
- Portfolio-Stabilität erhöhen
- Rückstellungen zielgerichtet steuern

---

## 📊 Beispielhafte Risiko-Visualisierung

**Verfeinerte Liste „Hochverdächtiger Markierungsmuster“ (D, E, F):**

| Endziffer | Klasse  | Beobachtung         | Ausfallrate |
| --------- | ------- | ------------------- | ----------- |
| 50        | D, E, F | Hochrisikoindikator | Hoch        |
| 25        | D       | Auffällig bei D     | Hoch        |
| 76        | A, C    | Klassenübergreifend | Kritisch    |
| 00        | alle    | Referenzwert        | Normal      |

---

## 🧩 Eingesetzte Data-Analytics-Techniken

- **Datenbereinigung & Validierung** (Python, Pandas)
- **Deskriptive Statistik & Korrelationen** (NumPy, Matplotlib, Seaborn)
- **Feature Engineering** für Risikoerkennung
- **Clusterbildung & Segmentierung**
- **Hypothesenprüfung & Business Validation**

---

## 💼 Übertragbare Fähigkeiten für Arbeitgeber

| Kompetenzbereich                | Beschreibung                                                |
| ------------------------------- | ----------------------------------------------------------- |
| 📊 **Datenanalyse & Statistik** | Identifikation von Risikomustern & Korrelationen            |
| 🧠 **Feature Engineering**      | Entwicklung neuer Risikostufen & mikrosegmentierter Modelle |
| ⚙️ **ETL & Datenqualität**      | Datenbereinigung, Validierung, Normalisierung               |
| 🧾 **Business Intelligence**    | Ableitung umsetzbarer Handlungsempfehlungen                 |
| 💬 **Kommunikation**            | Übersetzung technischer Ergebnisse in Managementsprache     |

---

## 🚀 Fazit

Dieses Projekt demonstriert, wie **datengetriebene Analysen** die Kreditüberwachung, Preisgestaltung  
und Risikotransparenz in einer Bank substanziell verbessern können.  
Die identifizierten Muster liefern konkrete Ansätze für eine präzisere Steuerung des Kreditportfolios.

---

## 📞 Kontakt

👋 **Data Analyst:** Frank Albrecht  
📧 E-Mail: _frank.albrecht@watchkido.de_  
💼 GitHub: [github.com/watchkido](https://github.com/watchkido)

---

© 2025 – Data Analytics Projekt: Kreditrisikotransparenz & Pricing-Optimierung
