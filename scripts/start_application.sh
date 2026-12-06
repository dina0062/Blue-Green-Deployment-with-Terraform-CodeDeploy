#!/usr/bin/env bash
set -euo pipefail

systemctl enable nginx
systemctl restart nginx
