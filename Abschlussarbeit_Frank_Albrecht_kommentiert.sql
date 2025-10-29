-- Tabellen mit denen ich gearbeitet habe: 

Table: kreditdaten
Columns:
ID_Nr int PK 
person_alter int 
person_einkommen int 
person_wohneigentum varchar(20) 
person_berufserfahrung decimal(10,2) 
kredit_zweck varchar(30) 
kredit_bewertung char(1) 
kredit_betrag int 
kredit_zinssatz decimal(10,2) 
kredit_status tinyint 
kredit_einkommensanteil float 
vergangene_ausfaelle char(1) 
kredit_historie_laenge int

Table: loan_data
Columns:
person_age int 
person_income int 
person_home_ownership varchar(20) 
person_emp_length int 
loan_intent varchar(30) 
loan_grade char(1) 
loan_amnt int 
loan_int_rate float 
loan_status tinyint 
loan_percent_income float 
cb_person_default_on_file char(1) 
cb_person_cred_hist_length int 
ID int AI PK


-- ---------------------------------------Anfang----------------------------------------------------------------


-- Diese Anweisung erstellt eine neue Datenbank, falls sie noch nicht existiert.
-- Sie dient als Container für die darin enthaltenen Tabellen.
-- Das ist der erste Schritt zur Organisation der Datenanalyse.
CREATE DATABASE IF NOT EXISTS finanzprojektext;
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    USE finanzprojektext;

-- Diese Anweisung erstellt eine neue Tabelle in der Datenbank.
-- Sie definiert die Struktur der Daten, die gespeichert werden sollen.
-- Dies ist eine essentielle Grundlage für jede Datenanalyse oder Datenverarbeitung.
    CREATE TABLE IF NOT EXISTS kreditdaten (
    person_age text,
    person_income text,
    person_home_ownership text,
    person_emp_length text,
    loan_intent text,
    loan_grade text,
    loan_amnt text,
    loan_int_rate text,
    loan_status text,
    loan_percent_income text,
    cb_person_default_on_file text,
    cb_person_cred_hist_length text
);
    
-- Diese Anweisung erstellt eine neue Tabelle in der Datenbank.
-- Sie definiert die Struktur der Daten, die gespeichert werden sollen.
-- Dies ist eine essentielle Grundlage für jede Datenanalyse oder Datenverarbeitung.
 CREATE TABLE loan_data (
    person_age INT,
    person_income INT,
    person_home_ownership VARCHAR(20),
    person_emp_length INT,
    loan_intent VARCHAR(30),
    loan_grade CHAR(1),
    loan_amnt INT,
    loan_int_rate FLOAT,
    loan_status TINYINT,
    loan_percent_income FLOAT,
    cb_person_default_on_file CHAR(1),
    cb_person_cred_hist_length INT
);
 
 
 
 
 
-- Alle daten Da?
    SELECT COUNT(*) FROM kreditdaten; -- Sollte 32581 sein
    -- alles vollständig?
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT * FROM kreditdaten LIMIT 10;
    
    -- richtige typen?
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    DESCRIBE kreditdaten;
    
    
   -- typumwandlung vorbereiten 
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT DISTINCT loan_int_rate AS "kreditdaten.loan_int_rate" FROM kreditdaten;
    -- NULL- werte füllen

-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
SET SQL_SAFE_UPDATES = 1; -- Manipulation verbieten
UPDATE kreditdaten 
SET loan_int_rate = '11.01' 
WHERE loan_int_rate IS NULL;

-- wandle die spalte loan int in Decimal um
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN loan_int_rate DECIMAL(10,2);
    
-- die hunderterwerte aus dem alter entfernen:

-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
SET SQL_SAFE_UPDATES = 1;
-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
UPDATE kreditdaten
SET person_age = SUBSTRING(person_age, 2)
WHERE person_age LIKE '1%';    

-- NULL werte ersetzen in person empt lengt
-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
   SET SQL_SAFE_UPDATES = 1;
-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
UPDATE kreditdaten
SET person_emp_length = '0'
WHERE person_emp_length IS NULL; 
   
-- alle spalten nach NULL werten durchsuchen

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT *
FROM loan_data
WHERE person_age IS NULL OR
person_income IS NULL OR
person_home_ownership IS NULL OR
person_emp_length IS NULL OR
loan_intent IS NULL OR
loan_grade IS NULL OR
loan_amnt IS NULL OR
loan_int_rate IS NULL OR
loan_status IS NULL OR
loan_percent_income IS NULL OR
cb_person_default_on_file IS NULL OR
cb_person_cred_hist_length IS NULL;
   
    
    -- Datenstimmigkeit überprüfen
    
    SELECT 
    -- Prüft, ob Altersangaben realistisch sind (z. B. zwischen 18 und 100 Jahren)
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_alter 
FROM kreditdaten_deutsch 
WHERE person_alter < 18 OR person_alter > 100;


-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
UPDATE kreditdaten_deutsch
SET person_alter = 20
WHERE person_alter = 0;

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
select person_alter from kreditdaten;

SELECT 
    -- Prüft, ob Einkommen negativ oder unrealistisch hoch ist
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_einkommen 
FROM kreditdaten 
WHERE person_income <= 0;

SELECT 
    -- Prüft, ob Kreditbeträge negativ oder null sind
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_kreditbeträge 
FROM kreditdaten 
WHERE loan_amnt <= 0;

SELECT 
    -- Prüft, ob Kreditstatus nur 0 oder 1 enthält
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_kreditstatus 
FROM kreditdaten 
WHERE loan_status NOT IN (0, 1);

SELECT 
    -- Prüft, ob Zinssätze in einem realistischen Bereich liegen (z. B. 0 % bis 30 %)
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_zinssätze 
FROM kreditdaten 
WHERE loan_int_rate < 0 OR loan_int_rate > 30;

SELECT 
    -- Prüft, ob Einkommensanteil für Kredit nicht über 100 % liegt
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_einkommensanteile 
FROM kreditdaten 
WHERE loan_percent_income < 0 OR loan_percent_income > 1;

SELECT 
    -- Prüft, ob vergangene Zahlungsausfälle nur 'Y' oder 'N' enthalten
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_ausfälle 
FROM loan_data
WHERE cb_person_default_on_file NOT IN ('Y', 'N');

SELECT 
    -- Prüft, ob Kreditbewertung nur erwartete Werte enthält (A bis F)
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS kreditbewertungenG 
FROM  loan_data
WHERE loan_grade NOT IN ('A', 'B', 'C', 'D', 'E', 'F');

SELECT 
    -- Prüft, ob Beschäftigungsdauer und Kreditgeschichte mit dem Alter übereinstimmen
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    COUNT(*) AS ungültige_berufserfahrung 
FROM loan_data
WHERE person_emp_length > person_age OR cb_person_cred_hist_length > person_age;

    
    
    
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  select * from   kreditdaten;
    
  
-- 1. Erstelle eine temporäre Tabelle mit einer fortlaufenden ID
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
CREATE TEMPORARY TABLE temp_kreditdaten AS
SELECT 
    @rownum:=@rownum + 1 AS "ID_Nr",
    person_alter,
    person_einkommen,
    person_wohneigentum,
    person_berufserfahrung,
    kredit_zweck,
    kredit_bewertung,
    kredit_betrag,
    kredit_zinssatz,
    kredit_status,
    kredit_einkommensanteil,
    vergangene_ausfaelle,
    kredit_historie_laenge
FROM 
    finanzprojektext.kreditdaten_deutsch, (SELECT @rownum := 0) r;

-- 2. Lösche die Originaltabelle oder erstelle eine neue Tabelle ohne ID_Nr
-- Diese Anweisung löscht eine bestehende Tabelle aus der Datenbank.
-- Dabei gehen alle darin enthaltenen Daten unwiderruflich verloren.
-- Sie wird typischerweise in der Entwicklungs- oder Testphase verwendet.
DROP TABLE IF EXISTS finanzprojektext.kreditdaten;

-- Diese Anweisung erstellt eine neue Tabelle in der Datenbank.
-- Sie definiert die Struktur der Daten, die gespeichert werden sollen.
-- Dies ist eine essentielle Grundlage für jede Datenanalyse oder Datenverarbeitung.
CREATE TABLE finanzprojektext.kreditdaten (
    ID_Nr INT NOT NULL,
    person_alter INT,
    person_einkommen INT,
    person_wohneigentum VARCHAR(20),
    person_berufserfahrung DECIMAL(10,2),
    kredit_zweck VARCHAR(30),
    kredit_bewertung CHAR(1),
    kredit_betrag INT,
    kredit_zinssatz DECIMAL(10,2),
    kredit_status TINYINT,
    kredit_einkommensanteil FLOAT,
    vergangene_ausfaelle CHAR(1),
    kredit_historie_laenge INT,
    PRIMARY KEY (ID_Nr)
);

-- 3. Importiere Daten zurück in die neue/aktualisierte Tabelle
-- Diese Abfrage fügt neue Datensätze in die angegebene Tabelle ein.
-- Damit wird die Datenbasis für spätere Auswertungen vorbereitet.
-- Die Qualität der Analyse hängt direkt von diesen Eingabedaten ab.
INSERT INTO finanzprojektext.kreditdaten (
    ID_Nr, 
    person_alter, 
    person_einkommen, 
    person_wohneigentum,
    person_berufserfahrung,
    kredit_zweck,
    kredit_bewertung,
    kredit_betrag,
    kredit_zinssatz,
    kredit_status,
    kredit_einkommensanteil,
    vergangene_ausfaelle,
    kredit_historie_laenge
)
SELECT 
    ID_Nr, 
    person_alter, 
    person_einkommen, 
    person_wohneigentum,
    person_berufserfahrung,
    kredit_zweck,
    kredit_bewertung,
    kredit_betrag,
    kredit_zinssatz,
    kredit_status,
    kredit_einkommensanteil,
    vergangene_ausfaelle,
    kredit_historie_laenge
FROM 
    temp_kreditdaten;

-- Optional: Temporäre Tabelle löschen, wenn nicht mehr benötigt
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
DROP TEMPORARY TABLE IF EXISTS temp_kreditdaten;  
    
    
    
    
    
    
    
    
-- Für person_age
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_age AS kreditdaten_person_age
FROM 
    loan_data
GROUP BY 
    person_age;


-- Spalteninhalt ermitteln
-- Für person_income
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_income AS kreditdaten_person_income
FROM 
    loan_data
GROUP BY 
    person_income;



-- Für person_home_ownership
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_home_ownership AS kreditdaten_person_home_ownership
FROM 
    loan_data
GROUP BY 
    person_home_ownership;



-- Für person_emp_length
SELECT 
    person_emp_length AS kreditdaten_person_emp_length
FROM 
    
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    loan_data
GROUP BY 
    person_emp_length;

-- werte höher 123 ersetzen durch 13
-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
SET SQL_SAFE_UPDATES = 0;
-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
UPDATE kreditdaten
SET person_emp_length = '13'
WHERE person_emp_length REGEXP '^-?[0-9]+(\.[0-9]+)?$' AND CAST(person_emp_length AS DECIMAL(10,1)) > 120;

-- spalte von text in ifloat umwandeln
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten
MODIFY COLUMN person_emp_length DECIMAL(10,2);





-- Für loan_intent
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    loan_intent AS kreditdaten_loan_intent
FROM 
    loan_data
GROUP BY 
    loan_intent;



-- Für loan_grade
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    loan_grade AS kreditdaten_loan_grade
FROM 
    loan_data
GROUP BY 
    loan_grade;



-- Für loan_amnt
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    loan_amnt AS kreditdaten_loan_amnt
FROM 
    loan_data
GROUP BY 
    loan_amnt;



-- Für loan_int_rate
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    loan_int_rate AS kreditdaten_loan_int_rate
FROM 
    loan_data
GROUP BY 
    loan_int_rate;



-- Für loan_status
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    loan_status AS kreditdaten_loan_status
FROM 
    loan_data
GROUP BY 
    loan_status;



-- Für loan_percent_income
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    loan_percent_income AS kreditdaten_loan_percent_income
FROM 
    loan_data
GROUP BY 
    loan_percent_income;



-- Für cb_person_default_on_file
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    cb_person_default_on_file AS kreditdaten_cb_person_default_on_file
FROM 
    loan_data
GROUP BY 
    cb_person_default_on_file;



-- Für cb_person_cred_hist_length
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    cb_person_cred_hist_length AS kreditdaten_cb_person_cred_hist_length
FROM 
    loan_data
GROUP BY 
    cb_person_cred_hist_length;

    
  -- Umwandlung von person_age in INT
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN person_age INT;

-- Umwandlung von person_income in INT
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN person_income INT;

-- Umwandlung von person_emp_length in INT
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN person_emp_length INT;

-- Umwandlung von loan_intent in VARCHAR(30)
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN loan_intent VARCHAR(30);

-- Umwandlung von loan_grade in CHAR(1)
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN loan_grade CHAR(1);

-- Umwandlung von loan_amnt in INT
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN loan_amnt INT;

-- Umwandlung von loan_int_rate in FLOAT
ALTER TABLE kreditdaten MODIFY COLUMN loan_int_rate FLOAT; --

-- Umwandlung von loan_status in TINYINT
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN loan_status TINYINT;

-- Umwandlung von loan_percent_income in FLOAT
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN loan_percent_income FLOAT;

-- Umwandlung von cb_person_default_on_file in CHAR(1)
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN cb_person_default_on_file CHAR(1);

