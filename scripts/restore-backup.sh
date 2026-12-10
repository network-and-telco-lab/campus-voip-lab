#!/usr/bin/env bash
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo 'Run with sudo.' >&2; exit 1; }
[[ -d local/backup-asterisk ]] || { echo 'No local backup found.' >&2; exit 1; }
cp -a local/backup-asterisk/. /etc/asterisk/
asterisk -rx 'dialplan reload'
asterisk -rx 'pjsip reload'
echo 'Backup restored. Transport changes still require a full Asterisk restart.'

