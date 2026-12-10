# Architecture

English: [architecture](../en/architecture.md).

```mermaid
flowchart LR
  A[Softphone 1001] -->|SIP REGISTER/INVITE| B[Asterisk PJSIP]
  C[Softphone 1002] --> B
  B -->|RTP UDP 10000-10100| A
  B -->|RTP UDP 10000-10100| C
  B --> D[Dialplan contexts]
  D --> E[IVR / ring group / voicemail]
```

PBX = standard téléphonique ; SIP = signalisation ; RTP = média ; codec = format audio ; extension = identifiant d’un client ; dialplan = règles de routage ; IVR = menu vocal. `pjsip.conf` relie transport, endpoint, auth et AoR. `extensions.conf` décide des destinations. `voicemail.conf` stocke les boîtes. `rtp.conf` borne les ports médias.

| Élément | Valeur |
|---|---|
| SIP | UDP 5060 |
| RTP | UDP 10000–10100 |
| SSH | TCP 22, préserver |
| extensions | 1001, 1002, 1003 |
| services | 6000 IVR, 6001 groupe, 7000 messagerie |

