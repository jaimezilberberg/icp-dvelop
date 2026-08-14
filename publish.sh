#!/bin/bash
set -e
cd "$(dirname "$0")"

if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "Actualizacion panel SDR $(date '+%Y-%m-%d %H:%M')"
fi

git pull origin main --no-edit --quiet || true
git push origin main
echo "$(date '+%Y-%m-%d %H:%M:%S') - Sincronizado con GitHub."
