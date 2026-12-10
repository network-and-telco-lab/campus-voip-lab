# Troubleshooting

French: [dépannage](../fr/troubleshooting.md). Use `pjsip set logger on`, `pjsip show endpoints`, `pjsip show contacts`, `dialplan show campus-internal`, `rtp show settings`, then turn logging off. Enable each fault only in a copy of the configuration and restore it afterward.

| Fault | Symptom / clue | Fix |
|---|---|---|
| Wrong password | repeated 401, no contact | compare local secret; never brute-force |
| Endpoint missing | empty contact list | server, port, network and identity |
| Unknown number | `_X!`/invalid branch | check context and extension |
| Wrong context | registered but call rejected | `context=campus-internal`, reload |
| RTP blocked | answered call with no audio | ports 10000–10100, SDP, NAT, private firewall |

Never alter the SSH rule in this exercise. Restore with `sudo ./scripts/restore-backup.sh`.

