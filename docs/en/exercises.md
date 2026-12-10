# Exercises and teacher guide

French: [exercices](../fr/exercises.md). Prerequisites are Linux commands, basic IP, one VM and two SIP clients. Suggested workshop: 20 min networking, 30 min installation, 30 min registration/calls, 30 min IVR/voicemail, 30 min Wireshark and troubleshooting.

1. Add extension 1004: duplicate endpoint/auth/AoR and dialplan, but generate a new secret.
2. Add an IVR branch: limit the context and test invalid input and timeout.
3. Change the ring strategy: explain serial versus parallel ringing and verify absence.
4. Reproduce a wrong context transition and fix it using the logger.
5. Write an adapter for another SIP provider without adding external destinations.

Every exercise must be checked with an Asterisk command and a call scenario, not merely by file presence.

