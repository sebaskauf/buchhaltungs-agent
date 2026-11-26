# Buchhaltungs-Agent - Claude-Code-Agent

Er schreibt deine Angebote und Rechnungen **in deinem Stil** und begleitet deine
laufende Buchhaltung. Kein Werkzeug, das du bedienst, sondern jemand, der dein
Geschäft kennt.

Der Unterschied zu einer Vorlage: Eine Vorlage füllt Felder. Dieser Agent hat
deine echten Angebote gelesen und weiß, dass du duzt, dass du Leistungen als
Zeilen mit Anzahl vorne schreibst und dass unter jedes Angebot dein Satz zum
Nutzungsrecht gehört.

Aus dem Systeme-Modul der [SKAILE Academy](https://www.skool.com/skaile-academy).

## Was er macht, und was nicht

**Macht er:** Angebote und Rechnungen schreiben, Belege einordnen und ablegen,
die Umsatzsteuervoranmeldung aus deinen echten Zahlen vorbereiten und dich Feld
für Feld durchführen, Fristen im Blick behalten, dir sagen wer noch nicht bezahlt
hat.

**Macht er nicht:** verschicken, zahlen, beim Finanzamt abgeben. Er rechnet,
entwirft und prüft - abschicken bleibt deine Handlung. Und er ersetzt keinen
Steuerberater: Bei Bilanzierung, Gesellschaftsformen, Betriebsprüfung oder allem,
wo eine Fehlentscheidung teuer wird, sagt er dir das und ordnet ein, statt zu
entscheiden.

## Warum er nicht nach Vorlage klingt

Im Setup will er **zwei, drei echte Angebote und Rechnungen von dir sehen** -
keine Beschreibung davon. Daraus liest er aus: wie du aufbaust, wie du Leistungen
benennst, wie ausführlich du wirst, welche Textbausteine wiederkehren, wie du
anredest und wie du abschließt. Das landet mit Beispielsätzen in deinem Profil.

Für jedes weitere Angebot braucht er danach nur noch das, was den Einzelfall
ausmacht. Was fehlt, fragt er - er erfindet keine Zahl und keinen Preis.

## Er denkt mit, statt Regeln abzuarbeiten

Es steht bewusst fast kein Steuerwissen in seiner Anweisung. Das bringt das Modell
mit, und was den Ausschlag gibt, schlägt er nach, statt es aus dem Gedächtnis zu
behaupten. Drei Beispiele aus den Tests:

- **Kundin in Wien, Kleinunternehmerin.** Ihr gewohnter Paragraf-19-Hinweis wäre
  auf dieser Rechnung falsch gewesen - nicht die Kleinunternehmerregelung ist der
  Grund für die fehlende Steuer, sondern dass die Leistung in Deutschland gar
  nicht steuerbar ist. Er hat das erkannt und den richtigen Hinweis gesetzt.
- **Elektriker schreibt an einen Bauträger.** "Bauträger" klingt nach
  Steuerschuldumkehr, ist aber gerade der Fall, wo sie nicht greift. Er hat nicht
  geraten, sondern zwei Rechnungsvarianten geliefert plus die eine Frage, die
  entscheidet.
- **"Ich hab dieses Jahr fast 20.000 gemacht, muss ich was beachten?"** Statt zu
  beruhigen hat er hochgerechnet: Die Grenze fürs Folgejahr fällt Anfang November.

## Einrichten

Kopier den Inhalt von [SETUP-PROMPT.md](SETUP-PROMPT.md) in Claude Code. Der Agent
installiert sich und führt dich durch das Setup.

Von Hand geht es auch:

```
# Nur mit deinem Mitglieder-Zugang aus der SKAILE Academy (steht im Setup-Prompt):
mkdir -p ~/Documents/Projects/buchhaltungs-agent && cd ~/Documents/Projects/buchhaltungs-agent
curl -sSL -w "%{http_code}\n" -H "X-Skaile-Zugang: $(cat ~/.skaile/zugang)" -o paket.zip https://systeme.skaile.de/v1/buchhaltungs-agent.zip
tar -xf paket.zip --strip-components=1 && rm paket.zip
./install.sh
```

Liegt bei dir schon ein Agent namens `buchhaltung`, fragt das Script nach und
bietet dir einen anderen Namen an. Es überschreibt nie ungefragt.

## Das Setup

Das läuft **genau einmal** und dauert etwa eine halbe Stunde. Nimm dir die Zeit,
der Rest steht und fällt damit.

Zwei Dinge passieren gleichzeitig: Er fragt dich aus, **und er recherchiert
selbst.** Sobald du dein Buchhaltungstool nennst, findet er heraus, ob es eine
Schnittstelle hat, wo du dort Zugangsschlüssel erstellst und ob es einen fertigen
Anschluss für Claude gibt. Du musst dein Tool also nicht kennen.

Am Ende liegen drei Dateien in deinem Arbeitsordner:

| Datei | Inhalt |
|---|---|
| `PROFIL.md` | Wer du bist, deine steuerliche Lage, dein Rechnungs- und Angebotsstil |
| `DATENQUELLEN.md` | Wo deine Daten liegen und wie er drankommt |
| `FRISTEN.md` | Deine Termine mit Vorlauf |

Die gehören dir. Bei einem Update wird nur die Agent-Datei ersetzt, dein Profil
bleibt stehen. Gepflegt wird es trotzdem: Umsatzgrenzen werden gerissen, aus dem
Kleinunternehmer wird ein Regelbesteuerer - darauf achtet er weiter.

## Wenn dein Tool keine Anbindung hat

Kein Ausfall, nur eine andere Arbeitsteilung. Er übernimmt weiter Entwürfe,
Einordnung, Rechnen und Fristen. Im Setup klärt ihr, wie die Daten zu ihm kommen:
Export, Screenshot, gemeinsamer Ordner.

## Benutzen

```
Schreib mir ein Angebot für die Meier GmbH, zwei Tage Workshop.
Hier ist eine Rechnung von Adobe, bitte einordnen.
Was muss ich diesen Monat ans Finanzamt zahlen?
Welche Fristen habe ich im Oktober?
Wer hat noch nicht bezahlt?
```

## Grenzen

Er ist auf einem starken Modell getestet. Sein Ansatz - kein eingebautes
Steuerwissen, dafür nachschlagen und mitdenken - hängt daran, dass das Modell das
trägt. Auf einem schwächeren Modell verlierst du genau die Sicherheitsnetze aus
den Beispielen oben.

Und: Er ist so gut wie sein Setup. Wer das Interview in fünf Minuten abhakt,
bekommt einen Agenten, der ihn nicht kennt.

## Sicherheit

Dein Zugangsschlüssel steht in einer lokalen `.env`, die in `.gitignore` steht.
Sie verlässt deinen Rechner nicht. Bietet dein Tool Schlüssel mit abgestuften
Rechten, nimm den mit den wenigsten.

Dein Profil, deine Belege und deine Auswertungen bleiben lokal - `.gitignore`
hält sie aus jedem Repo heraus.
