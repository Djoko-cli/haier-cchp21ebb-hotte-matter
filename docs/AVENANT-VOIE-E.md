# Avenant « voie E » : reprogrammer la puce du panneau

**Date :** 07/12/2026. **Statut :** relu et **validé par l'utilisateur le
07/12/2026**. Il **prime** sur les passages de [SPEC-PRODUIT.md](SPEC-PRODUIT.md) qu'il
liste au §5, et il remplace l'avenant d'injection de l'étape 6
([RECONNAISSANCE.md](RECONNAISSANCE.md)).

**Sources :** [RECONNAISSANCE.md](RECONNAISSANCE.md), étapes 4 à 6 ;
[PROTOCOL.md](PROTOCOL.md) ; SPEC-PRODUIT.md §2.2, §4, §6, §9, §10, §12 ;
manuel du SC-Link v1.3 (relevé de l'étape 6). Convention de la spec :
**constaté** (mesuré ou lu dans une source citée) ou **supposé** (à vérifier ;
chaque supposé renvoie à une question du §8 ou à un essai du §7).

## 1. Décision

- **05/12/2026, l'utilisateur :** voie C écartée, **voie E retenue**, voie D en
  réserve (RECONNAISSANCE.md, étape 6).
- **Faits qui la fondent (constatés) :**
  - le panneau tient tout l'automate et pilote ses voyants, sans la carte (étape 4) ;
  - `D` va du panneau vers la carte seulement, la carte n'émet jamais (étape 5) ;
  - la seule puce du panneau, `IC1`, est une SinOne SC92F8371M (cœur 8051, 8 Ko
    de flash, tactile intégré, programmation par 2 fils `CLK` et `DIO`, sortie
    sur les pastilles `PRO`) ;
  - le panneau s'ouvre, sans colle ni résine (étape 6).
- **Ce qui ferme les autres voies :** A et B ne mettraient pas les voyants à jour
  (le panneau ne reçoit rien) ; C a été écartée par l'utilisateur ; D (refaire
  une carte de panneau) reste le repli si E échoue.
- **Achats :** SPEC-PRODUIT §6.9 (SC-Link et 5 puces chez LCSC, le reste sur
  AliExpress, commandes du 06/12).

## 2. Principe

```
        Maison ◄─── Matter sur Thread ───► MODULE (ESP32-C6, inchangé)
                                                │  ▲
                                     ordres ▼   │  │ état complet
                                                ▼  │  (liaison : §4)
   PANNEAU (notre programme dans IC1) ── trames de PROTOCOL.md sur D ──► CARTE (inchangée)
     touches, voyants, automate, compte des 15 min
```

- **Deux programmes.** Le panneau porte notre programme ; le module reste le
  pont vers Maison (la puce du panneau n'a ni radio ni mémoire pour Matter).
- **Le panneau est le seul maître de l'état.** Il applique les appuis et les
  ordres du module, allume ses voyants et envoie à la carte exactement les
  trames d'origine. La carte et ses réactions (relais, bips) ne changent pas.
- **Le module ne simule plus d'appuis.** Il envoie un **état voulu** (vitesse,
  lampe) ; le panneau y va directement, avec ses propres règles.
- **Réversible :** la puce d'origine est dessoudée et **gardée** ; la ressouder
  rend la hotte d'origine. Son programme ne peut pas être sauvegardé (chiffré,
  et SOC PRO51 ne lit pas une puce : constaté, manuel du SC-Link).

## 3. Ce que la personne perçoit : exigences du programme du panneau

Chaque exigence a sa mesure. Les valeurs de l'original se **relèvent avant de
dessouder** (§7, essai 2), sur le panneau d'origine.

