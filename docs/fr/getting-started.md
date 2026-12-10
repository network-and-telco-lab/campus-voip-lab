# Démarrage

English equivalent: [getting started](../en/getting-started.md). Prérequis : VM Ubuntu Server 24.04 LTS, accès sudo, une interface réseau privée/bridgée, deux softphones SIP et un autre appareil pour écouter.

## Parcours principal

1. Donnez à la VM une adresse privée stable et vérifiez depuis le poste : `ping VM_IP` puis `ssh user@VM_IP`. Ne touchez pas au pare-feu avant d’avoir confirmé SSH.
2. Clonez le projet et exécutez `./scripts/preflight.sh`.
3. Installez Asterisk : `sudo ./scripts/install-asterisk-source.sh`.
4. Installez le laboratoire : `sudo ./scripts/install-lab.sh --lab-network 192.168.56.0/24`.
5. Ajoutez les annonces de `docs/audio/README.md` avec une licence vérifiée.
6. Configurez deux softphones avec le même serveur `VM_IP`, utilisateurs `1001` et `1002`, transport UDP, port 5060, et les secrets de `local/credentials.env`.
7. Vérifiez `sudo asterisk -rx 'pjsip show contacts'`. Deux contacts doivent apparaître avant tout appel.

Ports : SIP UDP 5060, RTP UDP 10000–10100, SSH TCP 22 à conserver. Le groupe 6001 sonne 1001, 1002 et 1003 en parallèle. 6000 commence par le choix 1 français / 2 anglais. 7000 ouvre la messagerie de l’appelant.

Voir aussi [installation](installation.md), [softphones](softphones.md), [scénarios](call-scenarios.md).


