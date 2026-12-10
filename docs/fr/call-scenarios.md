# Scénarios d’appel

English: [call scenarios](../en/call-scenarios.md).

| Numéro | Fonction |
|---|---|
| 1001 | Scolarité |
| 1002 | Support informatique |
| 1003 | Bibliothèque |
| 6000 | IVR : 1 français, 2 anglais ; puis 1/2/3, 9 répéter, 0 quitter |
| 6001 | Groupe parallèle 1001+1002+1003 |
| 7000 | Consultation de la messagerie de l’appelant |

Validez 1001→1002 et 1002→1001, occupé, indisponible et absence de réponse. Déposez un message après le délai, écoutez-le avec le code de messagerie, puis vérifiez qu’un mauvais code est refusé. Testez chaque langue, un chiffre invalide, trois invalides et une absence de saisie. Utilisez les commandes de [diagnostic](../en/troubleshooting.md).

