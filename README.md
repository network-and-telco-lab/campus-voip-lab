# Campus VoIP Lab

Campus VoIP Lab is an independent, fictional and open-source teaching laboratory for learning IP telephony with Asterisk, PJSIP, SIP and RTP on Ubuntu. It is not affiliated with a university, operator or vendor.

French documentation: [README.fr.md](README.fr.md) · [getting started](docs/fr/getting-started.md)

## What is included

- Asterisk 22.12.0 on Ubuntu Server 24.04 LTS as the reference environment.
- PJSIP endpoints 1001, 1002 and 1003, a bilingual IVR at 6000, a ring group at 6001 and voicemail at 7000.
- Idempotent installation, backup and restore scripts with generated local credentials.
- Configuration examples, static tests, troubleshooting exercises, Wireshark methodology and bilingual documentation.

The current host is macOS and has no Asterisk runtime. The repository is therefore delivered and statically tested here; live SIP registration, audio, screenshots and PCAP evidence remain explicitly marked as pending until an Ubuntu VM and two SIP clients are used.

## Quick start on Ubuntu 24.04

```bash
git clone <repository-url> campus-voip-lab
cd campus-voip-lab
chmod +x scripts/*.sh
./scripts/preflight.sh
sudo ./scripts/install-asterisk-source.sh
sudo ./scripts/install-lab.sh --lab-network 192.168.56.0/24
sudo ./scripts/diagnose.sh
```

The source installer follows the official Asterisk documentation and pins the 22.12.0 tarball and SHA-256. It does not enable a public trunk or external calling.

## Reference topology

```mermaid
flowchart LR
  P1[Softphone 1001] <-- SIP + RTP --> VM[Ubuntu 24.04 VM<br/>Asterisk 22.12.0]
  P2[Softphone 1002] <-- SIP + RTP --> VM
  P3[Optional 1003] <-- SIP + RTP --> VM
  VM --> D[Private lab network only]
```

## Project status

| Area | Status |
|---|---|
| Configurations and scripts | Delivered and statically checked |
| Live Asterisk service | Not run on this macOS host |
| Two-client registration and calls | Not realized |
| Audio and IVR announcements | Pending local audio pack generation |
| Public screenshots/PCAP | Not available; no fake evidence is included |

Read the [English getting started guide](docs/en/getting-started.md), the [French guide](docs/fr/getting-started.md), and the [validation report](docs/en/validation-report.md).

