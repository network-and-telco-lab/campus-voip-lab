# Installation and restore

French: [installation](../fr/installation.md). The source installation follows the official Asterisk procedure and checks the published SHA-256. It does not reset the firewall and refuses a different Ubuntu version.

`install-lab.sh` backs up existing files to `local/backup-asterisk`, generates distinct secrets, applies mode 0640 and reloads the dialplan/PJSIP. Transport changes require a full restart. Restore with `sudo ./scripts/restore-backup.sh`.

On a private network, a minimal policy permits UDP 5060 and 10000:10100 only from the lab CIDR while preserving SSH. The exact `ufw` rule depends on the VM policy; verify it before changing the firewall.