| # | Exigence | Mesure |
|---|---|---|
| P1 | chaque touche réagit au doigt à travers la vitre, comme l'original | 20 appuis sur 20 par touche ; délai de l'appui à l'annonce sur `D` (sonde) au plus égal à celui de l'original, à 50 ms près |
| P2 | aucun appui fantôme | aucun appui non voulu pendant la semaine d'usage (SPEC-PRODUIT §9.6), vapeur et nettoyage de la vitre compris |
| P3 | le même comportement que l'original | chaque ligne de SPEC-PRODUIT §2.2 rejouée et identique, dont : vitesse refusée sans marche (ni trame ni bip), marche prolongée de 15 min avec ⏻ qui clignote à 1 Hz, fin qui éteint tout, lampe comprise |
| P4 | les mêmes voyants | mêmes voyants allumés dans chaque état, même cadence de clignotement ; courant de chaque LED à 10 % de l'original (relevé électrique des voyants) |
| P5 | les mêmes trames pour la carte | décodage de la sonde identique à PROTOCOL.md : durées dans les plages mesurées, état toutes les 500 ms, annonce puis état 9 ms après, annonce à la mise sous tension ; 0 écart sur une capture de chaque scénario de l'étape 5 |
| P6 | les ordres de Maison passent par le panneau | voyants et trames suivent un ordre du module en moins de 300 ms (supposé atteignable ; le §3.6 de la spec demande 3 à 5 s) |
| P7 | le doigt garde la main | un appui pendant l'application d'un ordre l'emporte ; l'état final est celui de l'appui |
| P9 | le bip des ordres de Maison se coupe et se rétablit à la volée depuis Home Assistant, si Q44 le permet | option active : 20 ordres sur 20 bipent ; option coupée : aucun bip sur 20 ordres, et la hotte suit chacun ; un appui au panneau bipe toujours ; le réglage survit à un redémarrage du module |
| P8 | un plantage ne fige pas la hotte | chien de garde de la puce (supposé présent, fiche à lire, Q47) : le panneau redémarre en moins de 2 s dans un état sûr (tout éteint, comme une coupure, SPEC-PRODUIT §2.2) |

**Le bip des ordres de Maison (Q45, tranchée par l'utilisateur le 07/12) :** un
ordre de Maison bipe comme un appui, **par défaut**, et une option logicielle le
coupe ou le rétablit à la volée. Faisabilité : la carte bipe à l'annonce
(« marche » depuis éteinte ne change pas la trame d'état et bipe quand même :
étape −1, PROTOCOL.md §4). L'option existe donc si la carte suit un changement
de la trame d'état **sans** annonce, et sans biper (Q44, essai 3) : le panneau
annonce l'ordre (bip) ou ne change que sa trame d'état (muet). Sinon, un ordre
bipe toujours. Le réglage vit dans le module (NVS), qui le joint à chaque ordre ;
un appui au panneau bipe toujours, comme l'original.

**Le réglage du bip, dans Home Assistant seulement (Q51, tranchée par
l'utilisateur le 07/12).** Comme la sensibilité d'un détecteur de présence, il
n'apparaît pas dans Maison. La hotte est appairée à Maison, puis partagée avec
Home Assistant en Matter, comme les autres appareils Matter de la maison de
l'utilisateur. Le module ajoute un endpoint **Mode Select** (constaté :
`esp_matter::endpoint::mode_select` existe dans la plateforme), d'attribut
`Description` « Bip des ordres », à deux modes, « Bip » et « Muet ». L'intégration
Matter de Home Assistant en fait un réglage : entité `select` de catégorie
configuration, nommée d'après `Description` (constaté le 07/12 dans
`homeassistant/components/matter/select.py`, branche `dev`). Maison ne connaît
pas ce type d'endpoint et ne devrait rien afficher (supposé : essai B17 du banc
Matter). Repli, si Maison affiche quelque chose : le même cluster Mode Select
ajouté à l'endpoint du ventilateur, au lieu d'un endpoint à part ; Home Assistant
le découvre par ses attributs, sans condition de type d'appareil (même source).

## 4. La liaison entre le module et le panneau (à trancher, Q43)

