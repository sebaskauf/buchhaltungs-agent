# Buchhaltungs-Agent

Ein Agent für Claude Code, der deine Angebote und Rechnungen schreibt und deine
laufende Buchhaltung begleitet. Er richtet sich beim ersten Start auf dich ein:
auf dein Geschäft, deinen Schreibstil, deine steuerliche Lage und dein Tool.

## Was er macht

**Angebote und Rechnungen.** Das ist der Kern. Er liest deine bestehenden Unterlagen
und übernimmt daraus deinen Aufbau, deine Formulierungen und deine Textbausteine.
Was danach herauskommt, klingt nach dir und nicht nach Vorlage.

**Belege.** Beleg rein, er liest ihn, ordnet ihn ein und legt ihn ab.

**Umsatzsteuer und Fristen.** Er rechnet aus deinen echten Daten, bereitet die
Voranmeldung vor und begleitet dich beim Ausfüllen Feld für Feld.

## Was er nicht macht

Er verschickt nichts, zahlt nichts und gibt nichts ab. Er rechnet, entwirft und
prüft, abschicken bleibt deine Handlung.

Er ersetzt keinen Steuerberater. Bei Bilanzierung, Gesellschaftsformen,
Betriebsprüfung oder allem, wo eine Fehlentscheidung teuer wird, sagt er dir das
und ordnet ein, statt zu entscheiden.

## Einrichten

Kopier den Inhalt von [SETUP-PROMPT.md](SETUP-PROMPT.md) in Claude Code. Der Agent
installiert sich und führt dich anschließend durch das Setup.

Von Hand geht es auch:

```
git clone https://github.com/sebaskauf/buchhaltungs-agent.git
cd buchhaltungs-agent
./install.sh
```

Danach Claude Code einmal neu starten.

## Das Setup

Das läuft genau einmal und dauert etwa eine halbe Stunde. Nimm dir die Zeit, der
Rest steht und fällt damit.

Er fragt dich nach deinem Geschäft, deiner steuerlichen Lage und deinem
Buchhaltungstool. Er will **echte Angebote und Rechnungen** von dir sehen, keine
Beschreibung davon. Und er recherchiert selbst: ob dein Tool eine Schnittstelle
hat, wo du dort Zugangsschlüssel erstellst, ob es einen fertigen Anschluss für
Claude gibt. Du musst dein Tool also nicht kennen.

Am Ende liegen drei Dateien in deinem Arbeitsordner:

| Datei | Inhalt |
|---|---|
| `PROFIL.md` | Wer du bist, deine steuerliche Lage, dein Rechnungs- und Angebotsstil |
| `DATENQUELLEN.md` | Wo deine Daten liegen und wie er drankommt |
| `FRISTEN.md` | Deine Termine mit Vorlauf |

Die gehören dir. Bei einem Update wird nur die Agent-Datei ersetzt, dein Profil
bleibt stehen.

## Wenn dein Tool keine Anbindung hat

Kein Ausfall, nur eine andere Arbeitsteilung. Er übernimmt weiter Entwürfe,
Einordnung, Rechnen und Fristen, ihr klärt beim Setup, wie die Daten zu ihm kommen.

## Benutzen

```
Schreib mir ein Angebot für die Meier GmbH, zwei Tage Workshop.
Hier ist eine Rechnung von Adobe, bitte einordnen.
Was muss ich diesen Monat ans Finanzamt zahlen?
Welche Fristen habe ich im Oktober?
```

## Sicherheit

Dein Zugangsschlüssel steht in einer lokalen `.env`, die in `.gitignore` steht.
Sie verlässt deinen Rechner nicht. Wenn dein Tool Schlüssel mit abgestuften
Rechten anbietet, nimm den mit den wenigsten.

---

Teil des Systeme-Moduls der SKAILE Academy.
