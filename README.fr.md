# Campus VoIP Lab

Campus VoIP Lab est un laboratoire pédagogique indépendant, fictif et open source consacré à la téléphonie IP avec Asterisk, PJSIP, SIP et RTP sur Ubuntu. Le projet n’est affilié à aucun établissement, opérateur ou fournisseur.

Documentation anglaise : [README.md](README.md) · [guide de démarrage](docs/fr/getting-started.md)

Le parcours de référence utilise Ubuntu Server 24.04 LTS et Asterisk 22.12.0. Il fournit les configurations PJSIP, le plan de numérotation, l’accueil vocal bilingue, le groupe d’appels, la messagerie, l’installation sauvegardée et réversible, les tests statiques et les exercices de dépannage.

```bash
git clone <url-du-depot> campus-voip-lab
cd campus-voip-lab
chmod +x scripts/*.sh
./scripts/preflight.sh
sudo ./scripts/install-asterisk-source.sh
sudo ./scripts/install-lab.sh --lab-network 192.168.56.0/24
sudo ./scripts/diagnose.sh
```

L’hôte actuel est macOS et ne contient pas Asterisk. Les fichiers sont donc livrés et vérifiés statiquement ici. Les enregistrements SIP, l’audio réel, les captures d’écran et les PCAP nécessitent une VM Ubuntu et deux clients SIP ; aucune preuve simulée n’est ajoutée.

Voir le [guide français](docs/fr/getting-started.md), le [guide anglais](docs/en/getting-started.md) et le [rapport de validation](docs/fr/validation-report.md).

