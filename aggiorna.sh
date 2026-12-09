#!/bin/bash
# Aggiorna il Calendario social di Natale online con la versione del vault.
set -e
cd "$(dirname "$0")"
C="/Users/niccolozampino/Desktop/CLAUDE/wiki/bsoul/progetti/Offerta Natale 2026/calendario_social_natale"
cp "$C/index.html" content.html; rsync -a "$C/img/" img/
git add -A; git commit -m "Aggiornamento calendario $(date '+%d/%m %H:%M')" || true
for i in 1 2 3; do git push origin main && break; sleep 5; done
