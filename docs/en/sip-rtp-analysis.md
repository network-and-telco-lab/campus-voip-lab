# SIP/RTP analysis with Wireshark

French: [analyse SIP/RTP](../fr/sip-rtp-analysis.md). Capture only the lab interface and CIDR: registration of 1001, a call to 1002, and hangup. Filter `sip || rtp`, then identify REGISTER/401/REGISTER, INVITE/100/180/200/ACK and BYE. In SDP, record the negotiated codec and RTP ports. Use Telephony → VoIP Calls, SIP Flows and Telephony → RTP → RTP Streams; Wireshark documents that RTP recognition commonly depends on captured SDP signalling.

Do not commit PCAPs containing passwords, contacts or personal audio. No real PCAP is claimed here; create one on the VM and inspect it before archiving.

