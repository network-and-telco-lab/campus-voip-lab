# Étude technique

Consultée le 10 décembre 2026. La version de référence est Ubuntu Server 24.04 LTS avec Asterisk 22.12.0, branche LTS encore pleinement supportée selon le calendrier officiel. Le téléchargement est effectué depuis `downloads.asterisk.org` et vérifié par SHA-256.

## Décisions

- **Installation** : compilation explicite depuis la source officielle. Elle est plus longue qu’un paquet Ubuntu mais rend la version et les modules visibles ; la documentation Asterisk présente aussi les paquets comme une alternative. [Installation](https://docs.asterisk.org/Getting-Started/Installing-Asterisk/).
- **Signalisation** : PJSIP, jamais `chan_sip`. Un endpoint est associé à une auth, un AoR et un transport ; l’AoR porte les contacts enregistrés. [Relations PJSIP](https://docs.asterisk.org/Configuration/Channel-Drivers/SIP/Configuring-res_pjsip/PJSIP-Configuration-Sections-and-Relationships/).
- **Média** : UDP 5060 pour SIP et UDP 10000–10100 pour RTP, `direct_media=no` pour garder le média dans le PBX du laboratoire. Ce choix facilite l’observation, mais ne constitue pas une protection de production.
- **Codecs** : `ulaw` et `alaw`, simples à reproduire sur un petit réseau privé ; aucune qualité d’audio réelle n’est inférée de la configuration.

## Ce que fait le parcours

Le softphone envoie `REGISTER`, puis un `INVITE` pour un appel. Asterisk sélectionne le contexte `campus-internal`, applique le dialplan et renvoie des réponses SIP. Le SDP négocie les codecs et les ports RTP ; Wireshark ne reconnaît correctement RTP que si la signalisation/SDP est également capturée. [Guide Wireshark](https://www.wireshark.org/docs/wsug_html/).

PJSIP distingue mot de passe SIP et code de messagerie : le premier authentifie l’enregistrement, le second protège la boîte vocale. Les mots de passe sont générés localement et ignorés par Git. Aucun trunk, numéro public, AMI, ARI ou HTTP n’est nécessaire.

## Limites et points à vérifier

La topologie bridgée est la recommandation pédagogique ; un NAT peut réécrire les contacts et casser le RTP. Les options `rewrite_contact`, `force_rport`, `rtp_symmetric` aident certains cas mais ne remplacent pas un réseau adapté. Les annonces audio ne sont pas fournies : seules des transcriptions sont livrées jusqu’à ce qu’une ressource redistribuable soit choisie. Les enregistrements, appels bidirectionnels et captures restent à tester dans une VM Ubuntu.

Références détaillées : [references.md](../references.md). English equivalent: [technical-study.md](../en/technical-study.md).

