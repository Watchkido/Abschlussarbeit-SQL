import datetime
import random
import tkinter as tk
from tkinter import scrolledtext, messagebox, simpledialog

# --- Datenmodell (Kredit Klasse bleibt gleich) ---
class Kredit:
    def __init__(self, id_nr, kredit_bewertung, person_einkommen, kredit_betrag, kredit_status, berater_id, naechste_pruefung_datum, risikostufe="Mittel"):
        self.id_nr = id_nr
        self.kredit_bewertung = kredit_bewertung
        self.person_einkommen = person_einkommen
        self.kredit_betrag = kredit_betrag
        self.kredit_status = kredit_status
        self.berater_id = berater_id
        self.letzte_zahlung_ok = True
        self.externe_negativmeldung = False
        self.naechste_pruefung_datum = naechste_pruefung_datum
        self.risikostufe = risikostufe
        self.pruef_flag = False
        self.pruefgrund = ""

# --- Beispieldaten (bleiben gleich) ---
kredit_portfolio = [
    Kredit(1, "A", 60000, 10000, 0, "Berater_01", datetime.date(2024, 12, 1), "Niedriges Risiko"),
    Kredit(2, "D", 45050, 15050, 0, "Berater_02", datetime.date(2024, 7, 1), "Hohes Risiko"), # Einkommen endet auf 50, Betrag auf 50
    Kredit(3, "B", 70000, 5000, 0, "Berater_01", datetime.date(2024, 10, 15), "Mittleres Risiko"),
    Kredit(4, "G", 30000, 8000, 1, "Berater_03", datetime.date(2024, 6, 20), "Alarmstufe Rot"), # Bereits ausgefallen
    Kredit(5, "C", 55025, 12075, 0, "Berater_02", datetime.date(2024, 8, 10), "Hohes Risiko"), # Einkommen endet auf 25, Betrag auf 75
    Kredit(6, "E", 40050, 20050, 0, "Berater_03", datetime.date(2024, 6, 25), "Alarmstufe Rot"), # Einkommen auf 50, Betrag auf 50 -> Super-Doppelt-Markiert
    Kredit(7, "A", 80000, 5000, 0, "Berater_01", datetime.date(2025, 3, 1), "Niedriges Risiko"),
    Kredit(8, "F", 35050, 7050, 1, "Berater_02", datetime.date(2024, 7, 5), "Alarmstufe Rot"), # Einkommen auf 50, Betrag auf 50, ausgefallen
    Kredit(9, "B", 62000, 12000, 0, "Berater_03", datetime.date(2024, 11, 5), "Mittleres Risiko"),
    Kredit(10, "D", 38005, 9050, 0, "Berater_01", datetime.date(2024, 7, 10), "Hohes Risiko"),    # Einkommen endet auf 5, Betrag auf 50
    Kredit(11, "C", 75000, 18000, 0, "Berater_02", datetime.date(2024, 9, 20), "Mittleres Risiko"),
    Kredit(12, "A", 90000, 3000, 0, "Berater_03", datetime.date(2025, 2, 1), "Niedriges Risiko"),
    Kredit(13, "E", 42097, 11025, 0, "Berater_01", datetime.date(2024, 6, 28), "Hohes Risiko"),    # Einkommen endet auf 97, Betrag auf 25
    Kredit(14, "B", 58000, 7500, 0, "Berater_02", datetime.date(2024, 10, 5), "Mittleres Risiko"),


]
berater_liste = ["Berater_01", "Berater_02", "Berater_03"]

# --- Hilfsfunktionen für Markierungen (bleiben gleich) ---
def ist_einkommen_markiert(einkommen):
    e_str = str(einkommen)
    # Umfassendere Liste basierend auf unseren Erkenntnissen
    if e_str.endswith('50') or e_str.endswith('25') or e_str.endswith('16') or \
       e_str.endswith('64') or e_str.endswith('66') or e_str.endswith('68') or \
       e_str.endswith('75') or e_str.endswith('83') or e_str.endswith('97') or \
       e_str[-1] in ('3','5','7'): # Letzte Ziffer
        return True
    return False

