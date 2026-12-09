#!/bin/bash
# Mette online per la prima volta il Calendario social di Natale (pagina protetta dalla password del team), per Martina.
set -e
cd "$(dirname "$0")"
git init -q -b main 2>/dev/null || true
git config http.postBuffer 524288000
git config http.version HTTP/1.1
git add -A
git commit -m "Calendario social di Natale 2026" >/dev/null 2>&1 || true
gh repo create niccolobsoul/bsoul-calendario-social-natale --public --source=. --remote=origin --push \
  --description "bSoul - Calendario social di Natale (accesso con password)"
gh api -X POST repos/niccolobsoul/bsoul-calendario-social-natale/pages \
  -f "source[branch]=main" -f "source[path]=/" --jq '.html_url'
echo "https://niccolobsoul.github.io/bsoul-calendario-social-natale/"
