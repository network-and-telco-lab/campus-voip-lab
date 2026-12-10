# Official references / Références officielles

Consulted 2026-12-10 (Africa/Douala). URLs are precise and were checked before implementation.

| Source | URL | Covered topic |
|---|---|---|
| Asterisk versions | https://docs.asterisk.org/About-the-Project/Asterisk-Versions/ | LTS lifecycle; 22.x is supported through 2029-10-16 |
| Asterisk downloads | https://www.asterisk.org/downloads/asterisk/all-asterisk-versions/ | supported releases; 22.12.0 selected |
| Install overview | https://docs.asterisk.org/Getting-Started/Installing-Asterisk/ | package/source trade-off |
| Source installation | https://docs.asterisk.org/Getting-Started/Installing-Asterisk/Installing-Asterisk-From-Source/ | official build sequence |
| What to download | https://docs.asterisk.org/Getting-Started/Installing-Asterisk/Installing-Asterisk-From-Source/What-to-Download/ | official tarballs and LTS recommendation |
| PJSIP relationships | https://docs.asterisk.org/Configuration/Channel-Drivers/SIP/Configuring-res_pjsip/PJSIP-Configuration-Sections-and-Relationships/ | endpoint, auth, AoR, transport |
| PJSIP reference | https://docs.asterisk.org/Asterisk_22_Documentation/API_Documentation/Module_Configuration/res_pjsip/ | endpoint and transport behaviour |
| PJSIP authentication | https://docs.asterisk.org/Configuration/Channel-Drivers/SIP/Configuring-res_pjsip/PJSIP-Authentication/ | digest authentication |
| Ubuntu 24.04 notes | https://documentation.ubuntu.com/release-notes/24.04/ | selected LTS and caveats |
| Ubuntu packages | https://packages.ubuntu.com/noble/ | package archive; not the primary Asterisk route here |
| Ubuntu firewall | https://documentation.ubuntu.com/security/security-features/network/firewall/ | Netfilter/ufw context |
| Wireshark User's Guide | https://www.wireshark.org/docs/wsug_html/ | SIP flows and RTP analysis |
| SIPp reference | https://sipp.sourceforge.net/doc/reference.pdf | optional SIP signalling tests; not used as audio proof |
| Asterisk source | https://github.com/asterisk/asterisk | upstream source and history |

The project choice is Ubuntu 24.04 LTS plus the official Asterisk 22.12.0 tarball, verified by the SHA-256 file published beside it. Package versions may vary by Ubuntu archive snapshot, so they are not used as the pinned runtime.

