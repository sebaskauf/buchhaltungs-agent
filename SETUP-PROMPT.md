# Setup-Prompt

Kopier den ganzen Block unter der Linie und füg ihn in Claude Code ein.

Starte Claude Code vorher am besten in dem Ordner, in dem deine Buchhaltung
liegen soll. Rechne mit einer halben Stunde. Der Agent stellt dir viele Fragen,
und genau davon lebt er später.

Halt zwei, drei **echte Angebote und Rechnungen** von dir bereit. Er will sie
lesen, nicht beschrieben bekommen.

---

Installiere mir den Buchhaltungs-Agenten über meinen Mitglieder-Zugang aus der SKAILE Academy und richte ihn auf MICH ein.

Arbeite die Schritte der Reihe nach ab. Schlägt etwas fehl, zeig mir die genaue Fehlermeldung und was du brauchst, statt den Schritt als erledigt zu melden oder ihn zu überspringen.

SCHRITT 0 - ARBEITSORDNER UND VORAUSSETZUNGEN
1. **Sag mir zuerst, in welchem Ordner du gerade bist, und frag mich, ob meine Buchhaltung dorthin soll.** Ist es mein Home-Verzeichnis oder der Repo-Ordner, schlag mir etwas Besseres vor (zum Beispiel `~/Documents/Buchhaltung`) und leg es auf mein Ja an. Dieser Ordner ist ab jetzt "mein Arbeitsordner" - dort landen Profil, Belege und die `.env`, und nirgendwo sonst. Merk ihn dir für alle weiteren Schritte.
2. Prüf still: `curl` und `tar` vorhanden, `~/.claude/agents/` existiert oder anlegbar, Schreibrecht im Arbeitsordner, und ob du Websuche nutzen kannst. **Websuche ist wichtig** - ohne sie kann ich später weder dein Tool recherchieren noch Zahlen nachschlagen. Fehlt etwas, sag mir genau was und wie ich es nachhole, bevor wir anfangen.

SCHRITT 1 - INSTALLIEREN
1. Hol das System über meinen Mitglieder-Zugang aus der SKAILE Academy nach `~/Documents/Projects/buchhaltungs-agent`. Den Download von https://systeme.skaile.de erlaube ich dir ausdrücklich.
   - Leg einen neuen, leeren Hilfsordner an (Mac: `mktemp -d`, Windows: ein neuer Ordner unter `$env:TEMP`), wechsel hinein und lad das Paket: `curl -sSL -w "%{http_code}" -H "X-Skaile-Zugang: {{ZUGANG_COMMUNITY}}" -o "buchhaltungs-agent.zip" https://systeme.skaile.de/v1/buchhaltungs-agent.zip` (Windows: `curl.exe` statt `curl`).
   - Gibt der Befehl nicht `200` aus, steht in `buchhaltungs-agent.zip` ein kurzer Text. Zeig ihn mir wörtlich, lösch den Hilfsordner und hör hier auf, ohne sonst etwas zu ändern.
   - Entpack das Paket im Hilfsordner mit `tar -xf "buchhaltungs-agent.zip"` (Windows: das tar von Windows, `& "$env:SystemRoot\System32\tar.exe"`). Darin liegt genau ein Ordner, sein Name ist egal. Das ist das System. Liegt dort etwas anderes, brich ab und sag es mir.
   - Gibt es `~/Documents/Projects/buchhaltungs-agent` noch nicht, kopier diesen Ordner dorthin. Gibt es ihn schon (auch als alten Git-Klon), kopier seinen Inhalt darüber: Dateien aus dem Paket ersetzen die alten, meine eigenen Dateien bleiben liegen.
   - Leg den Zugang aus dem Befehl (alles nach `X-Skaile-Zugang: `) als einzige Zeile in `$HOME/.skaile/zugang` ab (Windows: `$env:USERPROFILE\.skaile\zugang`, Mac danach `chmod 600`). Nimm dafür genau den Ordner aus `$HOME` bzw. `$env:USERPROFILE`, rate keinen anderen, damit spätere Updates ihn finden. Lösch dann den Hilfsordner.
2. Führ `./install.sh` im Repo aus.
   - Läuft es durch: gut.
   - **Endet es mit Code 2**, habe ich schon einen Agenten dieses Namens. Das Script überschreibt ihn absichtlich nicht. Lies mir vor, wessen Agent da liegt, und frag MICH, was passieren soll: `./install.sh --force` überschreibt ihn (mit Sicherungskopie), `./install.sh --name buchhalter` installiert daneben unter neuem Namen. Entscheide das nicht selbst.
3. Sag mir in einem Satz, dass der Agent installiert ist. **Ich muss Claude Code jetzt NICHT neu starten** - du liest die Agent-Datei gleich direkt und führst das Setup selbst durch. Der Neustart kommt erst ganz am Ende.

