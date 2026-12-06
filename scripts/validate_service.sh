#!/usr/bin/env bash
set -euo pipefail

for i in $(seq 1 15); do
  if curl -fsS http://127.0.0.1/ >/dev/null; then
    echo "Health check passed on attempt $i"
    exit 0
  fi
  sleep 2
done

echo "Health check failed"
exit 1
