# Softphones

English: [softphones](../en/softphones.md). Le projet ne prétend pas avoir validé une application graphique sur Windows, macOS, Linux, Android ou iOS. Choisissez un client SIP maintenu depuis sa source officielle, enregistrez le serveur `VM_IP`, l’utilisateur 1001/1002, l’identifiant d’authentification identique, le mot de passe généré, UDP et le port 5060. Désactivez les trunks et appels externes.

Le serveur prouve l’enregistrement avec `pjsip show contacts`, `pjsip show endpoint 1001` et les logs Asterisk. L’état “answered” ne prouve pas l’audio : chaque participant doit parler dans les deux directions et comparer avec une capture RTP/Wireshark.