-- Umwandlung von cb_person_cred_hist_length in INT
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE kreditdaten MODIFY COLUMN cb_person_cred_hist_length INT;
-- Diese Anweisung aktualisiert bestehende Datensätze in einer Tabelle.
-- Sie wird oft genutzt, um Korrekturen oder berechnete Werte nachzutragen.
-- Damit lassen sich bestehende Daten harmonisieren oder verfeinern.
SET SQL_SAFE_UPDATES = 0;
  
  -- TRUNCATE TABLE finanzprojektext.kreditdaten;

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT DISTINCT loan_int_rate AS "kreditdaten.loan_int_rate" FROM loan_data;



-- Mustersuche

-- Durchschnittsalter
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT AVG(CAST(person_age AS DECIMAL(10))) AS durchschnittsalter_der_personen
FROM loan_data;



-- Deskriptive Statistik für cb_person_cred_hist_length und loan_percent_income
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    AVG(cb_person_cred_hist_length) AS durchschnittliche_kredithistorie,
    STD(cb_person_cred_hist_length) AS std_abw_kredithistorie,
    AVG(loan_percent_income) AS durchschnittlicher_einkommensanteil,
    STD(loan_percent_income) AS std_abw_einkommensanteil
FROM kreditdaten;

-- Anzahl der Fälle für jede Kategorie von person_home_ownership
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_home_ownership, 
    COUNT(*) AS anzahl_der_faelle
FROM loan_data
GROUP BY person_home_ownership;


-- kreditnehmer mit  höherem risiko identifizieren

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT *
FROM loan_data
WHERE 
    loan_grade IN ('D', 'E', 'F', 'G') OR
    loan_int_rate > 15 OR
    loan_percent_income > 0.5 OR
    cb_person_default_on_file = 'Y' OR
    cb_person_cred_hist_length < 3;

-- eindeutschen
-- Diese Anweisung erstellt eine neue Tabelle in der Datenbank.
-- Sie definiert die Struktur der Daten, die gespeichert werden sollen.
-- Dies ist eine essentielle Grundlage für jede Datenanalyse oder Datenverarbeitung.
CREATE TABLE kreditdaten (
    person_alter INT,
    person_einkommen INT,
    person_wohneigentum VARCHAR(20),
    person_berufserfahrung DECIMAL(10,2),
    kredit_zweck VARCHAR(30),
    kredit_bewertung CHAR(1),
    kredit_betrag INT,
    kredit_zinssatz DECIMAL(10,2),
    kredit_status TINYINT,
    kredit_einkommensanteil FLOAT,
    vergangene_ausfaelle CHAR(1),
    kredit_historie_laenge INT
);

-- Diese Abfrage fügt neue Datensätze in die angegebene Tabelle ein.
-- Damit wird die Datenbasis für spätere Auswertungen vorbereitet.
-- Die Qualität der Analyse hängt direkt von diesen Eingabedaten ab.
INSERT INTO kreditdaten
SELECT 
    person_age AS person_alter,
    person_income AS person_einkommen,
    person_home_ownership AS person_wohneigentum,
    person_emp_length AS person_berufserfahrung,
    loan_intent AS kredit_zweck,
    loan_grade AS kredit_bewertung,
    loan_amnt AS kredit_betrag,
    loan_int_rate AS kredit_zinssatz,
    loan_status AS kredit_status,
    loan_percent_income AS kredit_einkommensanteil,
    cb_person_default_on_file AS vergangene_ausfaelle,
    cb_person_cred_hist_length AS kredit_historie_laenge
FROM kreditdaten;


-- perwsonen nach alter zählen

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_alter AS "Alter der Person", 
    COUNT(*) AS "Anzahl der Personen"
FROM 
    kreditdaten_deutsch
GROUP BY 
    person_alter;

-- Kunden Clustern

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    CASE
        WHEN person_alter BETWEEN 18 AND 25 THEN 'Jugendliche (18-25)'
        WHEN person_alter BETWEEN 26 AND 35 THEN 'junge Erwachsene (26-35)'
        WHEN person_alter BETWEEN 36 AND 45 THEN 'mittlere Erwachsene (36-45)'
        WHEN person_alter BETWEEN 46 AND 55 THEN 'späte mittleren Erwachsene (46-55)'
        ELSE 'ältere Erwachsene (56+)'
    END AS "Alter_Kategorie",
    COUNT(*) AS "Anzahl_der_Personen"
FROM 
    kreditdaten_deutsch
GROUP BY 
    Alter_Kategorie;

-- kredithöhe nach kreditzweck
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    kredit_zweck AS "Verwendungszweck des Kredits",
    AVG(kredit_betrag) AS "Durchschnittlicher_Kreditbetrag",
    COUNT(*) AS "Anzahl_der_vergebenen_Kredite",
    AVG(kredit_zinssatz) AS "Durchschnittlicher_Zins",
    MIN(kredit_betrag) AS "Niedrigster_Kreditbetrag",
    MAX(kredit_betrag) AS "Höchster_Kreditbetrag",
    MIN(kredit_zinssatz) AS "Niedrigster_Zinssatz",
    MAX(kredit_zinssatz) AS "Höchster_Zinssatz"
FROM 
    kreditdaten_deutsch
GROUP BY 
    kredit_zweck
ORDER BY 
    Durchschnittlicher_Kreditbetrag DESC;


-- personen mir krummen einkommen
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_alter AS "Alter der Person",
    person_einkommen AS "Einkommen"
FROM 
    kreditdaten_deutsch
WHERE 
    person_einkommen not LIKE "%00%" ;

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_einkommen AS "Einkommen",
    COUNT(*) AS "Anzahl_der_Personen"
FROM 
    kreditdaten_deutsch
GROUP BY 
    person_einkommen
HAVING 
    COUNT(*) > 0
ORDER BY 
    Anzahl_der_Personen DESC, 
    Einkommen ASC;


-- Identifiziere Kunden, deren Kreditbetrag mehr als 10 % des Jahreseinkommens beträgt,
-- die kein Wohneigentum haben, eine Kreditbewertung unter C haben und Ausfälle beim Kredit hatten.

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    kreditdaten.ID_Nr AS "Kunden-ID",
    kreditdaten.person_einkommen AS "Jahres-Einkommen",
    kreditdaten.kredit_betrag AS "Kredit-Betrag",
    kreditdaten.person_wohneigentum AS "Wohn-Eigentum",
    kreditdaten.kredit_bewertung AS "Kredit-Bewertung",
    kreditdaten.vergangene_ausfaelle AS "Vergangene-Ausfälle"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    (kreditdaten.kredit_betrag > 0.10 * kreditdaten.person_einkommen)
    AND kreditdaten.person_wohneigentum NOT IN ("OWN")
    AND kreditdaten.kredit_bewertung IN ('D', 'E', 'F', 'G')
    AND kreditdaten.vergangene_ausfaelle = 'Y';



-- Zähle die Kunden, deren Kreditbetrag mehr als 10 % des Jahreseinkommens beträgt,
-- die kein Wohneigentum haben, eine Kreditbewertung unter C haben und Ausfälle beim Kredit hatten.

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    COUNT(kreditdaten.ID_Nr) AS "Anzahl-Kunden"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    (kreditdaten.kredit_betrag > 0.80 * kreditdaten.person_einkommen)
    AND kreditdaten.person_wohneigentum NOT IN ("OWN")
    AND kreditdaten.kredit_bewertung NOT IN ('A', 'B')
    AND kreditdaten.vergangene_ausfaelle = 'Y';


-- Erstelle eine temporäre Tabelle mit den geforderten Daten und berechne das Verhältnis von Personeneinkommen zu Kreditbetrag.

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
CREATE TEMPORARY TABLE temp_kunden AS
SELECT 
    kreditdaten.ID_Nr AS "Kunden-ID",
    kreditdaten.person_einkommen AS "Person-Einkommen",
    kreditdaten.kredit_betrag AS "Kredit-Betrag",
    kreditdaten.kredit_einkommensanteil AS "Kredit-Einkommens-Anteil",
    kreditdaten.kredit_zinssatz AS "Kredit-Zins-Satz",
    (kreditdaten.person_einkommen / NULLIF(kreditdaten.kredit_betrag, 0)) AS "Einkommen-zu-Kredit-Verhältnis"
FROM 
    finanzprojektext.kreditdaten;

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
select * from temp_kreditdaten_deutschkunden;

-- Durchschnittlicher Kreditbetrag und -zinssatz für Eigentümer vs. Nicht-Eigentümer
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_wohneigentum AS "Wohn-Eigentum",
    AVG(kredit_betrag) AS "Durchschnitt-Kredit-Betrag",
    AVG(kredit_zinssatz) AS "Durchschnitt-Kredit-Zinssatz"
FROM 
    finanzprojektext.kreditdaten
GROUP BY 
    person_wohneigentum;


-- Durchschnittlicher Kreditbetrag und -zinssatz basierend auf Berufserfahrung in Jahren
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    FLOOR(person_berufserfahrung) AS "Berufserfahrung-Jahre",
    AVG(kredit_betrag) AS "Durchschnitt-Kredit-Betrag",
    AVG(kredit_zinssatz) AS "Durchschnitt-Kredit-Zinssatz"
FROM 
    finanzprojektext.kreditdaten
GROUP BY 
    FLOOR(person_berufserfahrung);


-- Manuelle Berechnung der Korrelation zwischen Alter und Kreditbetrag

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    (
        COUNT(*) * SUM(person_alter * kredit_betrag) - 
        SUM(person_alter) * SUM(kredit_betrag)
    ) / SQRT(
        (COUNT(*) * SUM(POW(person_alter, 2)) - POW(SUM(person_alter), 2)) *
        (COUNT(*) * SUM(POW(kredit_betrag, 2)) - POW(SUM(kredit_betrag), 2))
    ) AS "Korrelation-Alter-KreditBetrag"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_alter IS NOT NULL AND kredit_betrag IS NOT NULL;


-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    (
        COUNT(*) * SUM(person_einkommen * kredit_zinssatz) - 
        SUM(person_einkommen) * SUM(kredit_zinssatz)
    ) / SQRT(
        (COUNT(*) * SUM(POW(person_einkommen, 2)) - POW(SUM(person_einkommen), 2)) *
        (COUNT(*) * SUM(POW(kredit_zinssatz, 2)) - POW(SUM(kredit_zinssatz), 2))
    ) AS "Korrelation-Einkommen-Zinssatz"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_einkommen IS NOT NULL AND kredit_zinssatz IS NOT NULL;


-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    (
        COUNT(*) * SUM(person_berufserfahrung * kredit_betrag) - 
        SUM(person_berufserfahrung) * SUM(kredit_betrag)
    ) / SQRT(
        (COUNT(*) * SUM(POW(person_berufserfahrung, 2)) - POW(SUM(person_berufserfahrung), 2)) *
        (COUNT(*) * SUM(POW(kredit_betrag, 2)) - POW(SUM(kredit_betrag), 2))
    ) AS "Korrelation-Berufserfahrung-KreditBetrag"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_berufserfahrung IS NOT NULL AND kredit_betrag IS NOT NULL;


-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    (
        COUNT(*) * SUM(person_berufserfahrung * kredit_zinssatz) - 
        SUM(person_berufserfahrung) * SUM(kredit_zinssatz)
    ) / SQRT(
        (COUNT(*) * SUM(POW(person_berufserfahrung, 2)) - POW(SUM(person_berufserfahrung), 2)) *
        (COUNT(*) * SUM(POW(kredit_zinssatz, 2)) - POW(SUM(kredit_zinssatz), 2))
    ) AS "Korrelation-Berufserfahrung-Zinssatz"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_berufserfahrung IS NOT NULL AND kredit_zinssatz IS NOT NULL;


-- Kreditsatz nacvh berufserfahrung
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT person_berufserfahrung AS "Berufserfahrung", kredit_zinssatz AS "Kreditsatz"
FROM finanzprojektext.kreditdaten;


-- Deskriptive Statistik für Berufserfahrung
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    AVG(person_berufserfahrung) AS "Durchschnittliche Berufserfahrung",
    STDDEV_POP(person_berufserfahrung) AS "Standardabweichung Berufserfahrung",
    MIN(person_berufserfahrung) AS "Minimale Berufserfahrung",
    MAX(person_berufserfahrung) AS "Maximale Berufserfahrung"
FROM 
    finanzprojektext.kreditdaten
WHERE
    person_berufserfahrung IS NOT NULL;

-- Deskriptive Statistik für Kreditsatz
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    AVG(kredit_zinssatz) AS "Durchschnittlicher Zinssatz",
    STDDEV_POP(kredit_zinssatz) AS "Standardabweichung Zinssatz",
    MIN(kredit_zinssatz) AS "Minimaler Zinssatz",
    MAX(kredit_zinssatz) AS "Maximaler Zinssatz"
FROM 
    finanzprojektext.kreditdaten
WHERE
    kredit_zinssatz IS NOT NULL;




-- Potenzielle Ausreißer für Berufserfahrung
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT *
FROM finanzprojektext.kreditdaten
WHERE person_berufserfahrung > (SELECT AVG(person_berufserfahrung) + 2 * STDDEV_POP(person_berufserfahrung)
                               FROM finanzprojektext.kreditdaten
                               WHERE person_berufserfahrung IS NOT NULL)
   OR person_berufserfahrung < (SELECT AVG(person_berufserfahrung) - 2 * STDDEV_POP(person_berufserfahrung)
                                FROM finanzprojektext.kreditdaten
                                WHERE person_berufserfahrung IS NOT NULL);

