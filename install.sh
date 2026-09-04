#!/usr/bin/env bash
# Installiert den buchhaltung-Agenten nach ~/.claude/agents/.
# Eine bestehende Datei wird nie ohne Rückfrage überschrieben.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZIEL="${HOME}/.claude/agents"
QUELLE="${REPO}/agent/buchhaltung.md"
NAME="buchhaltung.md"

[ -f "$QUELLE" ] || { echo "FEHLER: $QUELLE fehlt."; exit 1; }
mkdir -p "$ZIEL"

if [ -f "${ZIEL}/${NAME}" ]; then
  echo "Es liegt schon ein Agent unter ${ZIEL}/${NAME}:"
  echo
  sed -n '1,6p' "${ZIEL}/${NAME}" | sed 's/^/  /' | cut -c1-160
  echo
  echo "Wenn das ein eigener Agent von dir ist, überschreib ihn nicht."
  echo "Du kannst diesen hier auch unter einem anderen Namen installieren."
  echo
  echo "  [u] überschreiben (vorher wird gesichert)"
  echo "  [a] anderen Namen wählen"
  echo "  [x] abbrechen"
  read -r -p "> " WAHL

  case "${WAHL:-x}" in
    u|U)
      BACKUP="${ZIEL}/${NAME}.bak-$(date +%Y%m%d-%H%M%S)"
      cp "${ZIEL}/${NAME}" "$BACKUP"
      echo "Gesichert: $BACKUP"
      ;;
    a|A)
      read -r -p "Neuer Name (ohne .md): " NEU
      [ -n "${NEU:-}" ] || { echo "Abgebrochen."; exit 1; }
      NAME="${NEU}.md"
      [ -f "${ZIEL}/${NAME}" ] && { echo "FEHLER: ${ZIEL}/${NAME} gibt es auch schon. Abgebrochen."; exit 1; }
      ;;
    *)
      echo "Abgebrochen. Es wurde nichts verändert."
      exit 0
      ;;
  esac
fi

cp "$QUELLE" "${ZIEL}/${NAME}"

# Beim Umbenennen muss auch das name-Feld mitziehen, sonst findet Claude den Agenten nicht.
if [ "$NAME" != "buchhaltung.md" ]; then
  BASIS="${NAME%.md}"
  perl -0pi -e "s/^name: buchhaltung$/name: ${BASIS}/m" "${ZIEL}/${NAME}"
  echo "Installiert als '${BASIS}': ${ZIEL}/${NAME}"
else
  echo "Installiert: ${ZIEL}/${NAME}"
fi

echo
echo "Starte Claude Code einmal neu, damit der Agent geladen wird."
