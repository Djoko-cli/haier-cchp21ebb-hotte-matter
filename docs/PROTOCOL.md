# Protocole de la ligne `D` (panneau → carte)

Décodé à l'étape 6 de la reconnaissance (05/12/2026), à partir des captures des
étapes 4 et 5 (sonde, `logs/2026-12-04-20*-etape4-*.jsonl` et
`logs/2026-12-05-1*.jsonl`, locales). **5 625 trames décodées, 5 625 sommes de
contrôle justes.** Ce qui reste supposé est marqué comme tel ; l'analyseur de
l'étape 5b doit confirmer la couche physique.

## 1. Qui parle

- **Un seul émetteur : le panneau.** La carte n'émet jamais rien : ni réponse, ni
  accusé, ni trame au démarrage, ni trame seule (étape 5, scénario `panneau-off` :
  90 s sans une trame).
- **La carte tient la ligne haute au repos**, panneau absent compris ; sans les
  trames du panneau, elle bipe toutes les 5 s.
- Pendant une trame, la ligne est tirée vers le bas avec force (étape 3c : 47 kΩ
  ne font baisser le haut que de 0,07 V) : sortie en push-pull probable
  (supposé, à confirmer en 5b).

## 2. Couche physique

| Élément | Valeur | Source |
|---|---|---|
| repos | haut (`+`, environ 5 V) | sonde (`etat.bus.repos`), étape 3b |
| unité de temps T | 750 µs | durées mesurées : impulsions 706 à 788 µs, moyenne 747 |
| en-tête | bas 9 ms (12 T), puis haut 4,5 ms (6 T) | bas : 8 985 à 9 016 µs, mesuré entre une annonce et la trame qui la suit (28 cas) ; haut : 4 475 à 4 501 µs |
| bit | une impulsion basse de 750 µs, puis un espace haut | |
| bit 0 | espace de 750 µs (1 T) | 710 à 792 µs |
| bit 1 | espace de 3 750 µs (5 T) | 3 708 à 3 785 µs |
| fin | une impulsion basse de 750 µs, puis retour au repos haut | |
| longueur | 32 bits, environ 53 ms en-tête compris (hors bas de 9 ms) | |

C'est un codage par **distance d'impulsion**, de la famille du protocole NEC des
télécommandes infrarouges (en-tête 9 ms + 4,5 ms), avec une unité de 750 µs et un
« 1 » de 5 T.

**Note sur la sonde.** Son seuil de silence est de 5 ms : le bas de 9 ms de
l'en-tête compte comme silence, et chaque réception commence au haut de 4,5 ms
(`niv0` haut, 66 durées). Une trame suivie de près par une autre (annonce puis
état) donne 67 durées : la 67e est le haut de 750 µs qui précède l'en-tête de la
trame suivante.

## 3. Contenu : quatre octets, bit de poids fort d'abord

| Octet | Rôle | Valeurs vues |
|---|---|---|
| 0 | drapeaux | `0x00` ; `0x01` annonce d'un appui ; `0x48` lampe allumée ; `0x49` lampe allumée et annonce |
| 1 | inconnu | toujours `0x00` |
| 2 | vitesse du moteur | `0x00` arrêt ; `0x02` V1 ; `0x03` V2 ; `0x04` V3 |
| 3 | somme de contrôle | (octet 0 + octet 1 + octet 2) modulo 256 |

- La lampe met **deux bits** à 1 dans l'octet 0 (`0x40` et `0x08`) : leur rôle
  séparé est inconnu.
- `0x01` dans l'octet 2 n'a jamais été vu : une « V0 », ou rien (supposé).
- **Pas de bit pour la marche, l'état « armée » ni la marche prolongée** : armée
  donne la même trame que éteinte, et une prolongation en V2 la même trame que V2.

## 4. Quand le panneau émet

- **Trame d'état toutes les 500 ms** (498 à 501 ms), en continu : lampe et vitesse.
- **À chaque appui accepté** : une **trame d'annonce** aussitôt (octet 0 avec
  `0x01`, et le nouvel état), puis une trame d'état 9 ms plus tard (son en-tête
  suit directement), puis la cadence de 500 ms reprend.
- **Appui refusé** (vitesse sans marche) : aucune trame.
- **« Marche »** (allumer, éteindre, ou lancer la prolongation moteur tournant) :
  une annonce sans changement de vitesse ni de lampe (`01 00 00 01`, ou avec la
  vitesse en cours pendant la prolongation).
- **Fin de la marche prolongée**, au bout de 14 min 59 s : une annonce
  (`01 00 00 01`), puis l'état « tout éteint ». Le panneau compte lui-même la durée.
- **Au branchement de la hotte** : une annonce, puis la cadence de 500 ms.

## 5. Exemples (octets 0 à 3)

| Situation | Trame d'état | Annonce à l'appui |
|---|---|---|
| éteinte, ou armée | `00 00 00 00` | « marche » : `01 00 00 01` |
| lampe allumée | `48 00 00 48` | `49 00 00 49` |
| V1 | `00 00 02 02` | `01 00 02 03` |
| V2 | `00 00 03 03` | `01 00 03 04` |
| V3 | `00 00 04 04` | `01 00 04 05` |
| lampe et V2 | `48 00 03 4B` | — |

## 6. Conséquences pour le produit

- **Lire l'état est facile et sûr** : la trame de 500 ms donne lampe et vitesse ;
  après un redémarrage du module, l'état se relit en une demi-seconde.
- **L'automate du module tient « armée » et « prolongée » lui-même**, d'après les
  annonces : elles ne passent pas dans la trame d'état.
- **Commander par `D` ne met pas à jour les voyants** : le panneau ne reçoit rien
  de la carte et garde son propre état. Que la carte obéisse ou non à une trame
  injectée (supposé : elle suit la trame d'état, qui reviendrait 500 ms plus tard
  avec l'état du panneau ; non vérifié, ce serait l'objet de l'étape 7), les
  voyants ne suivraient pas. C'est ce qui oriente le choix vers la voie C
  (étape 6, `RECONNAISSANCE.md`).

## 7. Méthode et limites

- Décodage : `.superpowers/etape5/decode.py` et le contrôle global de l'étape 6
  (local) ; `tools/analyse.py auto` retient à tort un UART à 2 400 bauds (0 erreur
  sur un signal presque carré) et rate la distance d'impulsion : à corriger dans
  l'outil (unité de 750 µs, « 1 » de 5 T, en-tête).
- À confirmer à l'étape 5b, à l'analyseur : le bas de 9 ms de l'en-tête vu en
  entier, la polarité, les fronts, et la force de la sortie du panneau.
