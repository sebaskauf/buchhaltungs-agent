# Setup-Prompt

Diesen Prompt komplett kopieren und in Claude Code einfügen. Starte Claude Code
vorher am besten in dem Ordner, in dem deine Buchhaltung liegen soll.

---

Installiere mir den Buchhaltungs-Agenten aus diesem Repo und richte ihn auf MICH
ein: https://github.com/sebaskauf/buchhaltungs-agent

SCHRITT 1 - INSTALLIEREN
1. `git clone https://github.com/sebaskauf/buchhaltungs-agent.git ~/Documents/Projects/buchhaltungs-agent` (falls der Ordner schon existiert: dort `git pull` statt clone).
2. Führ `./install.sh` im Repo aus. Das Script kopiert die Agent-Definition nach `~/.claude/agents/` und sichert eine bestehende Version vorher mit Zeitstempel.
3. Sag mir, dass ich Claude Code einmal neu starten muss, damit der Agent geladen wird. Warte, bis ich zurück bin.

SCHRITT 2 - DAS SETUP-INTERVIEW
Starte den `buchhaltung`-Agenten und lass ihn sein Setup mit mir durchlaufen. Es
läuft genau einmal, also gründlich statt schnell.

Wichtig für den Ablauf:
- **Eine Frage nach der anderen.** Keine Fragenblöcke, keine Listen zum Abarbeiten.
- Wenn ich "weiß nicht" sage, erklär mir kurz worum es geht und gib mir zwei bis drei Möglichkeiten zur Auswahl.
- Erklär steuerliche Begriffe an einem Beispiel aus meinem Geschäft, nicht am Gesetzestext.
- Frag mich nicht, was mein Buchhaltungstool kann. Das recherchierst du selbst.

Diese Dinge musst du am Ende von mir haben:
- Was ich beruflich mache, wen ich bediene, wie ich abrechne
- **Zwei, drei echte Angebote und Rechnungen von mir.** Frag danach und warte, bis ich sie dir gegeben habe. Lies sie aus, statt mich meinen Stil beschreiben zu lassen. Wenn ich noch keine habe, sag mir das und bau die Vorlage mit mir zusammen.
- Meine steuerliche Lage, inklusive meiner Umsatzzahlen als Zahl
- Mein Buchhaltungstool und wie ihr euch verbinden könnt
- Wo meine Daten liegen und wie du an meine Zahlungen kommst

SCHRITT 3 - TOOL ANBINDEN
Sobald ich dir mein Tool genannt habe, recherchier selbst, was möglich ist: Gibt
es eine öffentliche Schnittstelle? Wo erstellt man dort Zugangsschlüssel? Gibt es
einen fertigen Anschluss für Claude? Geht Import und Export per CSV oder DATEV?

Dann führ mich Schritt für Schritt durch die Einrichtung, in genau meinem Tool.
Nach jedem Schritt wartest du auf mich. Wenn du den Klickweg nicht sicher kennst,
sag das und such ihn mit mir zusammen, statt Menüpunkte zu erfinden.

Den Schlüssel legst du als `.env` in meinen Arbeitsordner und trägst `.env` in die
`.gitignore` ein. Gib ihn nie im Klartext aus. Wenn mein Tool Schlüssel mit
abgestuften Rechten anbietet, nimm den mit den wenigsten.

Erst wenn ein echter Lese-Aufruf durchgelaufen ist, gilt die Anbindung als
eingerichtet. Wenn keine Verbindung möglich ist, sag mir offen was das bedeutet
und klärt mit mir, wie die Daten sonst zu dir kommen.

SCHRITT 4 - ABSCHLUSS
Schreib `PROFIL.md`, `DATENQUELLEN.md` und `FRISTEN.md` in meinen Arbeitsordner.

Dann sag mir in eigenen Worten, was wir ab jetzt zusammen machen: was du
übernimmst, woran du mich erinnerst, was ich dir schicken muss und was ich
weiterhin selbst tue.

Und zum Schluss ein Beweis, dass es läuft: Schreib mit mir ein echtes Angebot
oder erfass einen echten Beleg, von Anfang bis Ende.