`CN3` n'a que trois fils (`−`, `D`, `+`), et `D` ne va que du panneau vers la
carte. Trois façons de faire parler le module au panneau :

| Liaison | Principe | Pour | Contre, inconnues |
|---|---|---|---|
| **L1 : `D` partagée** | le panneau relâche `D` entre ses trames (la carte la tient haute, constaté) ; le module parle dans les silences d'environ 447 ms, par l'étage d'écoute et d'injection déjà prévu ; le panneau répond de la même façon | trois fils ; traversée et étages du module inchangés ; aucun conducteur nouveau dans la hotte ; niveaux de 5 V tirés par la carte, donc pas d'adaptation de 3,3 V vers 5 V | la carte doit ignorer ces trames étrangères (Q46, essai 3) ; partage du temps sur `D` à régler dans notre programme |
| **L2 : connecteur `CN2`** | `CN2` (2 broches, marqué « LED », non équipé) mène peut-être à une broche d'`IC1` (Q43, essai 1) ; un câble à part du panneau au module | `D` reste à son seul usage d'origine | un câble de plus à travers la hotte (§6.7 de la spec : fil 105 °C, fixations, gaine) ; adaptation 3,3 V et 5 V ; `CN2` peut-être relié à autre chose |
| **L3 : un quatrième fil** | un conducteur ajouté le long du câble du panneau, vers une broche libre d'`IC1` | idem L2 | idem L2, et le câble du panneau à refaire ou à doubler |

**Recommandation : L1**, si l'essai 3 montre que la carte ignore les trames
étrangères. Sinon, L2 ou L3, d'après la carte des broches (essai 1). Le format
des trames de L1 (en-tête distinct de celui de PROTOCOL.md, somme de contrôle,
réponse du panneau) s'écrira au plan de la phase 7, après l'essai 3.

## 5. Effet sur SPEC-PRODUIT, section par section

