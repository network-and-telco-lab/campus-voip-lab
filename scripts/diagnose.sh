#!/usr/bin/env bash
set -euo pipefail
echo '=== service ==='; systemctl --no-pager --full status asterisk || true
echo '=== version ==='; sudo asterisk -rx 'core show version'
echo '=== endpoints ==='; sudo asterisk -rx 'pjsip show endpoints'
echo '=== contacts ==='; sudo asterisk -rx 'pjsip show contacts'
echo '=== dialplan ==='; sudo asterisk -rx 'dialplan show campus-internal'
echo '=== RTP ==='; sudo asterisk -rx 'rtp show settings'
echo '=== SIP trace ==='; echo 'sudo asterisk -rvvv'; echo 'pjsip set logger on'; echo 'pjsip set logger off'

