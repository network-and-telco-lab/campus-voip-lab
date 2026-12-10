# Dépannage

English: [troubleshooting](../en/troubleshooting.md). Utilisez `pjsip set logger on`, `pjsip show endpoints`, `pjsip show contacts`, `dialplan show campus-internal`, `rtp show settings` puis désactivez le logger. Les pannes sont activées explicitement dans une copie de configuration et restaurées ensuite.

| Panne | Symptôme / indice | Correction |
|---|---|---|
| Mauvais mot de passe | 401 répétés, aucun contact | comparer le secret local, ne pas brute-forcer |
| Endpoint absent | contact vide | serveur, port, réseau et identité |
| Numéro inexistant | branche `_X!`/`invalid` | vérifier contexte et extension |
| Mauvais contexte | appel refusé alors que contact présent | `context=campus-internal`, reload |
| RTP bloqué | appel répondu sans audio | ports 10000–10100, SDP, NAT, pare-feu privé |

Ne modifiez jamais la règle SSH dans cet exercice. La restauration est `sudo ./scripts/restore-backup.sh`.