-- Potenzielle Ausreißer für Kreditsatz
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT *
FROM finanzprojektext.kreditdaten
WHERE kredit_zinssatz > (SELECT AVG(kredit_zinssatz) + 2 * STDDEV_POP(kredit_zinssatz)
                        FROM finanzprojektext.kreditdaten
                        WHERE kredit_zinssatz IS NOT NULL)
   OR kredit_zinssatz < (SELECT AVG(kredit_zinssatz) - 2 * STDDEV_POP(kredit_zinssatz)
                         FROM finanzprojektext.kreditdaten
                         WHERE kredit_zinssatz IS NOT NULL);




-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    person_wohneigentum AS "Wohneigentum",
    AVG(kredit_betrag) AS "Durchschnittlicher_Kreditbetrag",
    AVG(kredit_zinssatz) AS "Durchschnittlicher_Zinssatz"
FROM 
    finanzprojektext.kreditdaten
GROUP BY 
    person_wohneigentum;



-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    CASE
        WHEN person_alter < 30 THEN 'Unter 30'
        WHEN person_alter BETWEEN 30 AND 50 THEN '30-50'
        ELSE 'Über 50'
    END AS "Altersgruppe",
    AVG(kredit_betrag) AS "Durchschnittlicher_Kreditbetrag",
    AVG(kredit_zinssatz) AS "Durchschnittlicher_Zinssatz"
FROM 
    finanzprojektext.kreditdaten
GROUP BY 
    Altersgruppe;


-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    CASE
        WHEN person_berufserfahrung < 5 THEN 'Niedrig (unter 5 Jahre)'
        WHEN person_berufserfahrung BETWEEN 5 AND 15 THEN 'Mittel (5-15 Jahre)'
        ELSE 'Hoch (über 15 Jahre)'
    END AS "Berufserfahrung_Ebene",
    AVG(kredit_betrag) AS "Durchschnittlicher_Kreditbetrag",
    AVG(kredit_zinssatz) AS "Durchschnittlicher_Zinssatz"
FROM 
    finanzprojektext.kreditdaten
GROUP BY 
    Berufserfahrung_Ebene;



-- Formel für Korrelation zwischen Alter der Person und Einkommen
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(person_alter * person_einkommen) - 
    SUM(person_alter) * SUM(person_einkommen)
) / SQRT(
    (COUNT(*) * SUM(POW(person_alter, 2)) - POW(SUM(person_alter), 2)) *
    (COUNT(*) * SUM(POW(person_einkommen, 2)) - POW(SUM(person_einkommen), 2))
) AS "Korrelation-Alter-Einkommen"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_alter IS NOT NULL AND person_einkommen IS NOT NULL;

-- Formel für Korrelation zwischen Alter der Person und Höhe des Kredits
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(person_alter * kredit_betrag) - 
    SUM(person_alter) * SUM(kredit_betrag)
) / SQRT(
    (COUNT(*) * SUM(POW(person_alter, 2)) - POW(SUM(person_alter), 2)) *
    (COUNT(*) * SUM(POW(kredit_betrag, 2)) - POW(SUM(kredit_betrag), 2))
) AS "Korrelation-Alter-KreditBetrag"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_alter IS NOT NULL AND kredit_betrag IS NOT NULL;

-- Formel für Korrelation zwischen Einkommen der Person und Höhe des Kredits
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(person_einkommen * kredit_betrag) - 
    SUM(person_einkommen) * SUM(kredit_betrag)
) / SQRT(
    (COUNT(*) * SUM(POW(person_einkommen, 2)) - POW(SUM(person_einkommen), 2)) *
    (COUNT(*) * SUM(POW(kredit_betrag, 2)) - POW(SUM(kredit_betrag), 2))
) AS "Korrelation-Einkommen-KreditBetrag"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_einkommen IS NOT NULL AND kredit_betrag IS NOT NULL;

-- Formel für Korrelation zwischen Berufserfahrung und Einkommen
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(person_berufserfahrung * person_einkommen) - 
    SUM(person_berufserfahrung) * SUM(person_einkommen)
) / SQRT(
    (COUNT(*) * SUM(POW(person_berufserfahrung, 2)) - POW(SUM(person_berufserfahrung), 2)) *
    (COUNT(*) * SUM(POW(person_einkommen, 2)) - POW(SUM(person_einkommen), 2))
) AS "Korrelation-Berufserfahrung-Einkommen"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_berufserfahrung IS NOT NULL AND person_einkommen IS NOT NULL;

-- Formel für Korrelation zwischen Berufserfahrung und Höhe des Kredits
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(person_berufserfahrung * kredit_betrag) - 
    SUM(person_berufserfahrung) * SUM(kredit_betrag)
) / SQRT(
    (COUNT(*) * SUM(POW(person_berufserfahrung, 2)) - POW(SUM(person_berufserfahrung), 2)) *
    (COUNT(*) * SUM(POW(kredit_betrag, 2)) - POW(SUM(kredit_betrag), 2))
) AS "Korrelation-Berufserfahrung-KreditBetrag"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    person_berufserfahrung IS NOT NULL AND kredit_betrag IS NOT NULL;

-- Formel für Korrelation zwischen Einkommensanteil für den Kredit und Zinssatz
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(kredit_einkommensanteil * kredit_zinssatz) - 
    SUM(kredit_einkommensanteil) * SUM(kredit_zinssatz)
) / SQRT(
    (COUNT(*) * SUM(POW(kredit_einkommensanteil, 2)) - POW(SUM(kredit_einkommensanteil), 2)) *
    (COUNT(*) * SUM(POW(kredit_zinssatz, 2)) - POW(SUM(kredit_zinssatz), 2))
) AS "Korrelation-Einkommensanteil-Zins"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    kredit_einkommensanteil IS NOT NULL AND kredit_zinssatz IS NOT NULL;


-- Formel für Korrelation zwischen Kredit-Einkommensanteil und Kredithöhe
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(kredit_einkommensanteil * kredit_betrag) - 
    SUM(kredit_einkommensanteil) * SUM(kredit_betrag)
) / SQRT(
    (COUNT(*) * SUM(POW(kredit_einkommensanteil, 2)) - POW(SUM(kredit_einkommensanteil), 2)) *
    (COUNT(*) * SUM(POW(kredit_betrag, 2)) - POW(SUM(kredit_betrag), 2))
) AS "Korrelation-Einkommensanteil-KreditBetrag"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    kredit_einkommensanteil IS NOT NULL AND kredit_betrag IS NOT NULL;

-- Formel für Korrelation zwischen Kredit-Einkommensanteil und Einkommen der Person
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
(
    COUNT(*) * SUM(kredit_einkommensanteil * person_einkommen) - 
    SUM(kredit_einkommensanteil) * SUM(person_einkommen)
) / SQRT(
    (COUNT(*) * SUM(POW(kredit_einkommensanteil, 2)) - POW(SUM(kredit_einkommensanteil), 2)) *
    (COUNT(*) * SUM(POW(person_einkommen, 2)) - POW(SUM(person_einkommen), 2))
) AS "Korrelation-Einkommensanteil-PersonEinkommen"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    kredit_einkommensanteil IS NOT NULL AND person_einkommen IS NOT NULL;



-- Formel für Korrelation zwischen Länge der Kredithistorie und Bewertung des Kredits
SELECT 
(
    COUNT(*) * SUM(kredit_historie_laenge * CAST(kredit_bewertung AS DECIMAL(10,2))) - 
    SUM(kredit_historie_laenge) * SUM(CAST(kredit_bewertung AS DECIMAL(10,2)))
) / SQRT(
    (COUNT(*) * SUM(POW(kredit_historie_laenge, 2)) - POW(SUM(kredit_historie_laenge), 2)) *
    (COUNT(*) * SUM(POW(CAST(kredit_bewertung AS DECIMAL(10,2)), 2)) - 
     POW(SUM(CAST(kredit_bewertung AS DECIMAL(10,2))), 2))
) AS "Korrelation-Kredithistorie-Bewertung"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    kredit_historie_laenge IS NOT NULL AND kredit_bewertung IS NOT NULL
HAVING COUNT(*) > 1; -- Um sicherzustellen, dass mindestens zwei Datenpunkte vorhanden sind

-- Formel für Korrelation zwischen Vorhandensein vergangener Ausfälle und Kreditbewertung
SELECT 
(
    COUNT(*) * SUM(CAST(vergangene_ausfaelle AS DECIMAL(10,2)) * CAST(kredit_bewertung AS DECIMAL(10,2))) - 
    SUM(CAST(vergangene_ausfaelle AS DECIMAL(10,2))) * SUM(CAST(kredit_bewertung AS DECIMAL(10,2)))
) / SQRT(
    (COUNT(*) * SUM(POW(CAST(vergangene_ausfaelle AS DECIMAL(10,2)), 2)) - 
     POW(SUM(CAST(vergangene_ausfaelle AS DECIMAL(10,2))), 2)) *
    (COUNT(*) * SUM(POW(CAST(kredit_bewertung AS DECIMAL(10,2)), 2)) - 
     POW(SUM(CAST(kredit_bewertung AS DECIMAL(10,2))), 2))
) AS "Korrelation-Ausfaelle-Bewertung"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    vergangene_ausfaelle IS NOT NULL AND kredit_bewertung IS NOT NULL
HAVING COUNT(*) > 1; -- Um sicherzustellen, dass mindestens zwei Datenpunkte vorhanden sind


-- Varianz prüfen-------------------------------------------------Fehler-------------------------------------------------------------






-- Prüfung der Varianz für kredit_historie_laenge
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    MIN(kredit_historie_laenge) AS min_länge,
    MAX(kredit_historie_laenge) AS max_länge
FROM 
    finanzprojektext.kreditdaten;



-- Prüfung der Varianz für vergangene_ausfaelle
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    MIN(CAST(vergangene_ausfaelle AS CHAR)) AS min_ausfälle,
    MAX(CAST(vergangene_ausfaelle AS CHAR)) AS max_ausfälle
FROM 
    finanzprojektext.kreditdaten;





-- Überprüfen der Typumwandlung für vergangene_ausfaelle in DECIMAL
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    vergangene_ausfaelle, CAST(vergangene_ausfaelle AS DECIMAL(10,2)) AS umgewandelt_ausfälle
FROM 
    finanzprojektext.kreditdaten;

-- Überprüfen der Typumwandlung für kredit_bewertung in DECIMAL
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    kredit_bewertung, CAST(kredit_bewertung AS DECIMAL(10,2)) AS umgewandelt_bewertung
FROM 
    finanzprojektext.kreditdaten;


-- Überprüfen der Typumwandlung für vergangene_ausfaelle in DECIMAL
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    vergangene_ausfaelle, CAST(vergangene_ausfaelle AS DECIMAL(10,2)) AS umgewandelt_ausfälle
FROM 
    finanzprojektext.kreditdaten;

-- Überprüfen der Typumwandlung für kredit_bewertung in DECIMAL
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    kredit_bewertung, CAST(kredit_bewertung AS DECIMAL(10,2)) AS umgewandelt_bewertung
FROM 
    finanzprojektext.kreditdaten;


CREATE TEMPORARY TABLE temp_einkommensanteile AS
SELECT 
    ID_Nr,
    kredit_einkommensanteil,
    berechnungen.monatliche_kreditrate,
    (berechnungen.monatliche_kreditrate / kredit_einkommensanteil) AS monatliches_nettoeinkommen
FROM (
    SELECT 
        ID_Nr,
        kredit_einkommensanteil,
        -- Berechnung der hypothetischen monatlichen Kreditrate unter Verwendung eines einfachen Tilgungsplans ohne Ratenanpassungen.
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
        (kredit_betrag * (kredit_zinssatz / 12) / 
         (1 - POW(1 + kredit_zinssatz / 12, -(12 * (kredit_status / 100))))) AS monatliche_kreditrate
    FROM finanzprojektext.kreditdaten
    WHERE kredit_einkommensanteil > 0 AND kredit_zinssatz IS NOT NULL
) AS berechnungen;

-- Dublikate finden
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    ID_Nr,
    person_alter,
    person_einkommen,
    person_wohneigentum,
    person_berufserfahrung,
    kredit_zweck,
    kredit_bewertung,
    kredit_betrag,
    kredit_zinssatz,
    kredit_status,
    kredit_einkommensanteil,
    vergangene_ausfaelle,
    kredit_historie_laenge,
    COUNT(*) AS Anzahl
FROM 
    finanzprojektext.kreditdaten
GROUP BY 
    ID_Nr, person_alter, person_einkommen, person_wohneigentum, person_berufserfahrung, kredit_zweck, 
    kredit_bewertung, kredit_betrag, kredit_zinssatz, kredit_status, kredit_einkommensanteil, 
    vergangene_ausfaelle, kredit_historie_laenge
HAVING 
    COUNT(*) > 1;













