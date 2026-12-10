#!/usr/bin/env bash
set -euo pipefail
required=(bash curl tar sha256sum sed awk systemctl)
for cmd in "${required[@]}"; do command -v "$cmd" >/dev/null || { echo "Missing command: $cmd" >&2; exit 1; }; done
source /etc/os-release
if [[ "${ID:-}" != ubuntu || "${VERSION_ID:-}" != 24.04 ]]; then
  echo "Expected Ubuntu 24.04 LTS; detected ${PRETTY_NAME:-unknown}. Aborting." >&2; exit 2
fi
echo "Preflight OK: $PRETTY_NAME"

