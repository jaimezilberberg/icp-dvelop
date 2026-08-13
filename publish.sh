#!/bin/bash
# Publica el panel SDR en GitHub si hubo cambios.
# Se ejecuta automaticamente todos los dias via launchd (com.dvelop.panelsdr.publish.plist).
set -e
cd "$(dirname "$0")"

if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "Actualizacion panel SDR $(date '+%Y-%m-%d %H:%M')"
  git push origin main
  echo "$(date '+%Y-%m-%d %H:%M:%S') - Push realizado correctamente."
else
  echo "$(date '+%Y-%m-%d %H:%M:%S') - Sin cambios, no se hizo push."
fi