SELECT
    person_alter AS "Alter",
    person_einkommen AS Einkommen,
    person_wohneigentum AS Wohneigentum,
    person_berufserfahrung AS Berufserfahrung,
    kredit_zweck AS Kreditzweck,
    kredit_bewertung AS Kreditbewertung,
    kredit_betrag AS Kreditbetrag,
    kredit_zinssatz AS KreditZinssatz,
    kredit_status AS Kreditstatus,
    kredit_einkommensanteil AS ProzentvonEinkommen,
    vergangene_ausfaelle AS Ausfälle,
    kredit_historie_laenge AS kredithistorie,

    -- Normalisierung von kredit_bewertung (loan_grade)
    CASE
        WHEN kredit_bewertung = 'A' THEN 1
        WHEN kredit_bewertung = 'B' THEN 2
        WHEN kredit_bewertung = 'C' THEN 3
        WHEN kredit_bewertung = 'D' THEN 4
        WHEN kredit_bewertung = 'E' THEN 5
        WHEN kredit_bewertung = 'F' THEN 6
        WHEN kredit_bewertung = 'G' THEN 7
        ELSE 0  -- Für den Fall von Fehlern oder NULL-Werten
    END AS Kreditbewertung,

    -- Normalisierung von vergangene_ausfaelle (cb_person_default_on_file)
    CASE
        WHEN vergangene_ausfaelle = 'Y' THEN 1
        WHEN vergangene_ausfaelle = 'N' THEN 0
        ELSE 0  -- Für den Fall von Fehlern oder NULL-Werten
    END AS normalized_Ausfälle,

    -- Hier müsste person_einkommen noch normalisiert werden (Beispiel: Quartile)
    person_einkommen AS normalized_Einkommen, 

    -- Berechnung des Risikoscores
    (0.20 * CASE
        WHEN kredit_bewertung = 'A' THEN 1
        WHEN kredit_bewertung = 'B' THEN 2
        WHEN kredit_bewertung = 'C' THEN 3
        WHEN kredit_bewertung = 'D' THEN 4
        WHEN kredit_bewertung = 'E' THEN 5
        WHEN kredit_bewertung = 'F' THEN 6
        WHEN kredit_bewertung = 'G' THEN 7
        ELSE 0  -- Für den Fall von Fehlern oder NULL-Werten
    END) +
    (0.25 * kredit_status) +
    (0.15 * kredit_einkommensanteil) +
    (0.10 * person_einkommen) +  -- Hier sollte die normalisierte person_income verwendet werden
    (0.10 * person_berufserfahrung) +
    (0.10 * CASE
        WHEN vergangene_ausfaelle = 'Y' THEN 1
        WHEN vergangene_ausfaelle = 'N' THEN 0
        ELSE 0  -- Für den Fall von Fehlern oder NULL-Werten
    END) +
    (0.05 * kredit_historie_laenge) +
    (0.05 * kredit_zinssatz) AS risk_score

-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
FROM
    finanzprojektext.kreditdaten;


-- -----------------------------------------wichtig risc score-----------------------------------------------------------------------------------

-- bewertung höhr
SELECT
    k.ID_Nr AS ID,  -- Korrigiert: Einfach Unterstrich oder andere Konvention
    k.person_alter AS "Alter",
    k.person_einkommen AS Einkommen,
    k.person_wohneigentum AS Wohneignetum,
    k.person_berufserfahrung AS berufserfahrung,
    k.kredit_zweck AS kreditzweck,
    k.kredit_bewertung AS Bewertung,
    k.kredit_betrag AS Kreditbetrag,
    k.kredit_zinssatz AS Kreditzins,
    k.kredit_status AS Kreditstatus,
    k.kredit_einkommensanteil AS KreditAnteil,
    k.vergangene_ausfaelle AS Ausfall,
    k.kredit_historie_laenge AS Historie,
    
    CASE
        WHEN k.person_einkommen < sub1.Q1 THEN 0
        WHEN k.person_einkommen > sub2.Q3 THEN 2
        ELSE (k.person_einkommen - sub1.Q1) / NULLIF(sub2.Q3 - sub1.Q1, 1)
    END AS "Normalisiertes Einkommen",
    
    (
        0.20 * CASE -- sauber
            WHEN k.kredit_bewertung = 'A' THEN 7
            WHEN k.kredit_bewertung = 'B' THEN 6
            WHEN k.kredit_bewertung = 'C' THEN 5
            WHEN k.kredit_bewertung = 'D' THEN 4
            WHEN k.kredit_bewertung = 'E' THEN 3
            WHEN k.kredit_bewertung = 'F' THEN 2
            WHEN k.kredit_bewertung = 'G' THEN 1
            ELSE 0
         END
    ) +
    (0.25 * (1 - k.kredit_status))+
    (0.15 * k.kredit_einkommensanteil) +
    (
        0.10 * CASE
            WHEN k.person_einkommen < sub1.Q1 THEN 0
            WHEN k.person_einkommen > sub2.Q3 THEN 1
            ELSE (k.person_einkommen - sub1.Q1) / NULLIF(sub2.Q3 - sub1.Q1, 0)
         END
    ) +
    (0.10 * k.person_berufserfahrung) +
    (0.10 * CASE
            WHEN k.vergangene_ausfaelle = 'Y' THEN 0
            WHEN k.vergangene_ausfaelle = 'N' THEN 1
            ELSE 0
         END
    ) +
    (0.05 * k.kredit_historie_laenge) +
    (0.05 * k.kredit_zinssatz) AS risk_score
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
FROM
    finanzprojektext.kreditdaten k
JOIN
    (
        SELECT
            MIN(person_einkommen) AS Q1
        FROM
            (
                SELECT
                    person_einkommen,
                    CEIL(0.25 * COUNT(*) OVER ()) AS Q1_pos
                FROM
                    finanzprojektext.kreditdaten
            ) AS sub_query
        WHERE
            person_einkommen >= (SELECT person_einkommen FROM (
                                    SELECT person_einkommen, ROW_NUMBER() OVER (ORDER BY person_einkommen) AS rn
                                     FROM finanzprojektext.kreditdaten
                                 ) t WHERE rn = Q1_pos ORDER BY person_einkommen LIMIT 1)
    ) sub1 ON TRUE
JOIN
    (
        SELECT
            MIN(person_einkommen) AS Q3
        FROM
            (
                SELECT
                    person_einkommen,
                    CEIL(0.75 * COUNT(*) OVER ()) AS Q3_pos
                FROM
                    finanzprojektext.kreditdaten
            ) AS sub_query
        WHERE
            person_einkommen >= (SELECT person_einkommen FROM (
                                    SELECT person_einkommen, ROW_NUMBER() OVER (ORDER BY person_einkommen) AS rn
                                     FROM finanzprojektext.kreditdaten
                                 ) t WHERE rn = Q3_pos ORDER BY person_einkommen LIMIT 1)
    ) sub2 ON TRUE;


  -- ---------------------------------------------Wichtig -------------------------------------------------------------------------------------
  
  
 
  
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT
    CASE
        WHEN person_income <= 4000 THEN 'Niedrig'
        WHEN person_income <= 700000 THEN 'Mittel'
        ELSE 'Hoch'
    END AS einkommensklasse,
    AVG(loan_status) AS ausfallrate,
    COUNT(*) AS anzahl_kredite
FROM loan_data
GROUP BY einkommensklasse;
  
  -- loan_data
  
 -- Hohe Kreditsumme bei niedrigem Kreditgrad:
-- Wir suchen nach Kunden, die einen niedrigen Kreditbewertungsgrad haben (d.h. 'D', 'E' oder 'F', oder 'G') und gleichzeitig eine hohe Kreditsumme erhalten.
-- Verdächtig niedriger Zinssatz bei niedrigem Kreditgrad:
-- Wir suchen nach Kunden, die einen niedrigen Kreditbewertungsgrad haben und gleichzeitig einen verdächtig niedrigen Zinssatz genießen.
  
  
  
  
SELECT 
    kreditdaten.ID_Nr AS "kreditdaten.ID_Nr",
    kreditdaten.kredit_bewertung AS "kreditdaten.kredit_bewertung",
    kreditdaten.kredit_betrag AS "kreditdaten.kredit_betrag",
    kreditdaten.kredit_zinssatz AS "kreditdaten.kredit_zinssatz",
    kreditdaten.person_einkommen as "Einkommen"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    (kreditdaten.kredit_bewertung IN ("a","b","c",'D', 'E', 'F', 'G')
     AND kreditdaten.kredit_betrag >= 35000) -- Angenommen, hohe Kreditsumme ist >= 20.000
UNION
SELECT 
    kreditdaten.ID_Nr AS "kreditdaten.ID_Nr",
    kreditdaten.kredit_bewertung AS "kreditdaten.kredit_bewertung",
    kreditdaten.kredit_betrag AS "kreditdaten.kredit_betrag",
    kreditdaten.kredit_zinssatz AS "kreditdaten.kredit_zinssatz",
    kreditdaten.person_einkommen as "Einkommen"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    (kreditdaten.kredit_bewertung IN ("a","b","c",'D', 'E', 'F', 'G')
     AND kreditdaten.kredit_zinssatz <= 1.0); -- Angenommen, verdächtig niedriger Zinssatz ist ≤ 1%

  
  -- Risikosensitives Pricing:
-- Korreliert loan_int_rate stark mit loan_grade?
  
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT 
    loan_grade,
    AVG(loan_int_rate) AS avg_zins,
    MIN(loan_int_rate) AS min_zins,
    MAX(loan_int_rate) AS max_zins
FROM
    loan_data
GROUP BY loan_grade
ORDER BY loan_grade;
  
  
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT 
    kreditdaten.kredit_bewertung AS "Kreditbewertung",
    AVG(kreditdaten.kredit_zinssatz) AS "Durchschnittlicher Zinssatz",
    AVG(kreditdaten.kredit_betrag) AS "Durchschnittliche Kreditsumme",
    AVG(kreditdaten.kredit_einkommensanteil * 100) AS "Prozent des Einkommens für Rückzahlung"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    kreditdaten.kredit_status = 1
GROUP BY 
    kreditdaten.kredit_bewertung;

  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT 
    kreditdaten.ID_Nr AS "ID_Nr",
    kreditdaten.person_alter AS "Alter",
    kreditdaten.person_einkommen AS "Einkommen",
    kreditdaten.person_wohneigentum AS "Wohneigentum",
    kreditdaten.person_berufserfahrung AS "Berufserfahrung",
    kreditdaten.kredit_zweck AS "Kreditzweck",
    kreditdaten.kredit_bewertung AS "Kreditbewertung",
    kreditdaten.kredit_betrag AS "Kreditsumme",
    kreditdaten.kredit_zinssatz AS "Zinssatz",
    kreditdaten.kredit_status AS "Kreditstatus",
    kreditdaten.kredit_einkommensanteil AS "Einkommensanteil",
    kreditdaten.vergangene_ausfaelle AS "Vergangene Ausfälle",
    kreditdaten.kredit_historie_laenge AS "Kredithistorie Länge"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    kreditdaten.kredit_zinssatz = 6.0;

  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    kreditdaten.ID_Nr AS "ID_Nr",
    kreditdaten.person_alter AS "Alter",
    kreditdaten.person_einkommen AS "Einkommen",
    kreditdaten.person_wohneigentum AS "Wohneigentum",
    kreditdaten.person_berufserfahrung AS "Berufserfahrung",
    kreditdaten.kredit_zweck AS "Kreditzweck",
    kreditdaten.kredit_bewertung AS "Kreditbewertung",
    kreditdaten.kredit_betrag AS "Kreditsumme",
    kreditdaten.kredit_zinssatz AS "Zinssatz",
    kreditdaten.kredit_status AS "Kreditstatus",
    kreditdaten.kredit_einkommensanteil AS "Einkommensanteil",
    kreditdaten.vergangene_ausfaelle AS "Vergangene Ausfälle",
    kreditdaten.kredit_historie_laenge AS "Kredithistorie Länge"
FROM 
    finanzprojektext.kreditdaten
WHERE 
    (kreditdaten.person_einkommen % 10) = 9;

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  select * FROM 
    finanzprojektext.kreditdaten
WHERE 
    (kreditdaten.person_einkommen % 10) = 7;
  
  -- zusammenhang mit den letzten zahlen in den summen?
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT 
*
FROM 
    finanzprojektext.kreditdaten
WHERE 
    (kreditdaten.kredit_betrag % 10) = 3;

-- einteilung der kunden nacvh gehalt in 3 gruppen


  SELECT 
    SUM(CASE 
        WHEN person_einkommen BETWEEN 3000 AND 44600 THEN 1
        ELSE 0 
    END) AS "Anzahl_Kunden_3k_bis_45k",
    
    SUM(CASE 
        WHEN person_einkommen > 44600 AND person_einkommen < 70400 THEN 1
        ELSE 0 
    END) AS "Anzahl_Kunden_45k_bis_70k",
    
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    SUM(CASE 
        WHEN person_einkommen >= 70400 AND person_einkommen <= 7000000 THEN 1
        ELSE 0 
    END) AS "Anzahl_Kunden_70k_bis_6M"
FROM 
    finanzprojektext.kreditdaten;

  -- suche nach markern in einkommen und kreditbetrag
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT 
    COUNT(DISTINCT (kreditdaten.person_einkommen % 100)) AS "Anzahl_Einzigartige_Letzte_Zwei_Stellen"
FROM 
    finanzprojektext.kreditdaten;

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT 
    COUNT(DISTINCT (kreditdaten.kredit_betrag % 100)) AS "Anzahl_Einzigartige_Letzte_Zwei_Stellen"
FROM 
    finanzprojektext.kreditdaten;
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT 
    DISTINCT (kreditdaten.kredit_betrag % 100) AS "Letzte_Zwei_Stellen"
FROM 
    finanzprojektext.kreditdaten
ORDER BY "Letzte_Zwei_Stellen";
  
  -- Erstellung einer temporären Tabelle
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
CREATE TEMPORARY TABLE temp_kreditdaten AS
SELECT 
    kreditdaten.*,
    (kreditdaten.person_einkommen % 100) AS "Letzte_Zwei_Stellen"
FROM 
    finanzprojektext.kreditdaten;

-- Abfrage der temporären Tabelle, sortiert nach den letzten beiden Stellen des Einkommens
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT *
FROM temp_kreditdaten
ORDER BY Letzte_Zwei_Stellen;

  
  -- . Untersuchung der Einkommen-Endziffern (person_income)
