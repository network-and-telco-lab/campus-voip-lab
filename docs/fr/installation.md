# Installation et restauration

English: [installation](../en/installation.md). L’installation source suit la procédure officielle Asterisk et vérifie la somme SHA-256. Elle ne réinitialise pas le pare-feu et refuse une version Ubuntu différente.

`install-lab.sh` sauvegarde les fichiers existants dans `local/backup-asterisk`, génère des secrets distincts, applique le mode 0640 et recharge le dialplan/PJSIP. Les changements de transport nécessitent un redémarrage complet. Pour revenir en arrière : `sudo ./scripts/restore-backup.sh`.

Sur un réseau privé, une règle minimale doit autoriser UDP 5060 et 10000:10100 depuis le CIDR du laboratoire, sans supprimer la règle SSH. La règle exacte dépend de la politique de la VM ; vérifier avec l’enseignant avant `ufw`.

