# Setup-Prompt

Kopier den ganzen Block unter der Linie und füg ihn in Claude Code ein.

Starte Claude Code vorher am besten in dem Ordner, in dem deine Buchhaltung
liegen soll. Rechne mit einer halben Stunde. Der Agent stellt dir viele Fragen,
und genau davon lebt er später.

Halt zwei, drei **echte Angebote und Rechnungen** von dir bereit. Er will sie
lesen, nicht beschrieben bekommen.

---

Installiere mir den Buchhaltungs-Agenten aus diesem Repo und richte ihn auf MICH ein: https://github.com/sebaskauf/buchhaltungs-agent

Arbeite die Schritte der Reihe nach ab. Schlägt etwas fehl, zeig mir die genaue Fehlermeldung und was du brauchst, statt den Schritt als erledigt zu melden oder ihn zu überspringen.

SCHRITT 0 - VORAUSSETZUNGEN
Prüf still, ob `git` da ist und ob `~/.claude/agents/` existiert oder angelegt werden kann. Fehlt etwas, sag mir genau was und wie ich es nachhole. Ist alles da, sag das in einem Satz und mach weiter.

SCHRITT 1 - INSTALLIEREN
1. `git clone https://github.com/sebaskauf/buchhaltungs-agent.git ~/Documents/Projects/buchhaltungs-agent` (existiert der Ordner schon: dort `git pull` statt clone).
2. Führ `./install.sh` im Repo aus. Liegt bei mir schon ein Agent namens `buchhaltung`, fragt das Script nach - lies mir die Auswahl vor und lass MICH entscheiden. Überschreib nichts von dir aus.
3. Sag mir in einem Satz, dass der Agent installiert ist. **Ich muss Claude Code jetzt NICHT neu starten** - du liest die Agent-Datei gleich direkt und führst das Setup selbst durch. Der Neustart kommt erst ganz am Ende.

SCHRITT 2 - DAS SETUP-INTERVIEW
Lies `~/.claude/agents/buchhaltung.md` komplett, vor allem den Abschnitt "Das Setup", und führ ihn jetzt mit mir durch. Das läuft genau einmal, also gründlich statt schnell.

So will ich das:
- **Eine Frage nach der anderen.** Keine Fragenblöcke, keine Listen zum Abarbeiten.
- Sage ich "weiß nicht", erklär mir kurz worum es geht und gib mir zwei bis drei Möglichkeiten zur Auswahl.
- Erklär steuerliche Begriffe an einem Beispiel aus meinem Geschäft, nicht am Gesetzestext.
- Frag mich nicht, was mein Buchhaltungstool kann. Das recherchierst du selbst.

Das musst du am Ende von mir haben:
- Was ich beruflich mache, wen ich bediene, wie ich abrechne
- **Zwei, drei echte Angebote und Rechnungen von mir.** Frag danach und warte, bis ich sie dir gegeben habe. Lies sie aus, statt mich meinen Stil beschreiben zu lassen. Habe ich noch keine, sag mir das und bau die Vorlage mit mir zusammen.
- Meine steuerliche Lage, inklusive meiner Umsatzzahlen als Zahl
- Mein Buchhaltungstool und wie ihr euch verbinden könnt
- Wo meine Daten liegen und wie du an meine Zahlungen kommst

SCHRITT 3 - TOOL ANBINDEN
Sobald ich dir mein Tool genannt habe, recherchier selbst, was möglich ist: Gibt es eine öffentliche Schnittstelle? Wo erstellt man dort Zugangsschlüssel? Gibt es einen fertigen Anschluss für Claude? Geht Import und Export per CSV oder DATEV?

Dann führ mich Schritt für Schritt durch die Einrichtung, in genau meinem Tool. Nach jedem Schritt wartest du auf mich. Kennst du den Klickweg nicht sicher, sag das und such ihn mit mir zusammen, statt Menüpunkte zu erfinden.

Den Schlüssel legst du als `.env` in meinen Arbeitsordner und trägst `.env` in die `.gitignore` ein. Gib ihn nie im Klartext aus. Bietet mein Tool Schlüssel mit abgestuften Rechten, nimm den mit den wenigsten.

Erst wenn ein echter Lese-Aufruf durchgelaufen ist, gilt die Anbindung als eingerichtet. Geht keine Verbindung, ist das kein Ausfall: Sag mir offen was das bedeutet und klär mit mir, wie die Daten sonst zu dir kommen.

SCHRITT 4 - ABSCHLUSS
1. Schreib `PROFIL.md`, `DATENQUELLEN.md` und `FRISTEN.md` in meinen Arbeitsordner.
2. Sag mir in eigenen Worten, was wir ab jetzt zusammen machen: was du übernimmst, woran du mich erinnerst, was ich dir schicken muss und was ich weiterhin selbst tue. Kurz und konkret, keine Funktionsliste.
3. **Der Beweis:** Schreib mit mir ein echtes Angebot oder erfass einen echten Beleg, von Anfang bis Ende.
4. Zeig mir eine kurze Übersicht, was jetzt steht: Agent installiert, Profil geschrieben, Tool angebunden ja/nein, was noch offen ist.
5. Erst jetzt: Sag mir, dass ich Claude Code einmal neu starten soll. Danach rufe ich dich mit `buchhaltung` auf, oder ich sage einfach was ich brauche - "schreib mir ein Angebot für die Meier GmbH", "hier ist eine Rechnung von Adobe", "was muss ich diesen Monat zahlen".