-- Du vermutest, dass Einkommen, die auf 9, 8, 7 (oder ähnliche "ungerade" Zahlen abseits von glatten 000ern oder 500ern) enden, auffällig sind.
-- Häufigkeit der letzten Ziffern im Einkommen:
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    RIGHT(CAST(person_income AS CHAR), 1) AS letzte_ziffer_einkommen, -- Holt die letzte Ziffer
    COUNT(*) AS anzahl,
    AVG(loan_status) AS durchschnittliche_ausfallrate -- Wichtig für Betrugshypothese
FROM loan_data
GROUP BY letzte_ziffer_einkommen
ORDER BY letzte_ziffer_einkommen;

  
  -- Häufigkeit der letzten beiden Ziffern im Einkommen (um z.B. xx99, xx98 etc. zu sehen):
  SELECT
    RIGHT(CAST(person_income AS CHAR), 2) AS letzte_zwei_ziffern_einkommen,
    COUNT(*) AS anzahl,
    AVG(loan_status) AS durchschnittliche_ausfallrate
FROM loan_data
WHERE person_income >= 100 -- Nur für Einkommen, die mind. 2 Ziffern haben könnten
GROUP BY letzte_zwei_ziffern_einkommen
ORDER BY anzahl DESC, letzte_zwei_ziffern_einkommen
LIMIT 50; -- Zeigt die häufigsten 50 Endungen
  


-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    CASE
        WHEN RIGHT(CAST(person_income AS CHAR), 1) IN ("7","8","9") THEN 'Endet auf 7, 8, oder 9'
        ELSE 'Endet anders'
    END AS einkommen_endung_gruppe,
    COUNT(*) AS anzahl_kredite,
    AVG(loan_status) AS durchschnittliche_ausfallrate,
    AVG(loan_amnt) AS durchschnittliche_kreditsumme, -- Weitere interessante Metriken
    AVG(loan_int_rate) AS durchschnittlicher_zinssatz  -- Weitere interessante Metriken
FROM loan_data
GROUP BY einkommen_endung_gruppe;



-- Häufigkeit der Kreditbeträge, die auf 25, 50, 75 enden:
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    CASE
        WHEN loan_amnt % 100 = 25 THEN 'Endet auf 25'
        WHEN loan_amnt % 100 = 50 THEN 'Endet auf 50'
        WHEN loan_amnt % 100 = 75 THEN 'Endet auf 75'
        ELSE 'Andere Endung'
    END AS kreditsumme_endung_gruppe,
    COUNT(*) AS anzahl_kredite,
    AVG(loan_status) AS durchschnittliche_ausfallrate,
    AVG(person_income) AS durchschnittliches_einkommen,
    AVG(loan_int_rate) AS durchschnittlicher_zinssatz
FROM loan_data
GROUP BY kreditsumme_endung_gruppe
ORDER BY kreditsumme_endung_gruppe;


-- Erstellung einer temporären Tabelle mit zusätzlichen Spalten
-- CREATE TEMPORARY TABLE temp_kreditdaten_letzte_stellen_betrug AS
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT 
    kreditdaten.ID_Nr AS "ID_Nr",
    kreditdaten.person_alter AS "Alter",
    kreditdaten.person_einkommen AS "Einkommen",
    kreditdaten.person_wohneigentum AS "Wohneigentum",
    kreditdaten.person_berufserfahrung AS "B_erfahrung",
    kreditdaten.kredit_zweck AS "K_Zweck",
    kreditdaten.kredit_bewertung AS "Bewertung",
    kreditdaten.kredit_betrag AS "Kreditsumme",
    kreditdaten.kredit_zinssatz AS "Zins",
    kreditdaten.kredit_status AS "Status",
    kreditdaten.kredit_einkommensanteil AS "Einkommen%",
    kreditdaten.vergangene_ausfaelle AS "Ausfälle",
    kreditdaten.kredit_historie_laenge AS "Historie",
    (kreditdaten.person_einkommen % 100) AS "LetztEinkommen",
    (kreditdaten.kredit_betrag % 100) AS "LetztKreditbetrag",
    CAST(FLOOR(kreditdaten.kredit_zinssatz * 100) % 100 AS DECIMAL(10,2)) / 100 AS "NachkommaKreditzinssatz"
FROM 
    finanzprojektext.kreditdaten;

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT 
    *
FROM
    temp_kreditdaten_letzte_stellen_betrug
    where letzteinkommen = 55
    ;
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT     * FROM
    temp_kreditdaten_letzte_stellen_betrug
    where bewertung = "G";
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT 
    (person_einkommen % 10) AS "Letzte_Stelle_Einkommen",
    COUNT(*) AS "Anzahl_Kunden"
FROM 
    finanzprojektext.kreditdaten
GROUP BY 
    Letzte_Stelle_Einkommen
ORDER BY 
    Letzte_Stelle_Einkommen;

    
    -- Detailliertere Betrachtung der Kreditbeträge (letzte zwei Ziffern):
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    RIGHT(CAST(loan_amnt AS CHAR), 2) AS letzte_zwei_ziffern_kredit,
    COUNT(*) AS anzahl,
    AVG(loan_status) AS durchschnittliche_ausfallrate
FROM loan_data
WHERE loan_amnt >= 100
GROUP BY letzte_zwei_ziffern_kredit
HAVING COUNT(*) > 10 -- Nur Endungen, die öfter vorkommen, um Rauschen zu reduzieren
ORDER BY anzahl DESC, letzte_zwei_ziffern_kredit;
    
-- Kombinierte Analyse (Einkommen endet auf 7/8/9 UND Kreditsumme endet auf 25/50/75):    
    SELECT
    COUNT(*) AS anzahl_kombiniert_markiert,
    AVG(loan_status) AS durchschnittliche_ausfallrate_kombiniert

-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
FROM loan_data
WHERE
    (loan_amnt % 100 IN (25, 50, 75)) and
    (RIGHT(CAST(person_income AS CHAR), 1) IN ('7', '8', '9'));
  
    
  --  Detailansicht der "doppelt markierten" Fälle: 
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT *
FROM loan_data
WHERE
    (RIGHT(CAST(person_income AS CHAR), 1) IN ('7', '8', '9'))
    AND
    (loan_amnt % 100 IN (25, 50, 75))
ORDER BY loan_status DESC, person_income, loan_amnt;
    

    -- genauere betrugsuntersuchung hupethesenverfeinerung
    
    -- Eigenschaften von Krediten mit loan_grade = 'G' ausfallrate : 0.9844
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'Echte G-Kredite' AS gruppe,
    COUNT(*) AS anzahl_kredite,
    AVG(loan_status) AS durchschnittliche_ausfallrate,
    AVG(loan_int_rate) AS durchschnittlicher_zinssatz,
    AVG(loan_amnt) AS durchschnittliche_kreditsumme,
    AVG(loan_percent_income) AS durchschnittl_kredit_zu_einkommen
FROM loan_data
WHERE loan_grade = 'g';
    
    -- 
    -- Grade    aUSFALLRATE     Zins    kredit  kredzueink
    -- A.       0.09            7.3     8539    0.15
    -- b.       0.16            10.9    9995    0.17
    -- c.       0.2             13,5    9213    0,17
    -- d.       0,5             15,3    10800   0,19
    -- e.       0,6             17      12900   0,2
    -- f.       0,7             18      14700   0,2
    -- g.       0,9             20      17200   0,2
    
    
    
   -- Analyse für Einkommen-Markierung (endet nicht auf 0) bei Grades A-F: 
    --  Interpretation: Suche hier nach Kombinationen aus loan_grade (A-F) und letzte_ziffer_einkommen (1-9), deren durchschnittliche_ausfallrate auffällig hoch ist und vielleicht in die Nähe der Ausfallrate von echten G-Krediten kommt.

-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    loan_grade,
    RIGHT(CAST(person_income AS CHAR), 1) AS letzte_ziffer_einkommen,
    COUNT(*) AS anzahl_kredite,
    AVG(loan_status) AS durchschnittliche_ausfallrate,
    AVG(loan_int_rate) AS durchschnittlicher_zinssatz
FROM loan_data
WHERE
    loan_grade IN ('A', 'B', 'C', 'D', 'E', 'F')
    AND CAST(person_income AS CHAR) NOT LIKE '%0' -- Einkommen endet nicht auf 0
GROUP BY loan_grade, letzte_ziffer_einkommen
ORDER BY loan_grade, durchschnittliche_ausfallrate DESC;
    
   -- Analyse für Kreditbetrag-Markierung (endet auf 25, 50, 75) bei Grades A-F: 
    -- Interpretation: Ähnlich wie oben. Ist die Ausfallrate für diese markierten Kredite höher als für andere Kredite desselben Grades ohne diese Endung? Nähert sie sich der G-Kredit-Ausfallrate?
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    loan_grade,
    loan_amnt % 100 AS kreditbetrag_endung, -- Gibt 25, 50, 75 oder andere Werte
    COUNT(*) AS anzahl_kredite,
    AVG(loan_status) AS durchschnittliche_ausfallrate,
    AVG(loan_int_rate) AS durchschnittlicher_zinssatz
FROM loan_data
WHERE
    loan_grade IN ('A', 'B', 'C', 'D', 'E', 'F')
    AND (loan_amnt % 100 = 25 OR loan_amnt % 100 = 50 OR loan_amnt % 100 = 75)
GROUP BY loan_grade, kreditbetrag_endung
ORDER BY loan_grade, durchschnittliche_ausfallrate DESC;
    
    
    -- Schritt 3: Kombination beider Markierungen bei Grades A-F
   -- Interpretation:
    -- Vergleiche die durchschnittliche_ausfallrate_doppelt_markiert für jeden loan_grade (A-F) mit der Ausfallrate der echten G-Kredite (aus Schritt 1).
     -- Vergleiche sie auch mit der durchschnittlichen Ausfallrate für den jeweiligen loan_grade ohne diese Markierungen (das kannst du durch eine separate Abfrage ermitteln).
    -- Wenn du z.B. für loan_grade = 'D' mit doppelter Markierung eine Ausfallrate findest, die deutlich höher ist als bei "normalen" D-Krediten und sich der G-Kredit-Ausfallrate annähert, ist das ein starkes Indiz.
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    loan_grade,
    COUNT(*) AS anzahl_kredite_doppelt_markiert,
    AVG(loan_status) AS durchschnittliche_ausfallrate_doppelt_markiert,
    AVG(loan_int_rate) AS durchschnittlicher_zinssatz_doppelt_markiert,
    AVG(loan_amnt) AS durchschnittliche_kreditsumme_doppelt_markiert
FROM loan_data
WHERE
    loan_grade IN ('A', 'B', 'C', 'D', 'E', 'F')
    AND CAST(person_income AS CHAR) NOT LIKE '%0' -- Einkommen endet nicht auf 0
    AND (loan_amnt % 100 = 25 OR loan_amnt % 100 = 50 OR loan_amnt % 100 = 75)
GROUP BY loan_grade
ORDER BY loan_grade, durchschnittliche_ausfallrate_doppelt_markiert DESC;
    
    
        -- Grade    aUSFALLRATE     Zins    kredit  kredzueink
    -- A.       0.09            7.3     8539    0.15
    -- b.       0.16            10.9    9995    0.17
    -- c.       0.2             13,5    9213    0,17
    -- d.       0,5             15,3    10800   0,19
    -- e.       0,6             17      12900   0,2
    -- f.       0,7             18      14700   0,2
    -- g.       0,9             20      17200   0,2
    
    
   -- Detailansicht der verdächtigsten Fälle
-- Wenn Schritt 3 auffällige Gruppen liefert, schau dir die einzelnen Datensätze an.
    -- Interpretation: Sind das plausible Kredite für den vergebenen Grade, oder sehen die Profile (Einkommen, Beschäftigungsdauer, Kredithistorie) eher wie G-Kredit-Profile aus?
    
    -- Angenommen, doppelt markierte D-Kredite sind auffällig:
SELECT
    
    ID, 
    person_age,
    person_income,
    person_home_ownership,
    person_emp_length,
    loan_intent,
    loan_grade,
    loan_amnt,
    loan_int_rate,
    loan_status,
    loan_percent_income,
    cb_person_default_on_file,
    cb_person_cred_hist_length
FROM loan_data
WHERE
    loan_grade = 'c' -- oder ein anderer auffälliger Grade aus Schritt 3 def!
    AND CAST(person_income AS CHAR) NOT LIKE '%0'
    AND (loan_amnt % 100 = 25 OR loan_amnt % 100 = 50 OR loan_amnt % 100 = 75)
ORDER BY loan_status DESC, person_income; -- Sortiere nach Ausfall und dann nach Einkommen
    
    
    -- Hinzufügen der ID-Spalte als AUTO_INCREMENT PRIMARY KEY
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
ALTER TABLE finanzprojektext.loan_data
ADD COLUMN ID INT NOT NULL AUTO_INCREMENT,
ADD PRIMARY KEY (ID);

  --  Genauere Einkommens-Endziffern: Statt NOT LIKE '%0' könntest du spezifischer werden, wenn du bestimmte Endziffern (1-9) verdächtigst: RIGHT(CAST(person_income AS CHAR), 1) IN ('1', '2', '3', '4', '6', '7', '8', '9').
