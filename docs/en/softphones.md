# Softphones

French: [softphones](../fr/softphones.md). The project does not claim a graphical client was validated on Windows, macOS, Linux, Android or iOS. Choose a maintained SIP client from its official source, set server `VM_IP`, user 1001/1002, matching authentication ID, generated password, UDP and port 5060. Disable trunks and external calling.

Confirm registration with `pjsip show contacts`, `pjsip show endpoint 1001` and Asterisk logs. “Answered” does not prove audio: both participants must speak in both directions and correlate the result with an RTP/Wireshark capture.

