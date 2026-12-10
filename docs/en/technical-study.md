# Technical study

Consulted 10 December 2026. The reference environment is Ubuntu Server 24.04 LTS with Asterisk 22.12.0, an LTS branch listed as fully supported by the official lifecycle. The source tarball is downloaded from `downloads.asterisk.org` and checked with its published SHA-256 file.

## Decisions

- **Installation**: an explicit build from the official source. It is slower than an Ubuntu package but makes the selected version and modules visible; Asterisk documents packages as an alternative. [Installation overview](https://docs.asterisk.org/Getting-Started/Installing-Asterisk/).
- **Signalling**: PJSIP, never legacy `chan_sip`. An endpoint is associated with authentication, an AoR and a transport; the AoR carries registered contacts. [PJSIP relationships](https://docs.asterisk.org/Configuration/Channel-Drivers/SIP/Configuring-res_pjsip/PJSIP-Configuration-Sections-and-Relationships/).
- **Media**: UDP 5060 for SIP and UDP 10000–10100 for RTP, with `direct_media=no` so media stays observable through the PBX. This is a lab choice, not production security.
- **Codecs**: `ulaw` and `alaw`, easy to reproduce on a small private network; configuration alone never proves audio quality.

## What the path does

The softphone sends `REGISTER`, then an `INVITE`. Asterisk selects `campus-internal`, executes the dialplan and returns SIP responses. SDP negotiates codecs and RTP ports; Wireshark can reliably identify RTP when the SIP/SDP signalling is captured too. [Wireshark User's Guide](https://www.wireshark.org/docs/wsug_html/).

PJSIP credentials and voicemail PINs are different secrets. Credentials are generated locally and ignored by Git. No trunk, public number, AMI, ARI or HTTP service is needed.

## Limits and items to verify

Bridged networking is the primary teaching method; NAT may rewrite contacts and break RTP. `rewrite_contact`, `force_rport` and `rtp_symmetric` help in some cases but do not replace a suitable network. Audio announcements are not shipped: only transcripts are included until a redistributable resource is selected. Registration, bidirectional calls and captures still require an Ubuntu VM test.

Detailed references: [references.md](../references.md). French equivalent: [technical-study.md](../fr/technical-study.md).

