# Architecture

French: [architecture](../fr/architecture.md).

```mermaid
flowchart LR
  A[Softphone 1001] -->|SIP REGISTER/INVITE| B[Asterisk PJSIP]
  C[Softphone 1002] --> B
  B -->|RTP UDP 10000-10100| A
  B -->|RTP UDP 10000-10100| C
  B --> D[Dialplan contexts]
  D --> E[IVR / ring group / voicemail]
```

PBX means telephone exchange; SIP is signalling; RTP is media; a codec is an audio format; an extension identifies a client; the dialplan is the routing program; an IVR is a voice menu. `pjsip.conf` connects transport, endpoint, auth and AoR. `extensions.conf` routes calls. `voicemail.conf` defines mailboxes. `rtp.conf` bounds media ports.

| Element | Value |
|---|---|
| SIP | UDP 5060 |
| RTP | UDP 10000–10100 |
| SSH | TCP 22, preserve |
| extensions | 1001, 1002, 1003 |
| services | 6000 IVR, 6001 ring group, 7000 voicemail |

