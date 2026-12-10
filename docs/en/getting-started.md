# Getting started

French equivalent: [démarrage](../fr/getting-started.md). Requirements: Ubuntu Server 24.04 LTS VM, sudo access, a private/bridged interface, two SIP softphones and a second device for listening.

1. Give the VM a stable private address and verify `ping VM_IP` and `ssh user@VM_IP`. Keep SSH working before changing any firewall rule.
2. Clone the project and run `./scripts/preflight.sh`.
3. Install Asterisk with `sudo ./scripts/install-asterisk-source.sh`.
4. Install the lab with `sudo ./scripts/install-lab.sh --lab-network 192.168.56.0/24`.
5. Add announcements described in `docs/audio/README.md` with a verified licence.
6. Configure two softphones with server `VM_IP`, users `1001` and `1002`, UDP transport, port 5060 and the secrets in `local/credentials.env`.
7. Run `sudo asterisk -rx 'pjsip show contacts'`; two contacts must appear before calling.

Ports are SIP UDP 5060, RTP UDP 10000–10100 and SSH TCP 22, which must remain reachable. 6001 rings 1001, 1002 and 1003 in parallel. 6000 starts with 1 French / 2 English. 7000 opens the caller's voicemail.

See [installation](installation.md), [softphones](softphones.md) and [call scenarios](call-scenarios.md).