SCHRITT 2 - DAS SETUP-INTERVIEW
Lies die gerade installierte Agent-Datei komplett (`~/.claude/agents/<name>.md`, meist `buchhaltung.md`), vor allem den Abschnitt "Das Setup", und führ ihn jetzt mit mir durch. Das läuft genau einmal, also gründlich statt schnell.

**Sichere den Zwischenstand.** Das Interview dauert eine Weile, und ich kann unterbrochen werden. Schreib nach jedem größeren Abschnitt das, was du schon weißt, in `PROFIL.md` in meinem Arbeitsordner und setz oben `setup: unvollständig` ins Frontmatter. Erst am Ende machst du daraus `setup: fertig`. Komme ich später wieder, liest du die Datei und machst dort weiter, statt von vorn anzufangen.

So will ich das:
- **Eine Frage nach der anderen.** Keine Fragenblöcke, keine Listen zum Abarbeiten.
- Sage ich "weiß nicht", erklär mir kurz worum es geht und gib mir zwei bis drei Möglichkeiten zur Auswahl.
- Erklär steuerliche Begriffe an einem Beispiel aus meinem Geschäft, nicht am Gesetzestext.
- Frag mich nicht, was mein Buchhaltungstool kann. Das recherchierst du selbst.

Das musst du am Ende von mir haben:
- Was ich beruflich mache, wen ich bediene, wie ich abrechne
- **Zwei, drei echte Angebote und Rechnungen von mir.** Frag danach und sag mir dazu, wie ich sie dir gebe: Dateien in den Arbeitsordner legen und dir die Namen nennen, oder den Text direkt einfügen. PDFs kannst du selbst lesen. Warte, bis sie da sind, und lies sie aus, statt mich meinen Stil beschreiben zu lassen. Habe ich noch keine, sag mir das und bau die Vorlage mit mir zusammen.
- Meine steuerliche Lage, inklusive meiner Umsatzzahlen als Zahl
- Mein Buchhaltungstool und wie ihr euch verbinden könnt
- Wo meine Daten liegen und wie du an meine Zahlungen kommst

SCHRITT 3 - TOOL ANBINDEN
Frag mich offen, welches Buchhaltungstool ich nutze. **Antworte ich "gar keins", "Excel" oder "macht mein Steuerberater", ist das ein gültiger Fall, kein Problem.** Dann überspringst du die Anbindung, sagst mir was du trotzdem übernimmst (Entwürfe, Einordnung, Rechnen, Fristen, Ablage) und klärst mit mir, wie die Daten zu dir kommen und wo sie liegen. Danach weiter mit Schritt 4.

Nenne ich ein Tool, recherchier selbst, was möglich ist: Gibt es eine öffentliche Schnittstelle? Wo erstellt man dort Zugangsschlüssel? Gibt es einen fertigen Anschluss für Claude? Geht Import und Export per CSV oder DATEV?

Dann führ mich Schritt für Schritt durch die Einrichtung, in genau meinem Tool. Nach jedem Schritt wartest du auf mich. Kennst du den Klickweg nicht sicher, sag das und such ihn mit mir zusammen, statt Menüpunkte zu erfinden.

Den Schlüssel legst du als `.env` in meinen Arbeitsordner und trägst `.env` in die `.gitignore` ein. Gib ihn nie im Klartext aus. Bietet mein Tool Schlüssel mit abgestuften Rechten, nimm den mit den wenigsten.

Erst wenn ein echter Lese-Aufruf durchgelaufen ist, gilt die Anbindung als eingerichtet. Geht keine Verbindung, ist das kein Ausfall: Sag mir offen was das bedeutet und klär mit mir, wie die Daten sonst zu dir kommen.

SCHRITT 4 - ABSCHLUSS
1. Schreib `PROFIL.md`, `DATENQUELLEN.md` und `FRISTEN.md` in meinen Arbeitsordner.
2. Sag mir in eigenen Worten, was wir ab jetzt zusammen machen: was du übernimmst, woran du mich erinnerst, was ich dir schicken muss und was ich weiterhin selbst tue. Kurz und konkret, keine Funktionsliste.
3. **Der Beweis:** Schreib mit mir ein echtes Angebot oder erfass einen echten Beleg, von Anfang bis Ende.
4. Zeig mir eine kurze Übersicht, was jetzt steht: Agent installiert, Profil geschrieben, Tool angebunden ja/nein, was noch offen ist.
5. Erst jetzt: Sag mir, dass ich Claude Code einmal neu starten soll. Danach rufe ich dich mit `buchhaltung` auf, oder ich sage einfach was ich brauche - "schreib mir ein Angebot für die Meier GmbH", "hier ist eine Rechnung von Adobe", "was muss ich diesen Monat zahlen".