-- Vergleichsgruppen: Um die Signifikanz zu untermauern, ist es wichtig, die "markierten" Gruppen immer mit einer Kontrollgruppe zu vergleichen:
-- Markierte A-F Kredite vs. Nicht-markierte A-F Kredite (des gleichen Grades).
-- Markierte A-F Kredite vs. Echte G-Kredite.
-- Du kannst Subqueries oder CTEs (Common Table Expressions) verwenden, um diese Vergleichs-AVGs in einer Abfrage zu haben.
-- Beispiel für loan_grade = 'D':
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
WITH
G_Grade_Stats AS (
    SELECT AVG(loan_status) as avg_ausfall_g
    FROM loan_data -- Korrekter Tabellenname
    WHERE loan_grade = 'G'
),
D_Grade_Normal_Stats AS (
    SELECT AVG(loan_status) as avg_ausfall_d_normal
    FROM loan_data -- Korrekter Tabellenname
    WHERE loan_grade = 'D'
      AND (CAST(person_income AS CHAR) LIKE '%0') -- Endet auf 0
      AND (loan_amnt % 100 NOT IN (25, 50, 75) OR loan_amnt % 100 = 0) -- Endet nicht auf 25/50/75 oder auf 00
),
D_Grade_Markiert_Stats AS (
    SELECT
        COUNT(*) AS anzahl_kredite_markiert,
        AVG(loan_status) AS durchschnittliche_ausfallrate_markiert
    FROM loan_data -- Korrekter Tabellenname
    WHERE
        loan_grade = 'D'
        AND CAST(person_income AS CHAR) NOT LIKE '%0' -- Einkommen endet nicht auf 0
        AND (loan_amnt % 100 = 25 OR loan_amnt % 100 = 50 OR loan_amnt % 100 = 75)
)
SELECT
    'Markierte D-Kredite' AS gruppe,
    dms.anzahl_kredite_markiert AS anzahl_kredite,
    dms.durchschnittliche_ausfallrate_markiert,
    dns.avg_ausfall_d_normal AS vergleich_ausfallrate_d_normal,
    ggs.avg_ausfall_g AS vergleich_ausfallrate_g
FROM
    D_Grade_Markiert_Stats dms,
    D_Grade_Normal_Stats dns,
    G_Grade_Stats ggs;
    
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT AVG(loan_status) as avg_ausfall_g FROM loan_data WHERE loan_grade = 'g';
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    WITH
G_Grade_Stats AS (
    SELECT AVG(ld.loan_status) as val -- Generischer Name
    FROM loan_data ld
    WHERE ld.loan_grade = 'G'
),
D_Grade_Normal_Stats AS (
    SELECT AVG(ld.loan_status) as val -- Generischer Name
    FROM loan_data ld
    WHERE ld.loan_grade = 'D'
      AND (CAST(ld.person_income AS CHAR) LIKE '%0')
      AND (ld.loan_amnt % 100 NOT IN (25, 50, 75) OR ld.loan_amnt % 100 = 0)
),
D_Grade_Markiert_Stats AS (
    SELECT
        COUNT(*) AS count_val, -- Generischer Name
        AVG(ld.loan_status) AS avg_val -- Generischer Name
    FROM loan_data ld
    WHERE
        ld.loan_grade = 'D'
        AND CAST(ld.person_income AS CHAR) NOT LIKE '%0'
        AND (ld.loan_amnt % 100 = 25 OR ld.loan_amnt % 100 = 50 OR ld.loan_amnt % 100 = 75)
)
SELECT
    'Markierte D-Kredite' AS gruppe,
    dms.count_val AS anzahl_kredite,
    dms.avg_val AS durchschnittliche_ausfallrate_markiert,
    dns.val AS vergleich_ausfallrate_d_normal,
    ggs.val AS vergleich_ausfallrate_g
FROM
    D_Grade_Markiert_Stats dms,
    D_Grade_Normal_Stats dns,
    G_Grade_Stats ggs;
    
    
    
    -- Zuerst die Benchmark-Ausfallraten ermitteln (wie du schon getan hast, aber zur Vollständigkeit)
-- Ausfallrate für "echte" G-Kredite
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT AVG(kredit_status) AS avg_ausfall_g FROM kreditdaten WHERE kredit_bewertung = 'G';
-- (Ergebnis laut dir: 0.9844)

