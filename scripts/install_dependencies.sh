#!/usr/bin/env bash
set -euo pipefail

if command -v dnf >/dev/null 2>&1; then
  dnf install -y nginx curl
elif command -v yum >/dev/null 2>&1; then
  yum install -y nginx curl
else
  apt-get update -y && apt-get install -y nginx curl
fi
