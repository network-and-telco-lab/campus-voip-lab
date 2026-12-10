#!/usr/bin/env bash
set -euo pipefail
LAB_NETWORK=192.168.56.0/24
while [[ $# -gt 0 ]]; do case "$1" in --lab-network) LAB_NETWORK="$2"; shift 2;; *) echo "Unknown option: $1" >&2; exit 2;; esac; done
[[ $EUID -eq 0 ]] || { echo 'Run with sudo.' >&2; exit 1; }
command -v asterisk >/dev/null || { echo 'Asterisk is not installed.' >&2; exit 1; }
install -d -m 0700 local
if [[ -e /etc/asterisk/pjsip.conf && ! -e local/backup-asterisk ]]; then
  install -d -m 0700 local/backup-asterisk
  cp -a /etc/asterisk/pjsip.conf /etc/asterisk/extensions.conf /etc/asterisk/voicemail.conf /etc/asterisk/rtp.conf local/backup-asterisk/ 2>/dev/null || true
fi
python3 scripts/render-config.py --lab-network "$LAB_NETWORK" --output local/rendered
install -m 0640 local/rendered/pjsip.conf /etc/asterisk/pjsip.conf
install -m 0640 configs/asterisk/extensions.conf /etc/asterisk/extensions.conf
install -m 0640 local/rendered/voicemail.conf /etc/asterisk/voicemail.conf
install -m 0640 configs/asterisk/rtp.conf /etc/asterisk/rtp.conf
asterisk -rx 'core show version' >/dev/null
asterisk -rx 'dialplan reload'
asterisk -rx 'pjsip reload'
echo 'Campus VoIP Lab installed. Existing configs were backed up under local/backup-asterisk when present.'