def ist_betrag_markiert(betrag):
    b_str = str(betrag)
    if b_str.endswith('50') or b_str.endswith('75') or b_str.endswith('25'):
        return True
    return False

# --- Globale Variable für die GUI ---
log_text_widget = None
current_sim_date_label = None
aktuelles_datum_sim = datetime.date(2025, 5, 1) # Startdatum - 1 Tag, da wir es am Anfang erhöhen

# --- Angepasste Kernfunktionen für GUI-Ausgabe ---
def log_to_gui(message):
    if log_text_widget:
        log_text_widget.config(state=tk.NORMAL)
        log_text_widget.insert(tk.END, message + "\n")
        log_text_widget.see(tk.END) # Auto-scroll
        log_text_widget.config(state=tk.DISABLED)

def taegliche_systempruefung_gui(portfolio, heutiges_datum):
    log_to_gui(f"\n--- Tägliche Systemprüfung für {heutiges_datum} ---")
    faellige_kredite = []
    for kredit in portfolio:
        kredit.pruef_flag = False 
        kredit.pruefgrund = ""
        if kredit.risikostufe == "Ausgefallen/Workout": # Bereits bearbeitete Ausfälle überspringen
            continue

        if kredit.naechste_pruefung_datum <= heutiges_datum:
            kredit.pruef_flag = True
            kredit.pruefgrund += "Reguläre Prüfung fällig. "
            log_to_gui(f"Kredit {kredit.id_nr}: Reguläre Prüfung (Risikostufe: {kredit.risikostufe})")
        
        if random.random() < 0.02: # Reduzierte Wahrscheinlichkeit für Demo
            kredit.letzte_zahlung_ok = False
            if not kredit.pruef_flag: kredit.pruef_flag = True
            kredit.pruefgrund += "Zahlungsverzug! "
            log_to_gui(f"Kredit {kredit.id_nr}: TRIGGER - Zahlungsverzug!")
        else:
            kredit.letzte_zahlung_ok = True

        if random.random() < 0.01: # Reduzierte Wahrscheinlichkeit
            kredit.externe_negativmeldung = True
            if not kredit.pruef_flag: kredit.pruef_flag = True
            kredit.pruefgrund += "Externe Negativmeldung! "
            log_to_gui(f"Kredit {kredit.id_nr}: TRIGGER - Externe Negativmeldung!")
        else:
            kredit.externe_negativmeldung = False
        
        if ist_einkommen_markiert(kredit.person_einkommen) or ist_betrag_markiert(kredit.kredit_betrag):
            if not kredit.pruef_flag: kredit.pruef_flag = True
            kredit.pruefgrund += "Markierungsmuster erkannt! "
            log_to_gui(f"Kredit {kredit.id_nr}: TRIGGER - Markierungsmuster erkannt!")
            if kredit.risikostufe not in ["Alarmstufe Rot", "Hohes Risiko"]:
                 log_to_gui(f"  -> Potenziell höhere Risikostufe für Prüfung annehmen.")
        
        if kredit.pruef_flag:
            faellige_kredite.append(kredit)
            
    if not faellige_kredite:
        log_to_gui("Keine Kredite zur Prüfung fällig.")
    return faellige_kredite

