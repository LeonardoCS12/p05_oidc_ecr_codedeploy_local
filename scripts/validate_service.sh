#!/bin/bash
set -euo pipefail
for i in $(seq 1 12); do
  if curl -fsS http://localhost:3000 > /dev/null; then
    echo "Servicio OK en localhost:3000"
    exit 0
  fi
  echo "Intento $i/12: esperando..."
  sleep 5
done
echo "El servicio no respondió en localhost:3000" >&2
exit 1