| Section | Effet | Ce qui change |
|---|---|---|
| §0, §1.1, §1.2 | change | le module commande le panneau, qui reste maître des voyants ; le but et ce que fait le produit ne changent pas |
| §1.3 | change | la soudure **sur le panneau** devient permise (panneau sorti de la hotte, hotte débranchée, puce d'origine gardée) ; « rien de soudé sur la carte de la hotte » tient ; Home Assistant devient visé, pour le seul réglage du bip (la hotte lui est partagée en Matter) |
| §1.4 | tient | les cinq critères de sortie ; le critère 1 se mesure avec les exigences P1 à P7 |
| §2.2 | tient | c'est le comportement que notre programme reproduit (P3) |
| §2.5 | complété | par cet avenant |
| §3.1, §3.2, §3.4, §3.5 | tient | exposition dans Maison inchangée ; un endpoint Mode Select de plus, pour le bip, visible dans Home Assistant seulement (§3, B17) |
| §3.3 | change | un ordre devient un état voulu envoyé au panneau, plus une suite d'appuis |
| §3.6 | change | voyants d'accord par construction ; les délais (3 à 5 s) deviennent très larges (P6) |
| §3.7 | change | budget de latence à refaire, sans suites d'appuis |
| §4.1 | change | la couche 2 devient « liaison avec le panneau » |
| §4.2, §5.2 à §5.6 | change, se simplifie | plus de suites d'appuis ni de règle d'or côté module : l'automate tient l'état publié, envoie l'état voulu et attend la réponse du panneau ; la règle « jamais marche moteur tournant » passe dans le programme du panneau, qui n'a plus à simuler la touche |
| §4.3 | change | `PiloteA`, `PiloteB`, `PiloteC` remplacés par `PiloteE` (L1, L2 ou L3) ; garde-fous 1 à 5 gardés pour L1 (sortie basse au démarrage, drain ouvert, durées bornées, RMT, chien de garde), le 5 seul pour L2 et L3 ; garde-fous 6 et 7 passent au panneau |
| §4.4 à §4.6, §7, §8 | tient | couche Matter, compagnon, identité, surveillance ; un réglage de plus, le bip des ordres (P9, Q51) |
| §5.7, §5.9 | change, se simplifie | au démarrage, le module demande l'état au panneau ; « armée » et « prolongée » sont connues du panneau, qui les rapporte |
| §6.1, §6.5, §6.6, §6.7 | tient | radio, alimentation, boîtier, isolement ; §6.7 s'applique au câble de L2 ou L3 |
| §6.2 | change | GPIO1 : injection de L1, ou sortie de L2 et L3 ; réserve à réattribuer |
| §6.3 | tient pour L1 | traversée inchangée ; pour L2 et L3, un conducteur de plus, limité comme les autres (§6.7, règle 9) |
| §6.4 | tombe | la lecture annexe n'a plus d'objet : le panneau connaît tout l'état |
| §9.1, §9.2 | tient | le pilote simulé imite le panneau reprogrammé ; essai B17 ajouté : l'endpoint du bip absent de Maison (ni tuile ni message « non pris en charge »), présent en réglage dans Home Assistant, et son choix gardé après un redémarrage |
| §9.3, §9.4 | tient | |
| §9.5, §9.6 | change | la validation s'appuie sur P1 à P8 ; l'injection « 20 sur 20 » de l'étape 7 disparaît |
| §10 | change | le second plan devient la phase 7 de la feuille de route, découpée au §9 ci-dessous |
| §12 | complété | risques 21 à 26 (§8 ci-dessous) ; les risques 7, 8 et 11 baissent |
| §13 | complété | questions Q43 à Q51 |

## 6. Le nouveau chantier : le programme du panneau

- **Langage et outils :** C pour 8051, compilé sur le Mac par SDCC (supposé :
  les en-têtes de SinOne sont écrits pour Keil et seront à adapter, Q49) ; la
  logique pure (automate, trames, minuterie, liaison) testée sur le Mac, comme
  l'automate du module.
- **Flashage :** SOC PRO51 et le SC-Link, sous Windows seulement (constaté,
  manuel du SC-Link). D'abord la VM Windows du Mac ; si le SC-Link n'y marche
  pas (Windows ARM : un pilote x86 ne s'y charge pas, Q48), le MacBook Air
  de 2014 sous Windows 10.
- **Banc :** une SC92F8371 sur un adaptateur SOP-16 vers DIP-16, sur la
  breadboard, avec le SC-Link, des LED, une électrode d'essai, et la grosse C6
  noire dans le rôle du module. Le support à clapet sert à programmer des puces
  sans les souder.
- **Instruments gardés :** la sonde sur le boîtier de mesure, avec son étage
  d'injection soudé : elle décode les trames (P5) et imite le panneau pour
  l'essai 3.
- **Puce cible :** le panneau d'origine, puce d'origine dessoudée et gardée ; ou
  un panneau de rechange, s'il s'en trouve un (Q50).

## 6b. La puce d'après sa fiche (Q47, lue le 07/12)

Source : fiche SinOne SC92F8372/8371/8370, V0.5 (72 pages, en chinois), servie
par LCSC pour C221411 ; copie locale hors git (`.superpowers/fiches/`). Tout ce
qui suit est **constaté dans la fiche**, sauf mention.

| Broche (SOP-16) | Nom | Fonctions utiles ici |
|---|---|---|
| 1 | VDD | alimentation, 2,4 à 5,5 V |
| 2 | P1.0 | **CMOD**, condensateur externe du tactile |
| 3 | VSS | masse |
| 4 | P1.1 | RST (désactivable), INT01 |
| 5 | P1.2 | **tCK** (programmation), **RX** de l'UART, TK15, INT02 |
| 6 | P1.3 | **tDIO** (programmation), **TX** de l'UART, TK14, INT03 |
| 7, 8 | P1.4, P1.5 | TK13, TK12 |
| 9, 10, 11 | P2.6, P2.5, P2.4 | TK10, TK9, TK8 |
| 12, 13 | P2.1, P2.0 | TK7, TK6, INT25, INT24 |
| 14 | P0.5 | TK5, INT21 |
| 15, 16 | P0.1, P0.0 | TK1, TK0, PWM1, PWM0 |

- **Composants autour de la puce** (schéma d'application, p. 66) : 103 (10 nF)
  sur CMOD, 104 (100 nF) et 10 µF/16 V sur l'alimentation, 510 Ω en série
  devant chaque électrode, connecteur de programmation à 4 broches (VCC, CLK,
  DIO, GND ; sans doute les pastilles `PRO` du panneau, supposé, essai 1).
- **Seuils d'entrée** : haut à 0,7 VDD (3,5 V sous 5 V), 0,8 VDD (4 V) sur les
  entrées à trigger de Schmitt (RST, tCK, SCK). Un 3,3 V du C6 **n'est pas** un
  haut valable : L2 et L3 demandent une adaptation de niveau ; L1 non, `D`
  étant tirée à 5 V par la carte.
- **Modes des broches** : sortie push-pull forte (plus de 21 mA à l'état haut,
  plus de 50 mA à l'état bas) ou entrée, avec ou sans tirage haut. Pour L1, le
  panneau relâche `D` en passant sa broche en entrée.
- **Chien de garde** : horloge interne de 128 kHz, débordement réglable de
  3,94 à 500 ms ; P8 est tenable.
- **Options internes** (« Code Option », écrites au flashage) : chien de garde,
  horloge système 12, 6 ou 2 MHz (oscillateur interne à 1 %), broche RST
  désactivable, seuil de réinitialisation basse tension 4,3, 3,7, 2,9 ou
  2,3 V, mode EEPROM et IAP. 128 octets d'EEPROM.
- **Conséquence pour la liaison :** le panneau a besoin de 12 broches sur 14
  (5 touches, 5 LED, `D`, CMOD). Si les deux qui restent sont les broches 5 et 6
  de la programmation (supposé, essai 1), une **UART matérielle** est déjà sur
  les pastilles `PRO` : L2 et L3 deviennent « UART sur `PRO` », avec
  adaptation de niveau.

## 7. Essais avant le programme, dans l'ordre

1. **Carte des broches d'`IC1`**, panneau sorti, hotte débranchée, au
   multimètre : chaque broche vers `K1` à `K5`, `LED1` à `LED5`, `R1` (vers
   `D`), `PRO`, `CN2`, `E1`, `−` et `+`. Avec la fiche SC92F837X (brochage,
   condensateur du tactile, niveaux, options, chien de garde : Q47).
2. **Relevés de l'original, avant de dessouder :** délai de l'appui à l'annonce
   par touche (P1), courant de chaque LED (P4), cadence du clignotement, une
   capture de la sonde par scénario de l'étape 5 (référence de P5).
3. **Essai de la carte seule, la sonde à la place du panneau** (fiche du panneau
   retirée, sonde en injection par l'étage du boîtier, règles de sécurité de la
   reconnaissance, utilisateur présent) : la carte suit-elle une trame d'état
   sans annonce (Q44) ? bipe-t-elle ? ignore-t-elle une trame au format étranger
   (Q46, condition de L1) ? Les durées d'injection de l'ancien avenant
   (RECONNAISSANCE.md, étape 6) se fixent ici.
4. **Essai témoin du SC-Link :** SOC PRO51 voit le SC-Link (VM, sinon MacBook
   Air) ; une puce vierge dans le support à clapet reçoit un programme qui fait
   clignoter une LED, compilé par SDCC sur le Mac.

## 8. Risques et questions ajoutés

**Risques** (suite de SPEC-PRODUIT §12) :

| # | Risque | Gravité | Parade |
|---|---|---|---|
| 21 | notre tactile vaut moins que l'original : touches dures, ou appuis fantômes (vapeur, graisse, nettoyage) | élevée | relevés de l'original (essai 2), banc, réglages, semaine d'usage ; repli : puce d'origine ressoudée |
| 22 | outils de SinOne sous Windows seulement ; pilote absent sous Windows ARM | moyenne | MacBook Air sous Windows 10 |
| 23 | le dessoudage abîme les pastilles du panneau | moyenne | flux, tresse, chaleur courte ; panneau de rechange (Q50) |
| 24 | notre programme plante : panneau muet, carte qui bipe, plus de commande au panneau | moyenne | chien de garde de la puce (P8) ; tests sur le Mac ; banc d'endurance |
| 25 | (L1) la carte réagit à une trame qui ne vient pas du panneau | moyenne | essai 3 avant toute écriture de L1 ; format hors protocole ; sinon L2 ou L3 |
| 26 | réglages internes de la puce mal choisis (horloge, seuil de tension, chien de garde) | moyenne | options connues par la fiche (§6b) ; essai témoin sur puce vierge avant le panneau |

**Questions** (suite de SPEC-PRODUIT §13) :

| # | Question | Quand, comment |
|---|---|---|
| Q43 | quelle liaison, L1, L2 ou L3 ? | après les essais 1 et 3 ; décision de l'utilisateur sur proposition |
| Q44 | la carte suit-elle une trame d'état sans annonce ? | essai 3 |
| Q45 | un ordre de Maison bipe-t-il ? | **tranchée le 07/12** : oui par défaut, avec une option pour le couper à la volée (§3, P9), si Q44 le permet |
| Q46 | la carte ignore-t-elle une trame au format étranger ? | essai 3 |
| Q47 | brochage, condensateur du tactile, seuil d'entrée à 5 V, chien de garde, options de la SC92F8371 | **répondue le 07/12** par la fiche (§6b) ; reste à relever les broches réellement câblées sur le panneau (essai 1) |
| Q48 | le SC-Link marche-t-il dans la VM Windows ARM ? | essai 4 ; sinon MacBook Air |
| Q49 | SDCC compile-t-il avec les en-têtes de SinOne adaptés ? | essai 4 |
| Q50 | développer sur le panneau d'origine, ou sur un panneau de rechange ? | prix et disponibilité d'un panneau `AH60EC-SC` ; l'utilisateur |
| Q51 | où régler le bip des ordres : un interrupteur dans Maison (troisième endpoint : Siri, automatisations), ou un réglage du compagnon seulement ? | **tranchée le 07/12** : dans Home Assistant seulement, par un endpoint Mode Select que Maison n'affiche pas (§3) ; vérifié par B17 |

## 9. Feuille de route

La phase 7 de la [feuille de route](superpowers/specs/2026-11-04-feuille-de-route.md)
devient « voie E, matériel et pose », en plans successifs :

| Plan | Contenu |
|---|---|
| `phase-7a` | essais 1 à 4 du §7, fiche SC92F837X lue, Q43 tranchée |
| `phase-7b` | programme du panneau sur le banc : trames, voyants, automate, tactile (P3 à P5, P8) ; reprend de la phase 5 la comparaison à l'analyseur (ancienne étape 5b) et le versement anonymisé des captures de l'étape 5, références de P5 |
| `phase-7c` | liaison avec le module : `PiloteE`, automate du module simplifié, banc Matter avec le panneau du banc (P6, P7) |
| `phase-7d` | panneau d'origine reprogrammé, puce d'origine gardée ; P1 à P8 sur la hotte |
| `phase-7e` | alimentation et essai de 24 h, boîtier, pose, semaine d'usage (anciens points 6, 8 et 9 de SPEC-PRODUIT §10.1) ; reprend de la phase 5 la mesure radio M1, avant le dessin du boîtier |

La phase 5 s'arrête à l'étape 6 : l'étape 7 (injection) est remplacée par
l'essai 3 du §7.