-- Normale Ausfallrate für "D"-Kredite (ohne die spezifischen Markierungen)
SELECT AVG(kredit_status) AS avg_ausfall_d_normal
FROM kreditdaten
WHERE kredit_bewertung = 'F'
  AND NOT (
       (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
       (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
      ) -- Nicht die Einkommensmarkierungen
  AND NOT (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50'); -- Nicht die Kreditbetragsmarkierung
-- (Ergebnis laut dir für D allgemein: ca. 0.58, diese Zahl wird hier genauer für "unmarkierte" D)

-- Jetzt die Untersuchung der "markierten" D-Kredite
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'Markierte D-Kredite' AS gruppe,
    COUNT(*) AS anzahl_markierte_d_kredite,
    AVG(kredit_status) AS ausfallrate_markierte_d,
    AVG(kredit_zinssatz) AS avg_zins_markierte_d, -- Zusätzliche Info
    AVG(kredit_einkommensanteil) AS avg_anteil_markierte_d -- Zusätzliche Info
FROM kreditdaten
WHERE
    kredit_bewertung = 'F'
    AND (
           (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
           (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
        OR -- Eine der Einkommensmarkierungen ODER die Kreditbetragsmarkierung
           (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50')
        );
    
    -- avg ausfall ist bei d normal 0.5743 markierte d: 0.75
    -- avg ausfall ist bei e normal 0.63   markiert e: 0.77
    -- avg ausfall ist bei f normal 0.69   markiert f: 0.78

    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    COUNT(*) AS anzahl_kredite_endung_25_50,
    AVG(kredit_status) AS ausfallrate_endung_25_50,
    MIN(kredit_bewertung) AS niedrigste_bewertung,
    MAX(kredit_bewertung) AS hoechste_bewertung
FROM kreditdaten
WHERE
    RIGHT(CAST(kredit_betrag AS CHAR), 2) = '25' OR
    RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50';
    
    
    
    
    -- Für loan_grade 'D' (analog für 'E' und 'F' anpassen)

-- Einkommen endet auf 3, 5, 7
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'D-Kredite, Eink. endet auf 3,5,7' AS untersuchung,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate
FROM kreditdaten
WHERE kredit_bewertung = 'f'
  AND RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7');

-- Einkommen endet auf xx50, xx53, xx98, xx25, xx97
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'D-Kredite, Eink. endet auf ..50,..53,..98,..25,..97' AS untersuchung,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate
FROM kreditdaten
WHERE kredit_bewertung = 'F'
  AND RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97');
    
    
    -- Für loan_grade 'D' (analog für 'E' und 'F' anpassen)
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'D-Kredite, DOPPELT MARKERT' AS untersuchung,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate,
    AVG(kredit_zinssatz) AS avg_zins,
    MIN(kredit_zinssatz) AS min_zins,
    MAX(kredit_zinssatz) AS max_zins
FROM kreditdaten
WHERE kredit_bewertung = 'c'
  AND ( -- Block für Einkommensmarkierungen
        (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
        (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
      )
  AND -- UND die Kreditbetragsmarkierung
      (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50');
    
    
  -- ------------------------------systemanalyse markirungen--------------------------------------------------
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT
    kredit_bewertung,
    'DOPPELT MARKERT' AS markierungs_typ,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate,
    AVG(kredit_zinssatz) AS avg_zins
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F') -- Fokus auf die verdächtigen Klassen
  AND ( -- Block für Einkommensmarkierungen
        (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
        (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
      )
  AND -- UND die Kreditbetragsmarkierung
      (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50')
GROUP BY kredit_bewertung
ORDER BY kredit_bewertung;

-- Zum Vergleich: "EINFACH MARKERT" (nur Einkommen)
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    kredit_bewertung,
    'NUR EINKOMMEN MARKERT' AS markierungs_typ,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate,
    AVG(kredit_zinssatz) AS avg_zins
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND (
        (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
        (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
      )
  AND NOT (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50') -- Ohne Kreditbetragsmarkierung
GROUP BY kredit_bewertung
ORDER BY kredit_bewertung;

-- Zum Vergleich: "EINFACH MARKERT" (nur Kreditbetrag)
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    kredit_bewertung,
    'NUR KREDITBETRAG MARKERT' AS markierungs_typ,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate,
    AVG(kredit_zinssatz) AS avg_zins
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND NOT (
        (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
        (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
      )
  AND (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50')
GROUP BY kredit_bewertung
ORDER BY kredit_bewertung;

-- Zum Vergleich: "GAR NICHT MARKERT" (Kontrollgruppe)
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    kredit_bewertung,
    'GAR NICHT MARKERT' AS markierungs_typ,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate,
    AVG(kredit_zinssatz) AS avg_zins
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND NOT (
        (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
        (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
      )
  AND NOT (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50')
GROUP BY kredit_bewertung
ORDER BY kredit_bewertung;
  

    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
 SELECT
    kredit_zweck,
    COUNT(*) as anzahl,
    AVG(kredit_status) as ausfallrate
FROM loan_data
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND (
        ((RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
         (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97')))
        AND -- Hier AND, wenn du die doppelte Markierung meinst
        (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50')
      )
GROUP BY kredit_zweck
ORDER BY anzahl DESC;   
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT
    vergangene_ausfaelle,
    COUNT(*) as anzahl,
    AVG(kredit_status) as ausfallrate
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND (
        ((RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
         (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97')))
        AND
        (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50')
      )
GROUP BY vergangene_ausfaelle;  
    
    
    
    -- Für Grade D (analog E, F)
-- Einkommen letzte Ziffer 3,5,7
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'D, Eink. letzte Ziffer 3,5,7' AS gruppe,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate
FROM kreditdaten
WHERE kredit_bewertung = 'D'
  AND RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7');

-- Einkommen letzte zwei Ziffern 50,53,98,25,97
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'D, Eink. letzte 2 Ziffern 50,53,98,25,97' AS gruppe,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate
FROM kreditdaten
WHERE kredit_bewertung = 'D'
  AND RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97');
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT
    kredit_bewertung,
    person_einkommen,
    kredit_betrag,
    kredit_zinssatz,
    kredit_status,
    kredit_einkommensanteil,
    vergangene_ausfaelle
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND (
        (RIGHT(CAST(person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR
        (RIGHT(CAST(person_einkommen AS CHAR), 2) IN ('50', '53', '98', '25', '97'))
      )
  AND NOT (RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50') -- Nur Einkommen markiert
ORDER BY kredit_bewertung, kredit_status DESC;  
    
   -- Beispiel für Kreditbetrag endet auf 25 (für Grade D)
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'D, Kreditbetrag endet auf ..25' AS gruppe,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate
FROM kreditdaten
WHERE kredit_bewertung = 'D'
  AND RIGHT(CAST(kredit_betrag AS CHAR), 2) = '25'; 
    
    
    
    -- Beispiel für Kreditbetrag endet auf 25 (für Grade D)
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT
    'D, Kreditbetrag endet auf ..25' AS gruppe,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate
FROM kreditdaten
WHERE kredit_bewertung = 'D'
  AND RIGHT(CAST(kredit_betrag AS CHAR), 2) = '25';
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    RIGHT(CAST(kredit_zinssatz * 100 AS CHAR), 1) AS letzte_ziffer_zins_nachkomma,
    COUNT(*) AS anzahl,
    AVG(kredit_status) AS ausfallrate
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F') AND kredit_zinssatz IS NOT NULL
GROUP BY kredit_bewertung, letzte_ziffer_zins_nachkomma
ORDER BY kredit_bewertung, ausfallrate DESC;
    
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
   SELECT
    kredit_bewertung,
    RIGHT(CAST(person_einkommen AS CHAR), 1) AS letzte_ziffer_einkommen,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz,
    AVG(kredit_betrag) AS durchschnittliche_kreditsumme,
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
GROUP BY kredit_bewertung, letzte_ziffer_einkommen
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC; 
    
    -- anzahl kredite nach ausfallrate und avg kredit einkommen
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    RIGHT(CAST(person_einkommen AS CHAR), 2) AS letzte_zwei_ziffern_einkommen,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz,
    AVG(kredit_betrag) AS durchschnittliche_kreditsumme,
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F') AND person_einkommen >= 100 -- Um sicherzustellen, dass es mind. 2 Ziffern gibt
GROUP BY kredit_bewertung, letzte_zwei_ziffern_einkommen
HAVING COUNT(*) >= 5 -- Nur Endungen, die mindestens 5x vorkommen, um Rauschen zu reduzieren
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC;
    
    -- endziffer kreditbetrag
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    RIGHT(CAST(kredit_betrag AS CHAR), 2) AS letzte_zwei_ziffern_kreditbetrag,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz,
    AVG(person_einkommen) AS durchschnittliches_einkommen,
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F') AND kredit_betrag >= 100
GROUP BY kredit_bewertung, letzte_zwei_ziffern_kreditbetrag
HAVING COUNT(*) >= 5 -- Nur Endungen, die mindestens 5x vorkommen
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC;
    
    -- MArkirte Kredite nach kreditbewertung
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    COUNT(*) AS anzahl_kredite_super_markiert,
    AVG(kredit_status) AS ausfallrate_super_markiert
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND (
        RIGHT(CAST(person_einkommen AS CHAR), 2) = '50' -- Einkommen endet auf xx50
        OR
        RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50'    -- Kreditbetrag endet auf xx50
      )
GROUP BY kredit_bewertung
ORDER BY kredit_bewertung;
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    COUNT(*) AS anzahl_kredite_super_doppelt_markiert,
    AVG(kredit_status) AS ausfallrate_super_doppelt_markiert
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
  AND RIGHT(CAST(person_einkommen AS CHAR), 2) = '50' -- Einkommen endet auf xx50
  AND RIGHT(CAST(kredit_betrag AS CHAR), 2) = '50'    -- Kreditbetrag endet auf xx50
GROUP BY kredit_bewertung
ORDER BY kredit_bewertung;
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    RIGHT(CAST(person_einkommen AS CHAR), 1) AS letzte_ziffer_einkommen,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz, -- Beibehalten für Kontext
    AVG(kredit_betrag) AS durchschnittliche_kreditsumme, -- Beibehalten für Kontext
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen -- Beibehalten für Kontext
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
GROUP BY kredit_bewertung, letzte_ziffer_einkommen
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC;
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    RIGHT(CAST(person_einkommen AS CHAR), 2) AS letzte_zwei_ziffern_einkommen,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS 
    durchschnittlicher_zinssatz,
    AVG(kredit_betrag) AS durchschnittliche_kreditsumme,
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F') AND person_einkommen >= 100
GROUP BY kredit_bewertung, letzte_zwei_ziffern_einkommen
HAVING COUNT(*) >= 3 -- Mindestanzahl, um etwas relevantere Muster zu sehen (kannst du anpassen, z.B. auf 1, um alles zu sehen, oder höher für weniger Rauschen)
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC;
    
    
    -- 
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    RIGHT(CAST(kredit_betrag AS CHAR), 2) AS letzte_zwei_ziffern_kreditbetrag,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz,
    AVG(person_einkommen) AS durchschnittliches_einkommen,
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F') AND kredit_betrag >= 100
GROUP BY kredit_bewertung, letzte_zwei_ziffern_kreditbetrag
HAVING COUNT(*) >= 3 -- Mindestanzahl (anpassbar)
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC;
    
    -- verdachtsfälle in DEF
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
 SELECT
    kredit_bewertung,
    COUNT(*) AS anzahl_verdacht,
    AVG(kredit_status) AS ausfallrate_verdacht,
    AVG(kredit_zinssatz) AS avg_zins_verdacht,
    (SELECT AVG(kredit_status) FROM kreditdaten g WHERE g.kredit_bewertung = kd.kredit_bewertung) AS normale_ausfallrate_fuer_grade,
    (SELECT AVG(kredit_status) FROM kreditdaten WHERE kredit_bewertung = 'G') AS g_grade_ausfallrate
FROM kreditdaten kd
WHERE kd.kredit_bewertung IN ('D', 'E', 'F')
  AND (
        RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '75', '97') -- Stärkste 2-Ziffer-Einkommens-Marker
        OR RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '5' -- Stärkster 1-Ziffer-Einkommens-Marker (ohne die oben schon erfassten)
        OR RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50', '75') -- Stärkste Kreditbetrags-Marker
      )
GROUP BY kd.kredit_bewertung
ORDER BY kd.kredit_bewertung;   
    
    
   -- verdachtsfälle in ABC 
    
    
   SELECT
    kd.kredit_bewertung,
    COUNT(*) AS anzahl_verdacht_abc,
    AVG(kd.kredit_status) AS ausfallrate_verdacht_abc,
    AVG(kd.kredit_zinssatz) AS avg_zins_verdacht_abc,
    (SELECT AVG(k1.kredit_status) FROM kreditdaten k1 WHERE k1.kredit_bewertung = kd.kredit_bewertung) AS normale_ausfallrate_fuer_grade_abc,
    (SELECT AVG(kredit_status) FROM kreditdaten WHERE kredit_bewertung = 'G') AS g_grade_ausfallrate -- Als extremer Vergleich
FROM kreditdaten kd
WHERE kd.kredit_bewertung IN ('A', 'B', 'C')
  AND (
        -- Die stärksten von uns identifizierten Markierungsmuster:
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
        RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '75', '97')
        OR RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '5'
        OR RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50', '75')
      )
GROUP BY kd.kredit_bewertung
ORDER BY kd.kredit_bewertung; 
    
    -- --------------------------------------------Kreditüberwachung (aus de3r ersten Aufgabenstellung)----------------------------------
    
    -- Konzeptionelle SQL-Logik zur Zuweisung von Risikostufen
-- Dies müsste in mehrere Schritte oder eine komplexe CASE-Anweisung zerlegt werden

SELECT
    kd.ID_Nr,
    kd.kredit_bewertung,
    kd.kredit_status, -- Wichtig für die Validierung der Regeln
    -- Hier kämen die Bedingungen für die Markierungen rein
    (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50') AS einkommen_endet_50,
    (RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('3', '5', '7')) AS einkommen_endet_357,
    -- ... weitere Einkommensmuster ...
    (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '50') AS kredit_endet_50,
    (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '75') AS kredit_endet_75,
    -- ... weitere Kreditmuster ...
    
    CASE
        -- Alarmstufe Rot (höchste Priorität)
        WHEN kd.kredit_bewertung = 'G' THEN 'Alarmstufe Rot (G-Grade)'
        WHEN kd.kredit_bewertung IN ('D', 'E') AND 
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50') AND 
             (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '50') THEN 'Alarmstufe Rot (Super-Doppelt-Markiert D/E)'
        WHEN kd.kredit_bewertung = 'F' AND -- Beispiel F-Kredite mit spezifischer Einkommensmarkierung und hoher Ausfallrate
             ((RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50') OR RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '6') -- Hier die genauen Muster mit >85% Ausfall
             -- AND (SELECT AVG(k_stat.kredit_status) FROM kreditdaten k_stat WHERE k_stat.kredit_bewertung = 'F' AND ((RIGHT(CAST(k_stat.person_einkommen AS CHAR), 2) = '50') OR RIGHT(CAST(k_stat.person_einkommen AS CHAR), 1) = '6')) > 0.85 -- Diese Subquery macht es komplex und langsam, besser die Logik extern ableiten
             THEN 'Alarmstufe Rot (F-Markiert, Extrem-Risiko)'

        -- Hohes Risiko
        WHEN kd.kredit_bewertung IN ('D', 'E', 'F') AND 
             ((RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50') OR (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '50') OR (kd.kredit_bewertung = 'E' AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '75'))
             THEN 'Hohes Risiko (Super-Markiert D/E/F)'
        WHEN kd.kredit_bewertung IN ('D', 'E', 'F') AND 
             ((RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('3', '5', '7')) OR (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('25', '97'))) -- Weitere starke Einkommensmarker
             THEN 'Hohes Risiko (Einkommens-Markiert D/E/F)'
        WHEN kd.kredit_bewertung IN ('A','B','C') AND -- Markierte A,B,C Kredite
             ((RIGHT(CAST(kd.person_einkommen AS CHAR), 2)   IN ('50', '25', '16', '75', '97')) OR 
              RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '5' OR 
              RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50', '75'))
             THEN 'Hohes Risiko (Markiert A/B/C)'
        WHEN kd.kredit_bewertung = 'F' THEN 'Hohes Risiko (F-Grade Standard)' -- Falls nicht schon oben erfasst

        -- Mittleres Risiko
        WHEN kd.kredit_bewertung IN ('D', 'E') THEN 'Mittleres Risiko (D/E-Grade Standard)'
        WHEN kd.kredit_bewertung = 'C' THEN 'Mittleres Risiko (C-Grade Standard)'
        
        -- Niedriges Risiko
        WHEN kd.kredit_bewertung IN ('A', 'B') THEN 'Niedriges Risiko (A/B-Grade Standard)'
        
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
        ELSE 'Unkategorisiert' -- Sollte nicht vorkommen
    END AS risikostufe
FROM kreditdaten kd;
    
    -- risikoeinstufung nach zahlenende
    
 SELECT
    kd.ID_Nr,
    kd.kredit_bewertung,
    kd.kredit_status,
    -- Erweiterte Einkommensmuster (Beispiele - DATENGETRIEBEN!)
    (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '22', '71', '99')) AS einkommen_endet_speziell,
    (RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('3', '5', '7', '9')) AS einkommen_endet_ungerade,
    -- Erweiterte Kreditbetragsmuster (Beispiele - DATENGETRIEBEN!)
    (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('00', '50', '99')) AS kredit_endet_rund,
    (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('75', '25')) AS kredit_endet_viertel,
    
    CASE
        -- Alarmstufe Rot
        WHEN kd.kredit_bewertung = 'G' THEN 'Alarmstufe Rot (G-Grade)'
        WHEN kd.kredit_bewertung IN ('D', 'E') AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50')) AND  -- Vereinfacht
             (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50')) THEN 'Alarmstufe Rot (Super-Doppelt-Markiert D/E)'
        WHEN kd.kredit_bewertung = 'F' AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50') OR RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '6') THEN 'Alarmstufe Rot (F-Markiert, Extrem-Risiko)'
        
        -- Hohes Risiko
        WHEN kd.kredit_bewertung IN ('D', 'E', 'F') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50') OR
                 RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50') OR
                 (kd.kredit_bewertung = 'E' AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '75') OR
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('3', '5', '7') OR  -- Hinzugefügt
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('25', '97')  -- Hinzugefügt
             ) THEN 'Hohes Risiko (Super-Markiert D/E/F)'
        WHEN kd.kredit_bewertung IN ('A','B','C') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '75', '97') OR
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('5','6') OR  -- Vereinfacht
                 RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('00','50', '75')  -- Hinzugefügt
             ) THEN 'Hohes Risiko (Markiert A/B/C)'
        WHEN kd.kredit_bewertung = 'F' THEN 'Hohes Risiko (F-Grade Standard)'
        
        -- Mittleres Risiko
        WHEN kd.kredit_bewertung IN ('D', 'E') THEN 'Mittleres Risiko (D/E-Grade Standard)'
        WHEN kd.kredit_bewertung = 'C' THEN 'Mittleres Risiko (C-Grade Standard)'
        
        -- Niedriges Risiko
        WHEN kd.kredit_bewertung IN ('A', 'B') THEN 'Niedriges Risiko (A/B-Grade Standard)'
        
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
        ELSE 'Unkategorisiert'
    END AS risikostufe
FROM kreditdaten kd;
    
    -- endziffer zu ausfallrate
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    RIGHT(CAST(person_income AS CHAR), 2) AS gehalts_endziffer,
    AVG(loan_status) AS ausfallrate,
    COUNT(*) AS anzahl_kredite  -- Hinzugefügt, um die Stichprobengröße zu berücksichtigen
FROM
    finanzprojektext.loan_data
GROUP BY
    gehalts_endziffer
ORDER BY
    gehalts_endziffer;
    
    
    
    
    
    CASE
    -- Alarmstufe Rot
    WHEN kd.kredit_bewertung = 'G' THEN 'Alarmstufe Rot (G-Grade)'
    WHEN kd.kredit_bewertung IN ('D', 'E') AND
         (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50')) AND  -- Vereinfacht
         (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50')) THEN 'Alarmstufe Rot (Super-Doppelt-Markiert D/E)'
    WHEN kd.kredit_bewertung = 'F' AND
         (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50') OR RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '6') THEN 'Alarmstufe Rot (F-Markiert, Extrem-Risiko)'
    
    -- Hohes Risiko
    WHEN kd.kredit_bewertung IN ('D', 'E', 'F') AND
         (
             RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50') OR
             RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50') OR
             (kd.kredit_bewertung = 'E' AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '75') OR
             RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('3', '5', '7') OR  -- Hinzugefügt
             RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('25', '97')  -- Hinzugefügt
         ) THEN 'Hohes Risiko (Super-Markiert D/E/F)'
    WHEN kd.kredit_bewertung IN ('A','B','C') AND
         (
             RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '75', '97') OR
             RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('5','6') OR  -- Vereinfacht
             RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('00','50', '75')  -- Hinzugefügt
         ) THEN 'Hohes Risiko (Markiert A/B/C)'
    WHEN kd.kredit_bewertung = 'F' THEN 'Hohes Risiko (F-Grade Standard)'
    
    -- Mittleres Risiko
    WHEN kd.kredit_bewertung IN ('D', 'E') THEN 'Mittleres Risiko (D/E-Grade Standard)'
    WHEN kd.kredit_bewertung = 'C' THEN 'Mittleres Risiko (C-Grade Standard)'
    
    -- Niedriges Risiko
    WHEN kd.kredit_bewertung IN ('A', 'B') THEN 'Niedriges Risiko (A/B-Grade Standard)'
    
    ELSE 'Unkategorisiert'
END AS risikostufe
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    LPAD(kredit_betrag % 100, 2, '0') AS letzte_zwei_ziffern_kreditbetrag,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz,
    AVG(person_einkommen) AS durchschnittliches_einkommen,
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
GROUP BY kredit_bewertung, letzte_zwei_ziffern_kreditbetrag
HAVING COUNT(*) >= 3 -- Mindestanzahl hier anpassen
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC, anzahl_kredite DESC;
    
    
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT
    kredit_bewertung,
    LPAD(person_einkommen % 100, 2, '0') AS letzte_zwei_ziffern_einkommen,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate
FROM kreditdaten
WHERE kredit_bewertung IN ('A', 'B', 'C',"d","E","f")
GROUP BY kredit_bewertung, letzte_zwei_ziffern_einkommen
HAVING COUNT(*) >= 10 -- Hier vielleicht eine höhere Mindestanzahl, da die Basis-Ausfallraten niedriger sind
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC, anzahl_kredite DESC;

  -- anzahl schlechter kredite
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT
    kredit_bewertung,
    LPAD(kredit_betrag % 100, 2, '0') AS letzte_zwei_ziffern_kreditbetrag,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate
FROM kreditdaten
WHERE kredit_bewertung IN ('A', 'B', 'C')
GROUP BY kredit_bewertung, letzte_zwei_ziffern_kreditbetrag
HAVING COUNT(*) >= 5 -- Auch hier ggf. eine höhere Mindestanzahl
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC, anzahl_kredite DESC;
  
  
  
  SELECT
    kd.ID_Nr, -- Oder andere Spalten, die du sehen willst
    kd.kredit_bewertung,
    kd.person_einkommen,
    kd.kredit_betrag,
    kd.kredit_status,
    -- Dein CASE-Block zur Risikostufenzuweisung
    CASE
        -- Alarmstufe Rot
        WHEN kd.kredit_bewertung = 'G' THEN 'Alarmstufe Rot (G-Grade)'
        WHEN kd.kredit_bewertung IN ('D', 'E') AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50')) AND
             (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50')) THEN 'Alarmstufe Rot (Super-Doppelt-Markiert D/E)'
        WHEN kd.kredit_bewertung = 'F' AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50') OR RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '6') THEN 'Alarmstufe Rot (F-Markiert, Extrem-Risiko)'
        
        -- Hohes Risiko
        WHEN kd.kredit_bewertung IN ('D', 'E', 'F') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50') OR
                 RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('50') OR
                 (kd.kredit_bewertung = 'E' AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '75') OR
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('3', '5', '7') OR
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('25', '97')
             ) THEN 'Hohes Risiko (Super-Markiert D/E/F)'
        WHEN kd.kredit_bewertung IN ('A','B','C') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '75', '97') OR
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('5','6') OR
                 RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('00','50', '75') -- '00' hinzugefügt, da es relevant sein könnte
             ) THEN 'Hohes Risiko (Markiert A/B/C)'
        WHEN kd.kredit_bewertung = 'F' THEN 'Hohes Risiko (F-Grade Standard)' -- Wird nur erreicht, wenn F nicht oben schon in Alarmstufe ist
        
        -- Mittleres Risiko
        WHEN kd.kredit_bewertung IN ('D', 'E') THEN 'Mittleres Risiko (D/E-Grade Standard)' -- Wird nur erreicht, wenn D/E nicht oben schon in Alarm/Hoch ist
        WHEN kd.kredit_bewertung = 'C' THEN 'Mittleres Risiko (C-Grade Standard)' -- Wird nur erreicht, wenn C nicht oben schon in Hoch ist
        
        -- Niedriges Risiko
        WHEN kd.kredit_bewertung IN ('A', 'B') THEN 'Niedriges Risiko (A/B-Grade Standard)' -- Wird nur erreicht, wenn A/B nicht oben schon in Hoch ist
        
        ELSE 'Unkategorisiert'
    END AS berechnete_risikostufe
FROM kreditdaten kd; -- kd ist der Alias für deine Tabelle
  
  -- vorbereitung übernahme kreditzeinteilung in originalrtabelle
  SELECT
    kd.ID_Nr,
    kd.kredit_bewertung,
    -- ... weitere Spalten ...
    CASE
        -- 1. ECHTE G-KREDITE SIND IMMER ALARM
        WHEN kd.kredit_bewertung = 'G' THEN 'Alarmstufe Rot (G-Grade)'

        -- 2. SUPER-DOPPELT-MARKIERTE D/E SIND ALARM
        WHEN kd.kredit_bewertung IN ('D', 'E') AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50') AND 
             (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '50') THEN 'Alarmstufe Rot (Super-Doppelt-Markiert D/E)'
        
        -- 3. SPEZIFISCHE EXTREM-RISIKO MARKER FÜR F
        WHEN kd.kredit_bewertung = 'F' AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50' OR -- Einkommen 50 bei F
              RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '6' OR -- Einkommen letzte Ziffer 6 bei F (hohe Ausfallrate)
              RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '5' ) -- Einkommen letzte Ziffer 5 bei F (hohe Ausfallrate)
              THEN 'Alarmstufe Rot (F-Markiert, Extrem-Risiko)'

        -- 4. HOCHRIsIKO DURCH STARKE MARKIERUNGEN (Einkommen ODER Betrag) für D, E, F
        WHEN kd.kredit_bewertung IN ('D', 'E', 'F') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '64', '66', '68', '75', '83', '97') OR -- Starke Einkommens-Marker (2-stellig)
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('5', '7', '8') OR -- Starke Einkommens-Marker (1-stellig, die nicht oben schon abgedeckt)
                 (kd.kredit_bewertung = 'E' AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '75') OR -- Spezifischer E-Marker
                 (kd.kredit_bewertung IN ('D','E') AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '50') -- Starker D/E-Marker
             ) THEN 'Hohes Risiko (Markiert D/E/F - näher an G)'
        
        -- 5. HOCHRISIKO DURCH MARKIERUNGEN FÜR A, B, C
        WHEN kd.kredit_bewertung IN ('A','B','C') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '75', '97', '47', '90', '98', '59', '76', '86', '23', '03', '66', '07', '93', '95', '64', '56') OR -- Liste der Top-Ausfall-Einkommens-Endungen für A,B,C
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('5','6', '7', '9') OR -- Allgemeine kritische letzte Ziffern
                 RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('25','50', '75') -- Kritische Kreditbetrags-Endungen
             ) THEN 'Hohes Risiko (Markiert A/B/C - signifikant über Norm)'

        -- 6. STANDARD-HOCHRISIKO F (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung = 'F' THEN 'Hohes Risiko (F-Grade Standard)'
        
        -- 7. STANDARD-MITTELRISIKO D, E (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung IN ('D', 'E') THEN 'Mittleres Risiko (D/E-Grade Standard)'
        
        -- 8. STANDARD-MITTELRISIKO C (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung = 'C' THEN 'Mittleres Risiko (C-Grade Standard)'
        
        -- 9. STANDARD-NIEDRIGRISIKO A, B (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung IN ('A', 'B') THEN 'Niedriges Risiko (A/B-Grade Standard)'
        
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
        ELSE 'Unkategorisiert' -- Sollte selten sein
    END AS berechnete_risikostufe
FROM kreditdaten kd;
  
  -- risikostufe aller kredite
  SELECT
    kd.ID_Nr,
    kd.kredit_bewertung,
    -- ... weitere Spalten ...
    CASE
        -- 1. ECHTE G-KREDITE SIND IMMER ALARM
        WHEN kd.kredit_bewertung = 'G' THEN 'Alarmstufe Rot (G-Grade)'

        -- 2. SUPER-DOPPELT-MARKIERTE D/E SIND ALARM
        WHEN kd.kredit_bewertung IN ('D', 'E') AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50') AND 
             (RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '50') THEN 'Alarmstufe Rot (Super-Doppelt-Markiert D/E)'
        
        -- 3. SPEZIFISCHE EXTREM-RISIKO MARKER FÜR F
        WHEN kd.kredit_bewertung = 'F' AND
             (RIGHT(CAST(kd.person_einkommen AS CHAR), 2) = '50' OR -- Einkommen 50 bei F
              RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '6' OR -- Einkommen letzte Ziffer 6 bei F (hohe Ausfallrate)
              RIGHT(CAST(kd.person_einkommen AS CHAR), 1) = '5' ) -- Einkommen letzte Ziffer 5 bei F (hohe Ausfallrate)
              THEN 'Alarmstufe Rot (F-Markiert, Extrem-Risiko)'

        -- 4. HOCHRIsIKO DURCH STARKE MARKIERUNGEN (Einkommen ODER Betrag) für D, E, F
        WHEN kd.kredit_bewertung IN ('D', 'E', 'F') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '64', '66', '68', '75', '83', '97') OR -- Starke Einkommens-Marker (2-stellig)
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('5', '7', '8') OR -- Starke Einkommens-Marker (1-stellig, die nicht oben schon abgedeckt)
                 (kd.kredit_bewertung = 'E' AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '75') OR -- Spezifischer E-Marker
                 (kd.kredit_bewertung IN ('D','E') AND RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) = '50') -- Starker D/E-Marker
             ) THEN 'Hohes Risiko (Markiert D/E/F - näher an G)'
        
        -- 5. HOCHRISIKO DURCH MARKIERUNGEN FÜR A, B, C
        WHEN kd.kredit_bewertung IN ('A','B','C') AND
             (
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 2) IN ('50', '25', '16', '75', '97', '47', '90', '98', '59', '76', '86', '23', '03', '66', '07', '93', '95', '64', '56') OR -- Liste der Top-Ausfall-Einkommens-Endungen für A,B,C
                 RIGHT(CAST(kd.person_einkommen AS CHAR), 1) IN ('5','6', '7', '9') OR -- Allgemeine kritische letzte Ziffern
                 RIGHT(CAST(kd.kredit_betrag AS CHAR), 2) IN ('25','50', '75') -- Kritische Kreditbetrags-Endungen
             ) THEN 'Hohes Risiko (Markiert A/B/C - signifikant über Norm)'

        -- 6. STANDARD-HOCHRISIKO F (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung = 'F' THEN 'Hohes Risiko (F-Grade Standard)'
        
        -- 7. STANDARD-MITTELRISIKO D, E (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung IN ('D', 'E') THEN 'Mittleres Risiko (D/E-Grade Standard)'
        
        -- 8. STANDARD-MITTELRISIKO C (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung = 'C' THEN 'Mittleres Risiko (C-Grade Standard)'
        
        -- 9. STANDARD-NIEDRIGRISIKO A, B (falls nicht schon oben erfasst)
        WHEN kd.kredit_bewertung IN ('A', 'B') THEN 'Niedriges Risiko (A/B-Grade Standard)'
        
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
        ELSE 'Unkategorisiert' -- Sollte selten sein
    END AS berechnete_risikostufe
FROM kreditdaten kd;

  -- auswertung für def
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT
    kredit_bewertung,
    LPAD(person_einkommen % 100, 2, '0') AS letzte_zwei_ziffern_einkommen,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz,         -- Optional für Kontext
    AVG(kredit_betrag) AS durchschnittliche_kreditsumme,         -- Optional für Kontext
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen    -- Optional für Kontext
FROM kreditdaten
WHERE kredit_bewertung IN ('D', 'E', 'F')
GROUP BY kredit_bewertung, letzte_zwei_ziffern_einkommen
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC, anzahl_kredite DESC;
  
  
  -- auswertung für def kreditbetrag zu ausfallrate
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
  SELECT
    kredit_bewertung,
    LPAD(kredit_betrag % 100, 2, '0') AS letzte_zwei_ziffern_kreditbetrag,
    COUNT(*) AS anzahl_kredite,
    AVG(kredit_status) AS durchschnittliche_ausfallrate,
    AVG(kredit_zinssatz) AS durchschnittlicher_zinssatz,      -- Optional für Kontext
    AVG(person_einkommen) AS durchschnittliches_einkommen,    -- Optional für Kontext
    AVG(kredit_einkommensanteil) as avg_kredit_zu_einkommen -- Optional für Kontext
FROM kreditdaten
WHERE kredit_bewertung IN ("a","b","c",'D', 'E', 'F') -- abc rausnehmen
GROUP BY kredit_bewertung, letzte_zwei_ziffern_kreditbetrag
ORDER BY kredit_bewertung, durchschnittliche_ausfallrate DESC, anzahl_kredite DESC;
  
  
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
SELECT *
FROM finanzprojektext.kreditdaten
WHERE kredit_betrag % 100 not IN (00);


  
  
  
    -- ---------------------------------------------------------------------------ENDE-----------------------------------------------------------------------------------------------------
   
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
    SHOW VARIABLES LIKE 'tmp';
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    select * from kreditdaten;
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    select* from loan_data;
   
   
   -- exportieren
-- Diese SELECT-Abfrage dient der Datenabfrage aus einer oder mehreren Tabellen.
-- Sie filtert, gruppiert oder analysiert bestimmte Aspekte der Daten.
-- Solche Abfragen sind zentral, um Muster und Auffälligkeiten in den Daten sichtbar zu machen.
    SELECT *
INTO OUTFILE 'E:\\DataAnalyst\\Allgemein\\Unterrichtsmaterialien\\03c_SQL_Abschlussprojekt\\finanzprojektext2025-05-14.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM kreditdaten
;
 
    
    
    -- Sicherheit
-- Diese Anweisung erstellt eine neue Datenbank, falls sie noch nicht existiert.
-- Sie dient als Container für die darin enthaltenen Tabellen.
-- Das ist der erste Schritt zur Organisation der Datenanalyse.
CREATE DATABASE finanzprojektext_Sicherheit1;
-- Diese SQL-Abfrage hat eine spezifische Funktion, die hier im Detail betrachtet werden muss.
-- Sie trägt zur Gesamtlogik des Datenbankmodells oder der Analyse bei.
-- Ihr genauer Nutzen ergibt sich aus dem Kontext der Datenbankstruktur und Analyseziele.
use finanzprojektext_sicherheit1;
-- Diese Anweisung erstellt eine neue Tabelle in der Datenbank.
-- Sie definiert die Struktur der Daten, die gespeichert werden sollen.
-- Dies ist eine essentielle Grundlage für jede Datenanalyse oder Datenverarbeitung.
CREATE TABLE finanzprojektext_Sicherheit1.kreditdaten_Sicherheit1 LIKE finanzprojektext.kreditdaten;
-- Diese Abfrage fügt neue Datensätze in die angegebene Tabelle ein.
-- Damit wird die Datenbasis für spätere Auswertungen vorbereitet.
-- Die Qualität der Analyse hängt direkt von diesen Eingabedaten ab.
INSERT INTO finanzprojektext_Sicherheit1.kreditdaten_Sicherheit1 SELECT * FROM finanzprojektext.kreditdaten;