def pruefung_durchfuehren_gui(kredit, heutiges_datum, root_window):
    log_to_gui(f"\n--- Prüfung für Kredit ID {kredit.id_nr} ---")
    log_to_gui(f"  Bewertung: {kredit.kredit_bewertung}, Akt. Risikostufe: {kredit.risikostufe}")
    log_to_gui(f"  Prüfgrund: {kredit.pruefgrund}")
    log_to_gui(f"  Fälligkeitsdatum war: {kredit.naechste_pruefung_datum}")

    prueftiefe_text = ""
    if kredit.risikostufe == "Alarmstufe Rot" or "Trigger" in kredit.pruefgrund:
        prueftiefe_text = "SEHR HOCH (Umfassende manuelle Prüfung, Klärung Ursache, Maßnahmenplanung)"
    elif kredit.risikostufe == "Hohes Risiko":
        prueftiefe_text = "HOCH (Regelmäßige Detailprüfung, Kundenkontakt bei Bedarf)"
    elif kredit.risikostufe == "Mittleres Risiko":
        prueftiefe_text = "MITTEL (Standardprüfung, Kennzahlen)"
    else: 
        prueftiefe_text = "NIEDRIG (Autom. Check, Stichprobe)"
    log_to_gui(f"  Prüftiefe: {prueftiefe_text}")

    # Interaktive Abfrage des Prüfergebnisses
    entscheidung = messagebox.askyesno("Prüfergebnis", 
                                       f"Kredit ID: {kredit.id_nr}\n"
                                       f"Bewertung: {kredit.kredit_bewertung}, Risikostufe: {kredit.risikostufe}\n"
                                       f"Grund: {kredit.pruefgrund}\n\n"
                                       f"Ist der Kredit auffällig/hat sich verschlechtert? (Ja/Nein)")

    if kredit.kredit_status == 1:
        log_to_gui("  Prüfergebnis: Kredit bereits ausgefallen. Eskalation an Workout.")
        kredit.risikostufe = "Ausgefallen/Workout"
    elif entscheidung: # Ja, auffällig
        log_to_gui("  Prüfergebnis: AUFFÄLLIG/VERSCHLECHTERUNG (Manuelle Eingabe)!")
        log_to_gui("    -> Maßnahmen: Intensivbetreuung, Risikostufe hochgesetzt.")
        if kredit.risikostufe == "Mittleres Risiko": kredit.risikostufe = "Hohes Risiko"
        elif kredit.risikostufe == "Hohes Risiko": kredit.risikostufe = "Alarmstufe Rot"
        elif kredit.risikostufe == "Niedriges Risiko": kredit.risikostufe = "Mittleres Risiko" # Auch hier ggf. hochstufen
        kredit.naechste_pruefung_datum = heutiges_datum + datetime.timedelta(days=30) 
    else: # Nein, unauffällig
        log_to_gui("  Prüfergebnis: Unauffällig (Manuelle Eingabe).")
        if kredit.risikostufe == "Alarmstufe Rot": kredit.naechste_pruefung_datum = heutiges_datum + datetime.timedelta(days=30)
        elif kredit.risikostufe == "Hohes Risiko": kredit.naechste_pruefung_datum = heutiges_datum + datetime.timedelta(days=90)
        elif kredit.risikostufe == "Mittleres Risiko": kredit.naechste_pruefung_datum = heutiges_datum + datetime.timedelta(days=180)
        else: kredit.naechste_pruefung_datum = heutiges_datum + datetime.timedelta(days=365)
    
    log_to_gui(f"  Neuer Prüftermin: {kredit.naechste_pruefung_datum}, Neue Risikostufe: {kredit.risikostufe}")
    kredit.pruef_flag = False
    kredit.pruefgrund = ""

