# Exercices et guide enseignant

English: [exercises](../en/exercises.md). Prérequis : commandes Linux, bases IP, une VM et deux clients SIP. Déroulé conseillé : 20 min réseau, 30 min installation, 30 min enregistrement/appels, 30 min IVR/messagerie, 30 min Wireshark et dépannage.

1. Ajouter une extension 1004 : Piste, dupliquer endpoint/auth/AoR et dialplan sans réutiliser un secret.
2. Ajouter une branche IVR : Piste, limiter le contexte et tester invalidité/timeout.
3. Modifier la stratégie du groupe : Piste, expliquer série/parallèle et vérifier les absences.
4. Reproduire une mauvaise transition de contexte puis la corriger avec le logger.
5. Écrire un adaptateur pour un autre fournisseur SIP sans ouvrir de destination externe.

Chaque exercice doit être vérifié par une commande Asterisk et un scénario d’appel, pas seulement par la présence d’un fichier.

