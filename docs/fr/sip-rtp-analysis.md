# Analyse SIP/RTP avec Wireshark

English: [SIP/RTP analysis](../en/sip-rtp-analysis.md). Capturez uniquement l’interface et le CIDR du laboratoire : enregistrement 1001, appel vers 1002, fin d’appel. Filtrez `sip || rtp`, repérez REGISTER/401/REGISTER, INVITE/100/180/200/ACK et BYE. Dans le SDP, notez le codec et les ports RTP. Utilisez Telephony → VoIP Calls, SIP Flows puis Telephony → RTP → RTP Streams ; le guide Wireshark rappelle que l’identification RTP dépend souvent de la signalisation SDP.

Ne versionnez pas un PCAP contenant des mots de passe, contacts ou audio personnel. Ici aucun PCAP réel n’est annoncé : il faudra le produire sur la VM et l’inspecter avant archivage.