def berater_performance_pruefung_gui(portfolio, berater_liste):
    log_to_gui("\n--- Periodische Berater-Performance-Prüfung ---")
    # ... (Logik bleibt gleich, nur Ausgaben gehen an log_to_gui) ...
    for berater in berater_liste:
        berater_kredite = [k for k in portfolio if k.berater_id == berater]
        if not berater_kredite:
            log_to_gui(f"Berater {berater}: Keine Kredite im Portfolio.")
            continue

        total_kredite = len(berater_kredite)
        ausgefallene_kredite = sum(1 for k in berater_kredite if k.kredit_status == 1)
        markierte_kredite_anzahl = sum(1 for k in berater_kredite if ist_einkommen_markiert(k.person_einkommen) or ist_betrag_markiert(k.kredit_betrag))
        markierte_ausgefallene_kredite = sum(1 for k in berater_kredite if (ist_einkommen_markiert(k.person_einkommen) or ist_betrag_markiert(k.kredit_betrag)) and k.kredit_status == 1)

        gesamtausfallrate = (ausgefallene_kredite / total_kredite) * 100 if total_kredite > 0 else 0
        anteil_markiert = (markierte_kredite_anzahl / total_kredite) * 100 if total_kredite > 0 else 0
        ausfallrate_markiert = (markierte_ausgefallene_kredite / markierte_kredite_anzahl) * 100 if markierte_kredite_anzahl > 0 else 0

        log_to_gui(f"\nBerater: {berater}")
        log_to_gui(f"  Gesamtzahl Kredite: {total_kredite}")
        log_to_gui(f"  Gesamtausfallrate: {gesamtausfallrate:.2f}%")
        log_to_gui(f"  Anzahl markierter Kredite: {markierte_kredite_anzahl} ({anteil_markiert:.2f}%)")
        if markierte_kredite_anzahl > 0:
            log_to_gui(f"  Ausfallrate markierter Kredite: {ausfallrate_markiert:.2f}%")
        
        if anteil_markiert > 30 and ausfallrate_markiert > 50: # Beispiel Schwellwerte
            log_to_gui(f"  STATUS: AUFFÄLLIG! Hoher Anteil markierter Kredite mit hoher Ausfallrate.")
        elif gesamtausfallrate > 30:
             log_to_gui(f"  STATUS: AUFFÄLLIG! Hohe Gesamtausfallrate.")

# --- GUI Funktionen ---
def naechster_tag_simulieren():
    global aktuelles_datum_sim, kredit_portfolio, log_text_widget, current_sim_date_label

    aktuelles_datum_sim += datetime.timedelta(days=1)
    current_sim_date_label.config(text=f"Aktuelles simuliertes Datum: {aktuelles_datum_sim.strftime('%Y-%m-%d')}")
    
    zu_pruefende_kredite = taegliche_systempruefung_gui(kredit_portfolio, aktuelles_datum_sim)
    
    if zu_pruefende_kredite:
        log_to_gui(f"\n{len(zu_pruefende_kredite)} Kredit(e) zur manuellen Prüfung am {aktuelles_datum_sim}:")
        for kredit_obj in zu_pruefende_kredite:
            pruefung_durchfuehren_gui(kredit_obj, aktuelles_datum_sim, root) # root ist das Hauptfenster
    
    # Periodische Berater-Performance (z.B. jeden Montag)
    if aktuelles_datum_sim.weekday() == 0 : # Montag
        berater_performance_pruefung_gui(kredit_portfolio, berater_liste)

def starte_berater_pruefung_manuell():
    berater_performance_pruefung_gui(kredit_portfolio, berater_liste)


# --- GUI Aufbau ---
root = tk.Tk()
root.title("Kreditüberwachungs-Demo")
root.geometry("800x600")

# Label für aktuelles Datum
current_sim_date_label = tk.Label(root, text=f"Aktuelles simuliertes Datum: {aktuelles_datum_sim.strftime('%Y-%m-%d')}", pady=10)
current_sim_date_label.pack()

# Buttons
button_frame = tk.Frame(root)
button_frame.pack(pady=10)

next_day_button = tk.Button(button_frame, text="Nächster Tag simulieren", command=naechster_tag_simulieren)
next_day_button.pack(side=tk.LEFT, padx=5)

berater_button = tk.Button(button_frame, text="Berater-Performance prüfen", command=starte_berater_pruefung_manuell)
berater_button.pack(side=tk.LEFT, padx=5)

# Textbereich für Log
log_text_widget = scrolledtext.ScrolledText(root, wrap=tk.WORD, width=90, height=30)
log_text_widget.pack(padx=10, pady=10)
log_text_widget.config(state=tk.DISABLED) # Schreibgeschützt machen

# Initial einen Tag simulieren, um das Datum zu aktualisieren
naechster_tag_simulieren() 

root.mainloop()