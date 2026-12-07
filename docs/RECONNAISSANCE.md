# Journal de la reconnaissance

Journal du sous-projet 1 (déroulé : §6 de
[SPEC-RECONNAISSANCE.md](SPEC-RECONNAISSANCE.md)). Chaque étape consigne ce
qu'elle a relevé : date, conditions, mesures, photos et décision. **On ne passe à
l'étape suivante que si son critère de sortie est rempli.**

Règles de sécurité : [SECURITE.md](SECURITE.md). Montage, points de test et
valeurs : [WIRING.md](WIRING.md).

**Comment remplir :**
- une ligne par mesure ; « Relevé » : la valeur lue, avec son unité ;
  « Décision » : la suite, ou **ARRÊT** (on ne raccorde rien, on ne met pas sous
  tension, on revient à la conception) ;
- les pinces se posent et se déplacent hotte débranchée (règle 4) ;
- photos dans `docs/photos/`, nom proposé `etapeN-sujet.jpg`, sans métadonnées
  EXIF ;
- ce journal est versé dans un **dépôt public** : ni SSID, ni mot de passe, ni
  clé, ni adresse, ni numéro de série.

## Installation et instruments

| Élément | Relevé |
|---|---|
| Hotte | Haier CCHP21EBB, fabrication 06/2024 |
| Prise et différentiel 30 mA (repère au tableau électrique) | prise de la cuisine, disjoncteur « PC cuisine » ; interrupteur différentiel 30 mA **type A**, 40 A, rangée du haut du tableau (avec plaque de cuisson, lave-linge, volet roulant) : relevé et confirmé par le test de la règle 2 le 04/12/2026 |
| Multimètre : modèle ; calibre ohmmètre le plus élevé ; fréquence et rapport cyclique ? | |
| Batterie USB : modèle ; essai de 30 min, sonde en Wi-Fi, sans coupure (date, résultat) | Anker Prime Power Bank 250 W (99,54 Wh) ; 09/11/2026, 30 min avec le motif `krona`, un seul boot, aucun trou de plus de 0,3 s : OK ([BANC.md §7](BANC.md)) |
| Analyseur FX2 : reçu le ; version de PulseView | clone « Saleae » 24 MHz 8 voies (FX2, AliExpress), commandé le 27/09/2026 ; reçu le ____ ; PulseView ____ (pilote `fx2lafw` ; **pas** le logiciel Saleae Logic 2, qui refuse les clones) |
| Oscilloscope, optionnel (niveaux bas chiffrés aux étapes 5b et 7) : modèle, ou « aucun » | aucun : niveau bas jugé fonctionnellement (choix de l'utilisateur, 27/09) |
| Firmware de la sonde (`fw` de `hello`) | `0.1.0-8edfb6a` (banc 21, 10/11/2026) ; à relever de nouveau à l'étape 5 |
| Couleurs du câble de sortie : fil 1 `−`, fil 2 `+`, fil 3 `D_panneau`, fil 4 `D_carte` | 03/12 : noir `−`, rouge `+`, **blanc** `D_panneau` (très clair, presque gris), marron `D_carte`, en UL1007 22 AWG ; prévu le 27/09 avec du blanc, comme le câble d'origine du panneau (noir `−`, blanc `D`, rouge `+`) |
| `R_be` de l'étage d'écoute (100k par défaut ; changements notés à l'étape 5b) | |
| Carte de la sonde : modèle (le produit prévoit la SuperMini violette, antenne céramique) | |
| Point d'accès Wi-Fi pour M1 : pièce, distance à la hotte, canal 2,4 GHz (ni SSID ni adresse : dépôt public) | |
| Routeurs de bordure Thread : modèles, distance à la hotte | dans la même pièce, à moins de 5 m (l'utilisateur, 28/09) ; modèles : ____ |

## Tests du différentiel (règle 2)

Avant la première mise sous tension de chaque montage, juste avant de le poser,
hotte dans son état précédent, déjà contrôlé : hotte branchée, lumière allumée,
bouton T. **La lumière doit s'éteindre**, sinon **ARRÊT**. Réarmer, puis
débrancher pour poser le montage.

| Date | Avant quel montage | Lumière éteinte par T ? | Décision |
|---|---|---|---|
| 04/12/2026 | adaptateur (première mise sous tension : étape 2c) | oui | conforme : la hotte est derrière le différentiel 30 mA type A de la rangée du haut ; réarmé, hotte débranchée pour la pose |
| 04/12/2026 | fuite en charge (étape 3a) | oui (annoncé par l'utilisateur) | conforme |
| | sonde (étape 5) | | |
| | analyseur (étape 5b) | | |
| | étage d'injection (étape 7) | | |

## Journal des anomalies (règle 12)

Anomalie : déclenchement du différentiel ou du disjoncteur, odeur, fumée,
claquements de relais répétés, bip continu, panneau mort, fil chaud. On
débranche ; on ne réarme et on ne rebranche qu'une fois la cause comprise et
notée ici.

| Date, heure | Étape | Ce qui était branché ; ce qu'on a vu, entendu, senti | Cause comprise | Reprise (date) |
|---|---|---|---|---|
| | | | | |

## Étape −1 : observation d'usage

**Date :** 27/09/2026, vidéo de l'utilisateur `IMG_9091.MOV` (35 s, 19 h 43), analysée image par image (toutes les 0,5 s, puis toutes les 0,1 s pour le clignotement) et au spectrogramme pour les bips et le bruit du moteur. La vidéo n'est pas versée dans le dépôt (58 Mo) ; les états du panneau sont dans [photos/panneau-etats.jpg](photos/panneau-etats.jpg).

**Conditions :** hotte en usage normal, fermée ; aucun outil.

**Disposition du panneau**, de gauche à droite : **vitesse 3** (ventilateur à 5-6 pales), **vitesse 2** (4 pales), **vitesse 1** (3 pales), **lumière** (soleil), **marche** (⏻). L'ordre des vitesses est confirmé par le bruit du moteur (bande 100-1 500 Hz, en régime) : environ −39 dBFS en V1 (après 2 s d'accélération), −33 en V2, −29 en V3.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | depuis la veille, un appui sur une vitesse sans passer par « marche » | — | rien, un bip, ou un démarrage | **rien, et pas de bip** (réponses de l'utilisateur, 27/09) : une vitesse n'agit que si « marche » a été appuyée avant | une vitesse injectée depuis l'arrêt devra être précédée de « marche » (séquence de l'avenant). Sans bip, deux lectures restent possibles : le panneau n'envoie rien (il garde l'état « marche »), ou la carte reçoit la touche et l'ignore sans bip. La capture de l'étape 5 tranchera : une trame apparaît-elle sur `D` pour une vitesse appuyée sans marche ? |
| 2 | la lumière s'allume-t-elle sans « marche » ? | — | oui ou non | **oui** : à 16,7 s, lumière allumée voyant ⏻ éteint ; éteinte à 18,6 s. Elle reste aussi allumée quand on coupe la marche (33,0 s) | la lumière est indépendante de la marche |
| 3 | « marche » quand le moteur tourne | — | arrêt immédiat, **marche prolongée** (arrêt différé natif, comme les 15 min de la CDA : durée ?), ou rien | **marche prolongée** (27,7 s, en V3) : le moteur continue à la même vitesse, le voyant V3 reste fixe, le voyant ⏻ **clignote à 1 Hz** (0,5 s allumé, 0,5 s éteint). Durée : **15 min** (réponse de l'utilisateur, 27/09). Dans la vidéo, interrompue à 31,2 s par un appui sur V3, qui arrête le moteur tout de suite ; le voyant ⏻ redevient alors fixe (marche maintenue) | **arrêt différé natif de 15 min** : à exploiter au sous-projet 2 |
| 4 | nouvel appui sur la vitesse active | — | | **arrêt du moteur** (12,9 s, en V3) : voyant de vitesse éteint, marche maintenue (⏻ fixe) ; le moteur ralentit en environ 1,5 s | les vitesses sont des bascules sur elles-mêmes |
| 5 | l'état « armé » après « marche » s'éteint-il seul ? Au bout de combien de temps ? | — | | **non**, ou pas avant 30 min (réponse de l'utilisateur, 27/09) | « marche » peut rester armée longtemps : le produit ne peut pas compter sur une extinction seule |
| 6 | **voyants** : lesquels s'allument, et quand ? Fixes, clignotants, intensité ? Voyant de « marche » ? | — | | ⏻ **fixe** = marche ; ⏻ **clignotant à 1 Hz** = marche prolongée ; **un seul** voyant de vitesse à la fois, on passe directement de V1 à V2 puis V3 sans arrêt ; ☼ allumé = lampe allumée ; éteints, les pictogrammes restent visibles en gris | à comparer au panneau seul (étape 4) : qui pilote ces voyants ? |
| 7 | **bips** : lesquels, et quand ? (le buzzer est sur la carte : chaque bip prouve que la carte a reçu quelque chose) | — | | **un seul bip, toujours le même**, pour **chaque** appui (16 bips pour 16 appuis) : environ 200 ms à 4,11 kHz, qu'il s'agisse de marche, d'une vitesse ou de la lumière, avec ou sans marche | chaque appui du panneau passe par la ligne `D` jusqu'à la carte |
| 8a | appui long (3 s) sur la lumière : effet caché ? comment l'annuler ? | — | verrouillage, rappel de filtre, arrêt différé, ou rien | **rien** (réponse de l'utilisateur, 27/09) | aucune fonction cachée |
| 8b | appui long (3 s) sur « marche » | — | idem | **rien** | idem |
| 8c | appui long (3 s) sur la vitesse 1 | — | idem | **rien** | idem |
| 8d | appui long (3 s) sur la vitesse 2 | — | idem | **rien** | idem |
| 8e | appui long (3 s) sur la vitesse 3 | — | idem | **rien** | idem |
| 9 | **reprise après coupure** : vitesse 2 et lumière allumée, fiche débranchée 10 s, rebranchée : quel état revient ? | — | | **rien ne se rallume** ; un seul bip au rebranchement (réponse de l'utilisateur, 27/09) | l'état n'est pas gardé : après une coupure, la hotte est éteinte (moteur, lumière, marche). Le bip de mise sous tension vient de la carte |
| 10 | **délai prudent entre deux changements de vitesse**, d'après ce qu'on entend des relais | — | 3 s par défaut | pas mesuré : les relais ne se distinguent pas dans la vidéo. L'utilisateur a changé de vitesse toutes les 1,5 à 2,5 s sans incident | fixe la valeur de l'étape 7 |

**Chronologie de la vidéo du 27/09** (temps de la vidéo ; « bip » = pic à 4,11 kHz) :

| Temps | Appui | Effet observé |
|---|---|---|
| 1,8 s | marche | bip ; voyant ⏻ fixe |
| 3,9 s | marche | bip ; voyant ⏻ éteint |
| 5,8 s | marche | bip ; voyant ⏻ fixe |
| 7,6 s | V1 | bip ; voyant V1 ; le moteur accélère pendant environ 2 s |
| 9,8 s | V2 | bip ; voyant V2 à la place de V1 ; moteur plus fort |
| 11,5 s | V3 | bip ; voyant V3 ; moteur au plus fort |
| 12,9 s | V3 (active) | bip ; voyant V3 éteint ; le moteur s'arrête ; ⏻ reste fixe |
| 15,1 s | marche | bip ; voyant ⏻ éteint |
| 16,7 s | lumière | bip ; lampe et voyant ☼ allumés, sans marche |
| 18,6 s | lumière | bip ; lampe éteinte |
| 20,2 s | marche | bip ; voyant ⏻ fixe |
| 20,9 s | lumière | bip ; lampe allumée |
| 21,6 s | V1 | bip ; voyant V1 ; le moteur démarre |
| 24,0 s | V2 | bip ; voyant V2 |
| 25,8 s | V3 | bip ; voyant V3 |
| 27,7 s | marche (moteur en V3) | bip ; **marche prolongée** : le moteur continue, ⏻ clignote à 1 Hz |
| 31,2 s | V3 (active) | bip ; le moteur s'arrête ; ⏻ redevient fixe ; la lampe reste allumée |
| 33,0 s | marche | bip ; voyant ⏻ éteint ; la lampe reste allumée |
| 33,6 s | lumière | bip ; lampe éteinte |

**Complété le 27/09** par les réponses de l'utilisateur : lignes 1, 5, 8a à 8e, 9 et la durée de la marche prolongée (15 min). Seule la ligne 10 reste sans mesure : on garde les 3 s par défaut.

**Sortie :**
- [x] le tableau des comportements est rempli (27/09 : vidéo pour les lignes 2, 3, 4, 6 et 7, réponses de l'utilisateur pour 1, 5, 8 et 9 ; ligne 10 : 3 s par défaut).

## Étape −1b : marche prolongée (ajout du 28/09)

Complète les lignes 3 et 4 de l'étape −1 : les transitions de la marche
prolongée que la vidéo du 27/09 n'a pas montrées. L'étape 5 (lignes 7b1 à 7b5)
en capturera les trames.

**Date :** 03/12/2026 (quatre vidéos de l'utilisateur, une par ligne, gardées
hors du dépôt ; lues image par image et au son : bips à 4,1 kHz, souffle du
moteur entre 150 et 900 Hz, luminosité de chaque voyant 10 fois par seconde).
Les instants sont comptés depuis l'appui sur « marche » qui lance la
prolongation ; les appuis des lignes 12 à 14 sont venus vers 7 s, pas 5 s.

**Conditions :** hotte en usage normal, fermée (l'adaptateur peut être en place,
`J1` fermé) ; un téléphone filme le panneau, avec le son ; chronomètre. On ne
touche qu'aux touches du panneau.

**Départ de chaque ligne :** hotte éteinte (⏻ éteint) ; « marche », V2, 10 s
d'attente ; puis « marche » moteur tournant : la prolongation commence (⏻
clignote), et l'on lance le chronomètre. **Retour à l'état éteint entre deux
lignes :** vitesse active, moteur arrêté (⏻ fixe), puis « marche ».

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 11 | fin de la prolongation, **lampe allumée avant le départ**, sans rien toucher ; vidéo de 14 min 30 à 16 min après l'appui | chronomètre ; vidéo | fin vers 15 min (ligne 3) ; état final inconnu | fin à **14 min 58,8 s** (± 0,1 s : bip de l'appui, puis bip de la fin) ; moteur : **arrêté** (le souffle tombe en 0,5 s) ; ⏻ : ☒ éteint ☐ fixe ☐ clignote ; voyant de vitesse : V2 allumé jusqu'à la fin, **éteint** après ; lampe : ☐ allumée ☒ **éteinte**, au même instant que le moteur ; bip à la fin : ☒ oui ☐ non (un seul, aucune main sur le panneau) | transition « prolongée → **éteinte, lampe comprise** » : la fin éteint aussi la lampe, seule exception connue à « lampe indépendante » (étape −1) ; durée mesurée : 15 min, pour `prolongee_max_ms` ; reste la trame de la fin sur `D` (étape 5, ligne 7b2 ; test 6) |
| 12 | vitesse active (V2), 5 s après le début de la prolongation | vidéo | état armé : moteur arrêté, ⏻ fixe (vidéo du 27/09, 31,2 s) | V2 à 7,3 s : bip ; moteur **arrêté** ; V2 éteint ; ⏻ passe du clignotement au **fixe** : **armée**. Puis « marche » : tout s'éteint | confirme la ligne 3, cette fois en V2 (le 27/09 : en V3) |
| 13 | « marche », 5 s après le début de la prolongation | vidéo | inconnu : éteinte (sur la CDA, un 2e appui arrête : brief §1.2, ligne 25), état armé, prolongation relancée, ou rien | « marche » à 7,1 s : moteur : **arrêté** ; ⏻ : **éteint** (aucun clignotement ensuite) ; V2 éteint ; bip : ☒ oui ☐ non. **Éteinte d'un seul appui**, comme la CDA. Vu une seconde fois à la fin de la ligne 14, depuis une prolongation en V3 | transition « prolongée → éteinte » sur « marche » |
| 14 | autre vitesse (V3), 5 s après le début de la prolongation | vidéo | inconnu : V3 en marche normale (⏻ fixe), prolongation poursuivie en V3 (⏻ clignote), ou rien | V3 à 6,7 s : moteur : **passe en V3** sans s'arrêter (souffle plus fort) ; ⏻ : **fixe** (la prolongation est annulée) ; V3 allumé, V2 éteint ; bip : ☒ oui ☐ non. **V3 en marche normale.** Ensuite, « marche » relance une prolongation en V3 (⏻ clignote), et un second « marche » éteint tout (ligne 13) | transition « prolongée-Vx → Vy » directe : à confronter aux trames de l'étape 5 (ligne 7b5) avant de simplifier la séquence « Vx ⇒ armée ⇒ Vy » du produit (SPEC-PRODUIT §5.3) |

**Sortie :**
- [x] les lignes 11 à 14 sont remplies (03/12) ;
- [x] l'automate du sous-projet 2 reprend ces transitions (table du §5.2 de
  SPEC-PRODUIT.md et code de `hotte_etat`, avec ses tests, le 03/12 ; la hotte
  simulée du banc, `PiloteSimule`, alignée le même jour, réglages `fin` et `inconnues` retirés).

## Étape 0 : photos, inventaire et cheminements

**Date :** 28/09/2026 (vidéos `IMG_9111` et `IMG_9112` de l'utilisateur, 15 h 19 et 15 h 22 ; lignes 1a à 4) ; lignes 5 et 6 : 03/12/2026 (photos et vidéos de l'utilisateur ; celles du dépôt recadrées, sans l'étiquette des relais, et sans métadonnées).

**Conditions :** hotte débranchée depuis 5 min (débranchée à : ____ ; heure non relevée le 03/12).

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1a | IC2 : marquage, nombre de broches | photo macro | SOP-14 sans marquage (comme la CDA) | SOP-14, sans marquage visible (`etape0-ic.jpg`) | comme la CDA : le microcontrôleur, protocole de `D` inconnu, à apprendre |
| 1b | IC3 : marquage, nombre de broches | photo macro | `ULN2003` | `ULN2003H`, SOP-16 (`etape0-ic.jpg`) | conforme : il commande les relais |
| 1c | IC4 : marquage, nombre de broches | photo macro | abaisseur, SOP-8 | `XL1509-5.0` (XLSEMI), SOP-8 : abaisseur 5 V, avec `D1` SS14 et `L1` 68 µH (`etape0-ic.jpg`) | côté basse tension : le `+` de `CN3` est sans doute à 5 V, à mesurer (3b) |
| 1d | relais : marquage | photo macro | 3 relais L, M, H | 3 relais noirs ; leur marquage est caché par une étiquette « LIAO YUAN QC PASS » (`etape0-relais.jpg`) | sans objet : on ne touche pas aux relais |
| 2a | `CN3` : fiche collée ? | visuel | | non : la fiche du panneau se débranche ; elle porte un dépôt de colle translucide à la sortie des fils (28/09) | on la tient par le boîtier, jamais par les fils ni par la colle |
| 2b | pas de `CN3`, entre les broches extrêmes | règle ou pied à coulisse en plastique | 5,0 mm : JST XH ; 4,0 mm : JST PH | 28/09 : fiche du panneau au pied à coulisse, **8,32 mm** (mesure difficile : la fiche déborde des mâchoires sur la photo) ; embase `CN3` photographiée à côté d'une règle : **environ 10,2 mm** (19,7 px/mm sur la règle, 203 px pour l'embase). Fiches techniques JST, 3 broches : XH = fiche 9,8 mm, embase 9,9 mm ; PH = fiche 7,8 mm, embase 7,9 mm | **JST XH, pas de 2,5 mm** : deux mesures sur photo avec règle concordent, l'embase `CN3` (environ 10,2 mm) et la fiche du panneau posée près de la règle (corps d'environ 10,4 mm, 2e photo du 28/09). Le PH (7,8 à 7,9 mm) est exclu ; la mesure de 8,32 mm au pied à coulisse était fausse. Achats : XH 3P et 4P ; les PH 3P sont inutiles |
| 3 | accès : comment retirer le filtre, où est le boîtier, comment s'ouvre son couvercle | — | | filtre : on tire la languette avant, il bascule vers le bas et se retire (`IMG_9112`) ; boîtier : plastique noir sous le moteur ; couvercle à charnière côté avant, clipsé côté moteur : on le tire vers soi, il bascule, sans outil (`IMG_9111`, 0 à 3 s) | accès sans outil, filtre retiré |
| 4 | trajet des fils du condensateur et du connecteur blanc, par rapport à `CN3` et au passage de sortie | photo | | boîtier ouvert, avant toute manipulation (`etape0-fils.jpg`) : condensateur du moteur CBB61 5 µF 450 V à gauche, gros connecteur blanc du moteur en bas à droite, `CN3` en haut à droite de la carte ; les câbles sortent par la droite du boîtier | à revoir avec le cheminement (ligne 6a) |
| 5a | câble du panneau : longueur libre | mètre |  | **8 cm** de la fiche (sur `CN3`) au colson de sortie du boîtier ; le tube qui enveloppe le câble coulisse un peu dans le colson |  |
| 5b | comment sa fiche peut sortir du boîtier ; ruban et colliers à refaire à l'identique | photo |  | `etape0-cable.jpg` : le câble du panneau (gaine noire « 105 °C VW-1 ») descend de `CN3` dans un tube noir souple, rejoint le faisceau (fils `12V_LED`, moteur) et sort au coin bas droit du boîtier, serré par un colson blanc. La fiche ne sort qu'en défaisant ce colson ; l'utilisateur en a d'avance pour le refaire | placement de l'adaptateur (WIRING.md §2) : **sur `CN3`**, tranché le 03/12 (tâche 4) : pas de rallonge JST SM en main, et pas de petite commande isolée ; colson refait |
| 5c | connecteur intermédiaire sur le câble du panneau ? | visuel |  | **oui**, hors du boîtier électronique (`etape0-jst-sm.jpg`) : 3 voies, boîtier noir à verrou ; 5,6 mm entre les flancs extérieurs des broches extrêmes du mâle, soit un pas de 2,5 mm : **JST SM** très probablement. Femelle côté panneau : noir, blanc, rouge ; mâle : l'inverse ; blanc au milieu, comme `D` sur `CN3` (à confirmer au multimètre) | option écartée le 03/12 pour la reconnaissance (pièces absentes) ; piste à revoir pour la traversée du produit |
| 5d | le panneau se démonte-t-il, sans forcer ? Si oui, référence de la puce tactile | visuel |  | module en boîtier plastique gris foncé, vissé sur une équerre en tôle (une grosse vis à rondelle, deux petites vis) ; le câble y entre sous gaine tressée, sans connecteur ; **pas ouvert** | C non tranchée : l'ouverture attend l'étape 6, seulement si C devient nécessaire (démonter la carte tactile risque de changer sa distance à la vitre) |
| 6a | cheminement possible du câble de sortie jusqu'au boîtier de mesure | photo | par exemple le long du câble du panneau vers l'avant, ou au bord du filtre sans pincement | par un trou déjà percé dans la paroi latérale de la hotte, à côté du boîtier électronique (il passe le câble d'alimentation des rubans LED), puis jusqu'au dessus du placard voisin. Trou vu de l'intérieur (`etape0-cheminement.jpg`) : percé brut, **sans passe-fil**, bord à éclats de peinture ; le câble des rubans LED le remplit presque. 03/12 (tâche 4) : trou de 8,75 mm, câble LED de 4,75 mm ; une bande de 4 fils à plat sous Kapton passe à côté sans forcer (essai à blanc). Pas d'agrandissement, pas de passe-fil : Kapton en plus, tresse arrêtée à 2 cm, colson de chaque côté (règle 5). Écarté : une descente en diagonale sur la crédence, au-dessus du foyer arrière droit d'une plaque au gaz |  |
| 6b | longueur nécessaire du câble de sortie | mètre |  | **1 m** environ du colson au dessus du placard ; **1,50 m** de plus pour descendre le boîtier sur le plan de travail, le long du flanc du placard ; soit **2,50 m** mesurés, marge en plus à la fabrication |  |
| 6c | emplacement du boîtier de mesure | — | à côté de la hotte, visible, hors de l'aplomb de la plaque de cuisson | 03/12 : **dessus du placard voisin**, hors de l'aplomb de la plaque mais caché (choix de l'utilisateur, boîtier provisoire) ; **posé sur le plan de travail**, à droite de la plaque, pour les séances au multimètre (étape 3) et à l'analyseur (étape 5b). RSSI Wi-Fi de la sonde à relever à cet endroit avant l'étape 5 | 28/09 : l'utilisateur confirme le boîtier de mesure **provisoire, dehors**, le temps de la reconnaissance ; le module final ira dans le boîtier électronique de la hotte, en boîtier imprimé 3D (sous-projet 2) |

**Photos :**
- [x] Photo IC2, IC3, IC4 (macro) : `docs/photos/etape0-ic.jpg` (image de la vidéo `IMG_9111`, 37 s ; on y voit aussi `CN3`)
- [x] Photo relais : `docs/photos/etape0-relais.jpg` (`IMG_9111`, 10,5 s : vue d'ensemble de la carte)
- [x] Photo `CN3` de près : `docs/photos/etape0-cn3.jpg` (03/12)
- [x] Photo du connecteur intermédiaire : `docs/photos/etape0-jst-sm.jpg` (03/12)
- [x] Photo fils du condensateur et connecteur blanc, avant toute manipulation : `docs/photos/etape0-fils.jpg` (`IMG_9111`, 3,1 s)
- [x] Photo câble du panneau, sa sortie, ruban et colliers : `docs/photos/etape0-cable.jpg` (03/12)
- [x] Photo cheminement choisi et emplacement du boîtier de mesure : `docs/photos/etape0-cheminement.jpg` (03/12 : le trou latéral vu de l'intérieur)

**Sortie :**
- [x] le pas de `CN3` et les longueurs sont connus : connectique ☒ XH (28/09) ☐ PH ; longueurs : 03/12 (5a, 6b) ; connecteur intermédiaire JST SM (5c) ;
- [-] on sait si le panneau s'ouvre : ☐ oui (C possible) ☐ non, ou résiné. **Reporté à l'étape 6** (03/12) : boîtier vissé, pas ouvert, ouvert seulement si C devient nécessaire ;
- [x] le cheminement est choisi, avec une photo : 03/12 (6a), trou latéral existant, sans agrandissement (essai à blanc de la tâche 4).

## Étape 1 : test d'isolation

Procédure pas à pas : [SECURITE.md](SECURITE.md), « Procédure : étape 1 ».

**Date :** 28/09/2026. Multimètre de l'utilisateur, à calibre automatique : `OL` avec
« MΩ » pointes dans le vide, 0 pointes l'une contre l'autre (repères relevés
avant la mesure).

**Conditions :** hotte débranchée depuis 5 min ; broches rondes de la fiche
reliées par le fil à pinces crocodile ; `CN3` piqué par l'arrière avec
l'aiguille, ou, si la colle gêne, fiche du panneau retirée et pointe posée sur
la broche de `CN3` ; aucune partie métallique des pointes touchée.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| a1 | broches reliées vers `CN3 −` | le plus élevé (20 MΩ ou plus) | OL après 10 s (une valeur qui monte vers OL est normale) | OL (MΩ), calibre automatique | isolé |
| a2 | `CN3 −` vers broches reliées (cordons inversés) | idem | OL | OL (MΩ) | isolé |
| a3 | broches reliées vers `D` | idem | OL | OL (MΩ) | isolé |
| a4 | `D` vers broches reliées | idem | OL | OL (MΩ) | isolé |
| a5 | broches reliées vers `+` | idem | OL | OL (MΩ) | isolé |
| a6 | `+` vers broches reliées | idem | OL | OL (MΩ) | isolé |
| b | contact de terre de la fiche vers `CN3 −` | le plus élevé | OL : secondaire flottant ; environ 0 Ω : relié à la terre (pas un défaut, on le note) | 28/09 : 0 Ω (« le `−` de `CN3` est relié à la terre ») ; **démenti le 04/12** : `TP−` ↔ contact de terre de la fiche **OL**, chaîne vérifiée (`TP−` ↔ `TP+` 2,6/9,5 kΩ, donc `TP−` relié à la carte ; vis de terre ↔ contact de terre 0 Ω). **Le `−` est flottant** (secondaire isolé, condensateurs Y) ; cause de la lecture du 28/09 inconnue (aiguille au contact d'un métal ?) | flottant : cas normal, pas un défaut ; fuite mesurée en 3a |
| c0 | cordons court-circuités | 200 Ω | valeur à soustraire | 0 après quelques instants (calibre automatique) | rien à soustraire à cette résolution |
| c | contact de terre de la fiche vers la vis de terre de la carcasse (ou une vis nue) | 200 Ω | moins de 1 Ω, après soustraction | vers le point de masse prévu dans la hotte : fluctue un instant, puis 0 | moins de 1 Ω : liaison de terre bonne |

**Sortie :** ☒ feu vert pour construire l'adaptateur (28/09/2026) ☐ **ARRÊT** (raison : ____).
Aussi vu sur la carte (`etape0-ic.jpg`, `etape0-relais.jpg`) : transformateur `BK-22-2232`, optocoupleur `PC817C` et condensateurs Y `CY1` à la frontière, alimentation isolée comme prévu ; près de `CN3`, `R13` 4,7 kΩ et `R1` 1 kΩ (pull-up et résistance série de `D` ? à vérifier en 3c) ; `CN1` marqué `12V_LED`.

## Étape 2 : adaptateur et boîtier de mesure

**Date :** 04/12/2026 (contrôles avant la pose)

**Conditions :** hotte débranchée depuis 5 min (on ouvre le boîtier).

| Construction | Relevé |
|---|---|
| connectique (XH ou PH, références) | JST XH, pas de 2,5 mm : fiche `CN3` précâblée 3 br. (nappe AWM 300 V, 80 °C, 26 AWG), embase XH 3 br. `XH3` sur l'adaptateur |
| fiche et embase XH 4 broches du câble de sortie vers le boîtier de mesure (références) | fiche XH 4 br. précâblée (moitié de câble en nappe AWM 300 V, 80 °C, 26 AWG), soudée fil à fil ; embase XH 4 br. droite `X1` (A12 à A09) |
| fil du câble de sortie (référence, tension, température) | UL1007 22 AWG, 300 V, 80 °C ; noir `−`, rouge `+`, blanc `D_panneau`, marron `D_carte` |
| gaine (type, nombre d'épaisseurs) | coque PETG sur l'adaptateur ; Kapton en spirale à demi-recouvrement (2 épaisseurs) de la coque à 20 cm, tours en plus de 13,5 à 16,5 cm (trou) ; tresse de 10 mm en deux morceaux (coque → 13 cm, 17 cm → fiche) |
| longueur du câble de sortie | 2,80 m ; coque → trou latéral : 15 cm (D) |

Contrôles au multimètre **avant la pose** (WIRING.md §12, mêmes numéros).
Adaptateur et câble : hotte débranchée, adaptateur pas encore posé, fiche XH 4 br.
du câble de sortie enfichée sur le boîtier de mesure (sauf ligne 10).

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | continuité côté carte vers côté panneau : `−`, `D` (`J1` fermé), `+` | 200 Ω | environ 0 Ω chacune | 04/12 : fiche 4 br. `−`, `+`, `Dc` vers `−`, `+`, `D` de la fiche `CN3` : 0 Ω ; `Dp` vers G16 (`D` de `XH3`) : 0 Ω | sinon on corrige avant la pose |
| 2 | court-circuit `−`/`D`, `−`/`+`, `D`/`+` | le plus élevé | OL (100 à 200 kΩ entre `D` et `−` si l'étage d'écoute est relié) | 04/12, fiche 4 br. sur le boîtier : `TP−`/`TP+` OL, `TP_Dp`/`TP+` OL, `TP_Dp`/`TP−` 73 kΩ (`R6`, `R7` et `R_be` posés : 55 à 80 kΩ attendus) ; fiche `CN3` en boucle dans `XH3` : `TP−`/`TP+` OL (sens de `XH3` bon). Mesure fausse d'abord : fiche `CN3` enfichée par erreur sur le `CN3` de la hotte débranchée, 2,5 kΩ entre `−` et `+` de la carte de la hotte | court-circuit : on corrige avant la pose |
| 3 | `TP−` vers la broche « − » (fil noir) de la fiche qui ira sur `CN3` | 200 Ω | environ 0 Ω | 04/12 : 0 Ω (depuis la fiche 4 br.) | sinon on corrige avant la pose |
| 4 | `TP+` vers la broche « + » (fil rouge) | 200 Ω | environ 0 Ω | 04/12 : 0 Ω | idem |
| 5 | `TP_Dc` vers la broche `D` de la fiche ; `TP_Dp` vers la broche `D` de l'embase | 200 Ω | environ 0 Ω | 04/12 : `Dc` vers `D` de la fiche `CN3` 0 Ω ; `Dp` vers G16 0 Ω ; `J1` retiré : `Dp` vers `D` de `CN3` OL | idem |
| 6 | `J1` fermé : `TP_Dp` vers `TP_Dc` | 200 Ω | environ 0 Ω | 04/12 : 0,6 Ω ; `J1` retiré : OL | idem |
| 7 | `J2` ouvert : `TP+` vers la broche `5V` des barrettes | le plus élevé | OL | 04/12 : OL | idem |
| 8 | ordre des contacts de la fiche XH 3 br. identique à celui de la fiche du panneau (noir, blanc, rouge) | visuel | détrompeur du même côté | 04/12 : détrompeurs sur les deux fiches ; ordre prouvé par la boucle du contrôle d) (fiche `CN3` dans `XH3` : `TP−`/`TP+` OL ; `−` et `+` croisés liraient environ 0 Ω) | idem |
| 9 | fiche XH 4 br. : contacts dans l'ordre `−`, `+`, `D_panneau`, `D_carte` (broches 1 à 4), comme l'embase du boîtier | visuel | détrompeur : elle n'entre que dans un sens | 04/12 : fiche repérée sur `X1` (A09 `−`, A10 `+`, A11 `Dp`, A12 `Dc`) ; lignes 1, 3 à 5 conformes | idem |
| 10 | fiche XH 4 br. retirée : `TP−` vers la broche « − » de la fiche qui ira sur `CN3`, puis `TP_Dp` vers la broche `D` de l'embase de l'adaptateur | le plus élevé | OL (boîtier détaché) ; fiche remise ensuite | pas mesuré tel quel ; 04/12, fiche hors du boîtier : cavités de la fiche 4 br. deux à deux OL (sauf `Dp`/`Dc` par `J1`) | idem |

Boîtier de mesure : sonde retirée des barrettes.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 11 | `TP−` vers la broche `GND` des barrettes | 200 Ω | environ 0 Ω | | sinon on corrige avant la pose |
| 12 | broche `3V3` vers la broche 6 des barrettes | 20 kΩ | environ 10 kΩ (collecteur de Q1) | | idem |
| 13 | `TP_Dp` vers la broche 6 des barrettes, dans les deux sens | le plus élevé | OL dans un sens au moins (règle 10) | | valeur finie dans les deux sens : liaison du bus vers une GPIO, on corrige avant la pose |
| 14 | collecteur de Q1 sur la broche 6 ; le 4,7k de base de Q2 sur la broche 7 | visuel | GPIO6 et GPIO7 non interverties | | sinon on corrige avant la pose |
| 15 | brochage de Q1 et Q2 | visuel | conforme à la fiche du transistor (BC547 = C-B-E, 2N3904 = E-B-C) | | idem |
| 16 | coque de l'USB-C isolée ; USB-C accessible | visuel | | | idem |
| 17 | contrôle électrique du module (WIRING.md §9) | 20 V continu | broche 6 à environ 3,3 V, broche 7 à 0 V | 03/11 : broche 6 à 3,3 V, broche 7 à 0 V ; `3V3` à 3,3 V, `5V` à 5 V ; pas de continuité `5V`-`GND` (module seul, firmware `sonde` 0.1.0-5d01e4a, pointes sur les soudures du module) | conforme : on peut souder |

**Pose :**
- [x] 1. fiche de l'adaptateur sur `CN3`, fiche du panneau sur l'embase de l'adaptateur ; (04/12)
- [x] 2. câble de sortie selon la règle 5 et le cheminement choisi à l'étape 0 ; sa fiche XH 4 br. enfichée sur le boîtier de mesure ; (04/12 : colson de chaque côté de la tôle, faisceau serré au câble des LED ; colson d'origine laissé dans le boîtier électronique, intact)
- [x] 3. couvercle fermé, en vérifiant qu'il ne pince rien ; (04/12)
- [x] 4. filtre remis, en vérifiant qu'il ne pince rien. (04/12)

**Photos :**
- [x] Photo adaptateur posé sur `CN3` : `docs/photos/etape2-adaptateur.jpg`
- [x] Photo câble de sortie au passage de sortie : `docs/photos/etape2-cable.jpg`
- [x] Photo boîtier de mesure en place : `docs/photos/etape2-boitier.jpg`

### Étape 2b : isolation revérifiée depuis les points de test

Procédure pas à pas : [SECURITE.md](SECURITE.md), « Procédure : étape 2b ».

**Date :** 04/12/2026 (J1 refermé, couvercle de la coque et filtre remis, SuperMini retirée)

**Conditions :** hotte débranchée, couvercle fermé, filtre remis ; fiche XH 4 br.
du câble de sortie enfichée sur le boîtier de mesure (retirée, tout lirait OL
sans rien prouver) ; broches de la fiche reliées.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | broches reliées vers `TP−` | le plus élevé (20 MΩ ou plus) | OL après 10 s | OL | sinon **ARRÊT** |
| 2 | `TP−` vers broches reliées | idem | OL | OL | idem |
| 3 | broches reliées vers `TP+` | idem | OL | OL | idem |
| 4 | `TP+` vers broches reliées | idem | OL | OL | idem |
| 5 | broches reliées vers `TP_Dp` | idem | OL | OL | idem |
| 6 | `TP_Dp` vers broches reliées | idem | OL | OL | idem |
| 7 | broches reliées vers `TP_Dc` | idem | OL | OL | idem |
| 8 | `TP_Dc` vers broches reliées | idem | OL | OL | idem |

**Où est le pull-up de `D` ?** `J1` ouvert (hotte débranchée, filtre retiré, sans
ouvrir le boîtier), chaque mesure dans les deux sens.

**Date :** 04/12/2026 (adaptateur posé, fiche 4 br. sur `X1`, SuperMini retirée, `J2` ouvert)

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| p1 | `TP_Dp` vers `TP+` | 20 kΩ ou automatique | quelques kΩ : pull-up côté panneau | 80,56 kΩ et 81,83 kΩ ; dans les deux sens, part d'environ 72 kΩ et monte vers 80 kΩ | |
| p2 | `TP_Dp` vers `TP−` | idem | l'étage d'écoute y ajoute 100 à 200 kΩ : n'indique rien | 73,0 kΩ et 72,4 kΩ, stable d'emblée | |
| p3 | `TP_Dc` vers `TP+` | idem | quelques kΩ : pull-up côté carte | 10,03 MΩ (un sens relevé) | |
| p4 | `TP_Dc` vers `TP−` | idem | | 10,08 MΩ (un sens relevé) | |
| p5 | `J1` refermé, filtre remis | visuel | | | |

Conclusion (04/12/2026) : pull-up côté ☐ carte ☐ panneau ☒ **aucun trouvé hors
tension**. Mesure en plus, `TP−` ↔ `TP+` (électronique de la hotte, débranchée) :
2,62 kΩ dans un sens, 9,54 kΩ dans l'autre avec une montée lente (condensateurs
et jonctions). p1 part de la valeur de p2 (72 kΩ) et monte vers 80 kΩ : `D_panneau`
n'atteint `+` qu'à travers l'étage d'écoute (vers `−`) puis l'électronique de la
hotte ; une résistance de tirage de 100 kΩ ou moins vers `+`, d'un côté ou de
l'autre, ferait partir p1 ou p3 plus bas. `D_carte` est isolé à environ 10 MΩ. Le
tirage, s'il existe, est interne à une puce et ne se voit que sous tension : sa
valeur se mesure à l'étape 4 (sert aussi à la voie 2 si B).

**Nouveaux passages de la mesure 1** (après chaque ouverture du boîtier, et à la
sortie de l'étape 4) :

| Date | Pourquoi le boîtier a été ouvert | `TP−`, `TP+`, `TP_Dp`, `TP_Dc` : OL dans les deux sens ? | Décision |
|---|---|---|---|
| 04/12/2026 | sortie de l'étape 4 (fiche de l'adaptateur retirée puis remise sur `CN3`) | oui, OL partout (8 lectures) | conforme |

### Étape 2c : essai à vide

**Date :** 04/12/2026 (première mise sous tension avec l'adaptateur ; boîtier nu, sans SuperMini)

**Conditions :** hotte branchée ; différentiel testé (tableau plus haut).

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | touche lumière | — | exactement comme avant (étape −1) : lumière, voyant, bip | comme avant (04/12) | conforme |
| 2 | touche « marche » | — | comme avant | comme avant (04/12) | conforme |
| 3 | vitesse 1 | — | comme avant | comme avant (04/12) | conforme |
| 4 | vitesse 2 | — | comme avant | comme avant (04/12) | conforme |
| 5 | vitesse 3 | — | comme avant | comme avant (04/12) | conforme |

**Sortie :**
- [x] les étapes 2b et 2c sont concluantes ;
- [x] les photos du montage sont dans ce journal (étape 2).

## Étape 3 : mesures au multimètre

Toutes les pinces se posent et se déplacent **hotte débranchée** (règle 4), avec
des grippe-fils sur le boîtier de mesure. Sous tension, on ne fait que lire
l'afficheur et toucher les touches du panneau.

### 3a. Fuite en charge, avant tout Mac ou analyseur

Procédure pas à pas : [SECURITE.md](SECURITE.md), « Procédure : étape 3a ».

**Date :** 04/12/2026 (différentiel testé juste avant ; boîtier sur le plan de travail, SuperMini retirée ; résistance mesurée 9,99 kΩ)

**Conditions :** fiche XH 4 br. du câble de sortie enfichée sur le boîtier ; COM
sur `TP−`, l'autre pince sur la vis de terre de la carcasse, résistance de
10 kΩ / 2 W en parallèle entre les deux pinces ; différentiel testé.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | tension aux bornes de 10 kΩ / 2 W, lue dans les 5 s après le branchement | tension alternative | 3 V au plus, soit 0,3 mA au plus | témoin hotte débranchée : 0 V ; hotte branchée, au repos : **1,2 V, soit 0,12 mA** | au-delà de 5 V (0,5 mA), ou différentiel déclenché : **ARRÊT** ; entre 3 et 5 V : on le note, et on en rediscute avant de relier un Mac ou l'analyseur ; **04/12 : conforme (0,12 mA)** |

### 3b. Tensions

**Date :** 04/12/2026 (multimètre BSIDE S11 en DC, valeurs moyennées par l'afficheur ; COM sur `TP−`)

**Conditions :** hotte débranchée pour poser les pinces : COM sur `TP−`, V sur
`TP+` (lignes 1 à 7), puis V sur `TP_Dp` (lignes 8 à 18).

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | `+` en veille | 20 V continu | environ 5 V ou environ 12 V, positif | **4,988 V** (au branchement, en AC par erreur d'abord : ondulation 33 à 42 mV) | négatif : adaptateur inversé, **ARRÊT** |
| 2 | `+` après « marche » | 20 V continu | stable | stable, 4,984 à 4,988 V | |
| 3 | `+` lumière allumée | 20 V continu | stable | idem | |
| 4 | `+` vitesse 1 | 20 V continu | stable | idem | |
| 5 | `+` vitesse 2 | 20 V continu | stable | idem | |
| 6 | `+` vitesse 3 | 20 V continu | stable | idem | |
| 7 | `+` pendant un appui bref (1 à 2 s) | 20 V continu | stable | stable, 4,984 à 4,988 V | |
| 8 | `D` en veille (et fréquence, rapport cyclique si possible) | 20 V continu ; Hz ; % | voir la lecture ci-dessous | fluctue vite et en permanence entre **4,28 et 4,84 V** (86 à 97 % de `+`), parfois posé vers 4,5 V | |
| 9 | `D` après « marche » | idem | | comme 8 ; creux à 3,7 V au moment de l'appui | |
| 10 | `D` lumière allumée | idem | | comme 8 ; creux à 4,0 V à l'appui | |
| 11 | `D` vitesse 1 | idem | | comme 8 ; creux à 3,8 V à l'appui | |
| 12 | `D` vitesse 2 | idem | | comme 11 | |
| 13 | `D` vitesse 3 | idem | | comme 11 | |
| 14 | `D` pendant un appui bref sur la lumière | idem | | creuse à 3,7 V puis remonte | |
| 15 | `D` pendant un appui bref sur « marche » | idem | | creuse à 3,7 V | |
| 16 | `D` pendant un appui bref sur la vitesse 1 | idem | | creuse vers 3,7 à 3,8 V | |
| 17 | `D` pendant un appui bref sur la vitesse 2 | idem | | idem | |
| 18 | `D` pendant un appui bref sur la vitesse 3 | idem | | idem | |

Lecture (cocher ce qui s'applique) :

| Observation | Lecture probable | ☐ |
|---|---|---|
| `V(+,−)` négatif | adaptateur inversé : **ARRÊT** | ☐ |
| `+` ≈ 5 V | sortie de l'abaisseur IC4 : l'étape 4 est possible | ☒ |
| `+` ≈ 12 V | rail du flyback : on saute l'étape 4 | ☐ |
| `D` stable à `+`, avec des creux seulement pendant les appuis | trafic sur événement, repos haut : plutôt A | ☐ |
| `D` entre 40 et 60 % de `+` en permanence | trames continues : plutôt B | ☐ |
| `D` ≈ 0 V au repos, avec de l'activité | UART inversé, repos bas (type Krona) | ☐ |
| une tension continue stable, différente pour chaque touche maintenue | échelle de résistances | ☐ |

Lecture du 04/12/2026 : `+` ≈ 5 V, stable dans tous les états. `D` est haut en
moyenne mais **jamais stable, même au repos** : la moyenne lue (86 à 97 % de `+`)
dit qu'il passe de 3 à 14 % du temps à l'état bas, en permanence ; à chaque
appui, la part basse monte à 20 à 26 % (creux à 3,7 à 4,0 V). Aucune case de la
grille ne colle exactement : repos haut avec un trafic continu (ni « stable à
`+` », ni 40 à 60 %), plus dense pendant les appuis. Le multimètre ne fait que
moyenner : l'analyseur (étapes 5 et 5b) dira la forme des trames.

### 3c. Test du pull-up

**Date :** 04/12/2026 (résistance de 47 kΩ posée par fils à pinces ; `J1` fermé : `D_panneau` et `D_carte` reliés)

**Conditions :** hotte débranchée pour poser 47 kΩ entre `TP_Dp` et `TP−` sur le
boîtier de mesure ; branchée pour la lecture ; débranchée pour la retirer.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | `D` au repos, sans la résistance (ligne 8 de 3b) | 20 V continu | | fluctue de 4,28 à 4,84 V (moyenne de l'afficheur, `D` jamais immobile) | |
| 2 | `D` au repos, avec 47 kΩ entre `TP_Dp` et `TP−` | 20 V continu | sur 5 V : chute d'environ 0,45 V (pull-up d'environ 4,7 kΩ) ; environ 0,9 V (pull-up d'environ 10 kΩ) ; aucune chute (push-pull, ou pull-up très fort) | fluctue de 4,28 à 4,774 V ; appuis très rapides et répétés sur « lumière » : jusqu'à 3,1 V | |
| 3 | chute = ligne 1 − ligne 2 ; pull-up estimé ≈ 47 kΩ × chute / ligne 2 | — | | chute du haut de la plage : environ 0,07 V, bien moins que 0,45 V : **`D` poussé activement vers le haut (push-pull), ou pull-up très fort (2 kΩ au plus)** ; cohérent avec 2b (aucun pull-up visible hors tension) | |
| 4 | résistance retirée, hotte débranchée | visuel | | retirée, hotte débranchée ; mesurée seule : 47 kΩ (04/12) | |

**Sortie :**
- [x] `+` connu : 4,99 V ; ☒ étape 4 possible (`+` ≈ 5 V) ☐ étape 4 sautée (`+` ≈ 12 V) ;
- [x] repos connu : ☒ haut ☐ bas ;
- [x] première idée du trafic : continu même au repos (3 à 14 % du temps à l'état bas), plus dense à chaque appui (20 à 26 %, jusqu'à 37 % en appuis rapides) ; `D` tenu haut activement (3c).

## Étape 4 : panneau seul, hotte débranchée

Seulement si `+` ≈ 5 V. **Il n'y a aucun secteur** : la sonde peut être sur
l'USB du Mac. ☐ Étape sautée (`+` ≈ 12 V).

**Date :** 04/12/2026, 20 h 28 à 20 h 36 (variante Wi-Fi ; sonde `8edfb6a` sur chargeur USB mural ; captures `logs/2026-12-04-20*-etape4-*.jsonl`, aucun trou de `n`)

**Conditions :** hotte débranchée depuis 5 min, boîtier ouvert.

Capture par l'USB (lignes 5 à 10), un fichier par ligne, 30 s chacun :
`python3 tools/serie_enregistre.py <port> <scénario> "capture tout" --duree 30`
(port : `ls /dev/cu.usbmodem*` ; ni `pio device monitor` ni autre outil sur ce
port), qui écrit `logs/AAAA-MM-JJ-hhmm-<scénario>.jsonl` ; résumé à suivre avec
`tail -f logs/live.log`.

**Variante Wi-Fi (choix du 04/12/2026)**, Mac resté au bureau : sonde alimentée
par un chargeur USB mural près du plan de travail, capture par
`python3 tools/hotte_udp.py enregistre hotte-sonde.local <scénario> "capture tout" --duree 30`
(même format de fichier). Lien vérifié le 04/12 à cet emplacement : ping de
2 min, 0,3 % perdus, deux salves de 0,5 à 0,7 s (BANC.md, critère 4) ; les
lignes perdues se voient aux trous de `n`. Session chiffrée vérifiée le 04/12
(clé B86A59E6, −61 dBm).

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | fiche de l'adaptateur retirée de `CN3` (sinon le 5 V de la sonde alimenterait aussi la carte) | visuel | | faite | |
| 2 | polarité sans le panneau : fiche du panneau retirée de l'embase, `J2` fermé, USB de la sonde branché ; `TP+` par rapport à `TP−` | 20 V continu | de +4,5 à +5,3 V, positif (un port USB peut monter à 5,25 V) | **+4,934 V** | sinon **ARRÊT** ; puis débrancher l'USB |
| 3 | USB débranché : en option, 10 kΩ entre `TP_Dp` et `TP+`, si le pull-up est côté carte (étape 2b) | visuel | | ☐ posée ☒ non (pas utile : `D` émis par le panneau) | |
| 4 | fiche du panneau sur l'embase, puis USB branché, sans toucher les touches (le circuit tactile se calibre) | — | | faite, rien touché pendant 30 s | |
| 5 | le panneau émet-il tout seul ? Comment ? (`etape4-repos`, sans toucher) | fichier de capture | | **oui** : une trame de 53 ms **toutes les 500 ms**, toujours la même au repos (60/60) : 4,5 ms puis 65 durées de 750 µs (`etape4-repos`) | |
| 6 | voyants quand on touche la lumière (`etape4-lumiere`) | — | s'allument seuls : le panneau pilote ses voyants ; restent éteints : la carte les pilote (cas favorable) | **le voyant suit les appuis tout seul** (allumé, puis éteint ; sans bip : buzzer sur la carte). Trame d'annonce aussitôt l'appui, puis la trame de 500 ms change de forme (4 durées de 3,75 ms) et la garde ; retour à la forme de repos à l'extinction (`etape4-lumiere`, `etape4-lumiere-2`) | |
| 7 | voyants quand on touche « marche » (`etape4-marche`) | — | idem | voyant allumé puis éteint, seul. Trame d'annonce à chaque appui ; **la trame de 500 ms ne change pas** (`etape4-marche`) | |
| 8 | voyants quand on touche la vitesse 1 (`etape4-v1`) | — | idem | V1 sans marche : **rien** (ni voyant, ni trame), comme en marche normale (`etape4-v1`). Avec marche : le voyant V1 s'allume, trame d'annonce puis trame de 500 ms propre à V1 (`etape4-vitesses`) | |
| 9 | voyants quand on touche la vitesse 2 (`etape4-v2`) | — | idem | avec marche : V2 s'allume, V1 s'éteint ; trame de 500 ms propre à V2 (`etape4-vitesses`) | |
| 10 | voyants quand on touche la vitesse 3 (`etape4-v3`) | — | idem | avec marche : V3 s'allume, V2 s'éteint ; trame propre à V3. Puis marche, vitesse engagée : **marche clignote, V3 reste allumée** (marche prolongée, comme en usage normal) ; trame d'annonce, trame de 500 ms inchangée (V3) (`etape4-vitesses`) | |

**Lecture (04/12/2026) : le panneau est le cerveau de l'interface.** Sans la
carte, il gère seul ses voyants et tout l'automate des touches : vitesse refusée
sans marche, une vitesse chasse l'autre, marche prolongée (clignotement) quand
on éteint avec une vitesse engagée. Il annonce chaque appui par une trame
immédiate (67 durées) et répète son état toutes les 500 ms (66 durées) :
lumière et vitesse y figurent ; la marche seule n'y change rien. C'est le cas
défavorable de la grille (le panneau pilote ses voyants) : pour des voyants
synchronisés avec une commande externe, il faudra parler au panneau, ou se
placer entre le panneau et la carte. À trancher à l'étape 6, après avoir vu si
la carte répond sur `D` (étape 5). Résumé des motifs :
`.superpowers/etape4/resume.py <capture>` (local).

**Observation hors procédure (04/12/2026)** : pendant le montage de l'étape 4
(fiche de l'adaptateur retirée de `CN3`, panneau relié à l'adaptateur seul,
filtre retiré, **couvercle du boîtier électronique ouvert**), la hotte a été
branchée par erreur, sans rien toucher : **la carte bipe toutes les 5 à
10 s**, comme une alarme « panneau absent ». Elle attend donc les trames du
panneau ; un module placé entre le panneau et la carte devra continuer à lui en
fournir. Cause : la consigne « hotte débranchée pendant toute l'étape » n'était
pas répétée dans le guidage (corrigé).

**Sortie, dans cet ordre :**
- [x] 1. débrancher l'USB ;
- [x] 2. ouvrir `J2` ; retirer la 10 kΩ si elle a été posée ;
- [x] 3. remettre la fiche de l'adaptateur sur `CN3` ;
- [x] 4. fermer le couvercle et remettre le filtre, sans rien pincer ;
- [x] 5. refaire l'étape 2b, qui se mesure couvercle fermé et filtre remis (ligne
  ajoutée au tableau des nouveaux passages).

Le couvercle et le filtre passent avant l'étape 2b : elle se mesure ainsi, et
repère un câble pincé à la fermeture.

**Photos :**
- [x] Photo montage du panneau seul : `docs/photos/etape4-montage.jpg` (04/12)
- [x] Photo voyants pendant un appui : `docs/photos/etape4-voyants.jpg` (04/12)

## Étape 5 : capture en place

**Date :** 05/12/2026 (à partir de 12 h 41)

**Conditions :**
- [ ] banc validé (tâches 16 et 21 : critères 1, 2 sans l'analyseur, 3 et 6 dans `BANC.md`) ; le critère 4 se fait ici, en ouverture (ci-dessous) ;
- [x] batterie vérifiée (30 min) : modèle et essai notés dans « Installation et instruments » ;
- [x] contrôles de la règle 7 (étapes 1, 2b, 3a) et test du différentiel faits ; différentiel testé le 05/12 à 12 h 40, sonde éteinte ;
- [x] sonde sur son boîtier de mesure, fiche XH 4 br. du câble de sortie enfichée, **sur batterie** (modèle vérifié), `J2` ouvert ; boîtier sur le plan de travail ;
- [x] session réseau par Wi-Fi ; RSSI au boîtier de mesure : −68 dBm (−73 à −66 sur 10 min).

**Ouverture : critère 4 à la cuisine (décision du 04/12/2026).** Hotte en service
au repos, sans toucher au panneau :
`python3 tools/hotte_udp.py enregistre hotte-sonde.local critere4-cuisine "capture tout" --duree 600`.
Verdict : `python3 tools/json_check.py --jsonl <fichier>` sans erreur, trous de `n`
**sous 0,1 %** ; compteurs de la sonde (`debord`, `lignes_perdues`, `sautes`) à +0 ;
RSSI relevé. Sinon, **arrêt** : on traite le Wi-Fi avant les scénarios.

| Critère 4 à la cuisine | Relevé |
|---|---|
| durée, trames reçues | 630 s ; 2 651 lignes émises par la sonde, 1 169 trames reçues sur `D` (`logs/2026-12-05-1242-critere4-cuisine.jsonl`) |
| trous de `n` (%) | **3 lignes manquantes, 0,113 %** (n° 845, 1696, 1904, isolées, sans salve) et une ligne arrivée en retard ; `json_check.py` en compte 7 (il compte en double la ligne en retard) |
| compteurs de la sonde (hausses) | `debord` +0, `lignes_perdues` +0, `sautes` +0 |
| RSSI (min à max) | −73 à −66 dBm (22 relevés) |
| verdict | **seuil de 0,1 % dépassé de peu ; accepté par l'utilisateur le 05/12** (choix 1) : pertes isolées et visibles, chaque scénario est vérifié et refait s'il est touché. Au branchement : une trame d'annonce du panneau ; en 10 min de repos, aucune trame venue de la carte |

Un fichier par scénario, 10 s chacun sauf 7b2, 7c1 et 7c2 (commandes sous le
tableau), dans cet ordre :
`python3 tools/hotte_udp.py enregistre hotte-sonde.local <scénario> "capture tout" --duree 10`,
qui écrit `logs/AAAA-MM-JJ-hhmm-<scénario>.jsonl` ; résumé à suivre avec
`tail -f logs/live.log`. La commande `capture tout` remet le mode `tout` : la
sonde garde en NVS le dernier mode choisi, peut-être `changements`.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | veille (`veille`) | — | un fichier de 10 s | 21 trames d'état de repos, aucune perte (`2026-12-05-1255-veille`) | |
| 2 | marche (`marche`) | — | idem | capture de 60 s (10 s ne laissaient pas le temps du message) ; bip ; une trame d'annonce (67 durées, longues en 16 et 64), trame d'état inchangée (`1257-marche`) | |
| 3 | lumière allumée (`lumiere-on`) | — | idem | lampe allumée, bip ; annonce (longues 4, 10, 16, 52, 58, 64), puis état « lampe » (4, 10, 52, 58) ; une perte 20 s après l'appui (`1258-lumiere-on`) | |
| 4 | lumière éteinte (`lumiere-off`) | — | idem | deux annonces à 70 ms (4, 10, 52, 58 puis 16, 64), retour à l'état de repos (`1259-lumiere-off`) | |
| 5a | vitesse 1 (`v1`) | — | idem | annonce (16, 46, 62, 64), état V1 (46, 62) (`1301-v1`) | |
| 5b | vitesse 2 (`v2`) | — | idem | annonce (16, 46, 48, 60), état V2 (46, 48, 62, 64) ; une perte 19 s après l'appui (`1302-v2`) | |
| 5c | vitesse 3 (`v3`) | — | idem | annonce (16, 44, 60, 64), état V3 (44, 60) (`1304-v3`) | |
| 6 | arrêt (`arret`) : depuis V2 (moteur en marche depuis 10 s au moins) ; appui sur V2 vers 1 s ; moteur arrêté et ⏻ fixe, appui sur « marche » vers 6 s | — | idem ; hotte éteinte, ⏻ éteint, sans clignotement | ⏻ éteint sans clignoter. V2 : annonce (16, 64), état de repos ; « marche » : **même annonce** (16, 64), état inchangé (`1306-arret`) | ⏻ qui clignote : « marche » est partie moteur tournant ; on éteint (V2, puis « marche ») et on refait le scénario |
| 6b | vitesse appuyée **sans** marche (`v-sans-marche`) : marche éteinte, appui sur V2 | — | idem ; pas de bip (étape −1, ligne 1) | rien : ni voyant, ni bip, **ni trame** : c'est le panneau qui garde l'état « marche » (`1307-v-sans-marche`) | une trame sur `D` : la carte reçoit la touche et l'ignore ; aucune trame : c'est le panneau qui garde l'état « marche » |
| 7 | chaque bip entendu (`bip-<touche>`) | — | idem | couvert par 2 à 6 : chaque appui accepté bipe et a sa trame d'annonce ; pas de capture à part | |
| 7b1 | début de la marche prolongée (`prol-debut`) : « marche », V2, 10 s d'attente ; enregistrement lancé, appui sur « marche » vers 2 s | — | un fichier de 10 s ; moteur toujours en V2, ⏻ clignote à 1 Hz, bip (étape −1, ligne 3) | ⏻ clignote, V2 fixe, bip ; annonce (16, 46, 48, 60) puis état V2 inchangé ; **aucune activité à 1 Hz** sur `D` pendant le clignotement : le panneau pilote ⏻ (`1309-prol-debut`, appui à 13 h 09 min 42,6 s, heure du Mac) | trame de « marche » moteur tournant, identique ou non à celle de « marche » moteur arrêté. Une activité à 1 Hz sur `D` pendant le clignotement est un indice que la carte pilote ⏻ (test 4 de l'étape 6) |
| 7b2 | fin de la marche prolongée (`prol-fin`) : lampe allumée, « marche », V2, 10 s d'attente ; enregistrement de 17 min lancé (commande sous le tableau), appui sur « marche » vers 5 s, chronomètre lancé ; plus aucun appui ; vidéo du panneau de 14 min 30 à 16 min | chronomètre ; vidéo | fin vers 15 min ; état final : celui de l'étape −1b, ligne 11 | fin à **14 min 59,1 s** (heure du Mac : appui 13 h 09 min 42,6 s, fin 13 h 24 min 41,7 s) ; moteur : arrêté ; ⏻ : éteint ; lampe : éteinte (elle l'était déjà : écart au protocole, même prolongation que 7b1, capture lancée 1 min après l'appui) ; bip : ☒ oui (vidéo, 34,1 s après 13 h 24 min 07 s) ☐ non ; trame à la fin : ☒ oui ☐ non (annonce 16, 64 puis état de repos) ; Wi-Fi : 2,8 % de lignes perdues sur 17 min, événement de fin entier | test 6 de l'étape 6. Pas de fin à 17 min : nouvel enregistrement (`prol-fin-suite`) et vidéo jusqu'à la fin, 30 min au plus après l'appui |
| 7b3 | vitesse active pendant la prolongation (`prol-vactive`) : « marche », V2, 10 s d'attente ; enregistrement lancé ; « marche » vers 1 s, puis V2 vers 6 s | — | un fichier de 10 s ; moteur arrêté, ⏻ fixe, bip (étape −1, ligne 3) | ⏻ clignote, puis V2 : moteur arrêté, ⏻ fixe ; annonces (16, 46, 48, 60) puis (16, 64), état de repos (`1332-prol-vactive`) | trames de la transition « prolongée → armée » |
| 7b4 | « marche » pendant la prolongation (`prol-marche`) : même départ ; « marche » vers 1 s, puis de nouveau « marche » vers 6 s | — | un fichier de 10 s ; effet relevé à l'étape −1b, ligne 13 (sinon, le noter ici) | ⏻ clignote, puis « marche » : tout s'éteint (voyant de vitesse compris) ; annonce (16, 64), état de repos (`1334-prol-marche`) | trames de cette transition |
| 7b5 | autre vitesse pendant la prolongation (`prol-autre-v`) : même départ ; « marche » vers 1 s, puis V3 vers 6 s | — | un fichier de 10 s ; effet relevé à l'étape −1b, ligne 14 (sinon, le noter ici) | ⏻ clignote, puis V3 : marche normale en V3, prolongation annulée ; annonce (16, 44, 60, 64), état V3. Deux prises, propres l'une autour de « marche », l'autre autour de V3 (`1336-prol-autre-v`, `1338-prol-autre-v-2`) | trames de cette transition |
| 7c1 | repos moteur tournant (`repos-v2`) : « marche », V2, lampe allumée, 10 s d'attente ; enregistrement de 60 s, **sans aucun appui** | — | un fichier de 60 s : trames périodiques, ou silence | réceptions en 60 s : environ 120 (113 lignes reçues, 8 perdues) ; période : 0,5 s ; une seule trame d'état (lampe et V2) | test 5 de l'étape 6 |
| 7c2 | repos armé (`repos-arme`) : « marche » seule (⏻ fixe, moteur arrêté), lampe éteinte ; 60 s sans appui | — | idem | réceptions en 60 s : environ 120 ; période : 0,5 s ; trame **identique à la hotte éteinte** : l'état « armée » ne passe pas sur `D` | test 5 : armée ou éteinte, l'automate doit le savoir pour choisir la séquence |
| 8 | panneau déconnecté (`panneau-off`) : **hotte débranchée**, filtre retiré (si cela ouvre le boîtier : 5 min d'attente), fiche du panneau retirée de l'embase ; couvercle fermé et filtre remis (règle 5), étape 2b si le boîtier a été ouvert ; puis hotte rebranchée | — | on voit si la carte émet seule | **aucune trame en 90 s** (un parasite de 3 durées au branchement) ; la ligne passe du bas (hotte débranchée) au **haut** au branchement : la carte tient `D` au repos ; **un bip toutes les 5 s** (`1345-panneau-off`) | |
| 8b | après `panneau-off` : **hotte débranchée**, filtre retiré (si cela ouvre le boîtier : 5 min d'attente), fiche du panneau remise sur l'embase ; couvercle fermé et filtre remis (règle 5), étape 2b si le boîtier a été ouvert | visuel | à la remise sous tension, le panneau marche comme avant (étape 2c) | fiche remise hotte débranchée, filtre remis ; le panneau marche comme avant | |
| 9 | compteurs de la sonde après la série : `debord`, `lignes_perdues`, `sautes` | — | 0 partout | `debord` 0, `lignes_perdues` 0, `sautes` 0 (7 439 réceptions sur la séance) | sinon on refait le scénario |

**Lignes 7b et 7c (ajout du 28/09).** Départ de chaque ligne : hotte éteinte
(⏻ éteint). Entre deux lignes, on revient à l'état éteint au panneau : vitesse
active, moteur arrêté (⏻ fixe), puis « marche ». Jamais « marche » moteur
tournant : elle lance la prolongation. Deux commandes changent :
- 7b2 : `python3 tools/hotte_udp.py enregistre hotte-sonde.local prol-fin "capture changements" --duree 1020`.
  Le mode `changements` garde le fichier petit si la carte répète ses trames.
  En mode `tout`, un trafic continu donnerait jusqu'à 90 Mo en 17 min
  (100 lignes par seconde). Une réception identique à la précédente n'est pas
  émise, mais elle se voit dans `etat.capture.rep_en_cours`. La ligne suivante
  remet `capture tout` ;
- 7c1 et 7c2 : `python3 tools/hotte_udp.py enregistre hotte-sonde.local <scénario> "capture tout" --duree 60`.

Pendant les 17 min de 7b2, on reste dans la pièce (règle 12). La batterie est
chargée avant la séance.

Captures versées dans `captures/`, une par scénario (l'outil refuse un fichier
qui contient une clé) :
- [ ] `python3 tools/verse_capture.py logs/<fichier>.jsonl etape5-<scénario>`

**Photos :**
- [x] Photo sonde sur le boîtier de mesure, sur batterie : `docs/photos/etape5-sonde.jpg` (05/12)

**Sortie :**
- [ ] un fichier par scénario, versé dans `captures/` ;
- [ ] les compteurs de la sonde sans perte ni débordement ;
- [ ] fin de séance : hotte débranchée, sonde et batterie retirées avant toute cuisson (règle 13).

**Lecture du 05/12/2026 :**
- **`D` est à sens unique, du panneau vers la carte.** En 10 min de repos, dans
  tous les scénarios et carte seule (90 s), aucune trame ne vient de la carte :
  ni réponse, ni accusé, ni démarrage. Elle tient seulement la ligne haute au
  repos et bipe toutes les 5 s sans le panneau.
- **Le panneau fait tout l'automate** : il refuse la vitesse sans marche, fait
  clignoter ⏻, compte les 15 min de la prolongation (fin à 14 min 59,1 s) et
  annonce la fin comme un appui.
- **Ce que porte la trame d'état** (toutes les 500 ms) : la lampe et la vitesse
  du moteur. **Pas « armée » ni « prolongée »** : l'automate du module devra les
  tenir lui-même, en comptant les appuis.
- **Chaque appui accepté** donne une trame d'annonce (67 durées) suivie de la
  nouvelle trame d'état ; un appui refusé (vitesse sans marche) ne donne rien.
- **Wi-Fi** : très variable d'un quart d'heure à l'autre (0,11 % pendant le
  critère 4, 2,8 % pendant 7b2, 3 à 5 % sur les dernières captures) ; chaque
  perte se voit, et chaque événement a au moins une prise sans trou dans sa
  fenêtre de 2 s.
- **Captures non versées dans `captures/`** : `verse_capture.py` les copie telles
  quelles, avec l'adresse IP de la sonde (champ `de`, bloc `reseau`) ; à
  anonymiser avant tout versement (outil à compléter). Elles restent dans
  `logs/` (local).

## Étape 5b : validation croisée à l'analyseur

> **Renvoyée à la phase 7b (07/12/2026).** Le décodage est prouvé par 5 014
> sommes de contrôle justes ; l'analyseur servira à comparer la forme de nos
> trames à celle de l'original ([AVENANT-VOIE-E.md](AVENANT-VOIE-E.md) §9).

Obligatoire avant l'étape 6.

**Date :**

**Conditions :**
- [ ] différentiel testé avant de poser l'analyseur (tableau plus haut), puis hotte débranchée ;
- [ ] hotte débranchée pour poser les pinces : masse de l'analyseur **d'abord**, sur `TP−` ;
- [ ] voie 1 sur la sortie de l'étage d'écoute, le même nœud que GPIO6 (3,3 V) ;
- [ ] voie 2 sur `TP_Dp` à travers le diviseur (WIRING.md §8) : ☐ 47k/68k (`+` = 5 V) ☐ 100k/33k (`+` = 12 V) ;
- [ ] Mac sur batterie, sans aucun autre câble (règle 8), analyseur **en USB direct** (pas d'isolateur ADuM3160 : limité au Full Speed, il bride l'échantillonnage) ;
- [ ] USB de l'analyseur branché au Mac **hotte encore débranchée**, après les pinces (règle 4) ; puis hotte branchée ;
- [ ] PulseView, fréquence d'échantillonnage : ____ ;
- [ ] la sonde enregistre en même temps, par le Wi-Fi : `python3 tools/hotte_udp.py enregistre hotte-sonde.local etape5b-<scénario> "capture tout" --duree 10` (fichier : ____).

L'analyseur FX2 est numérique : il ne mesure pas de tension. Le niveau bas de
`D` (lignes 4 et 5) se juge donc fonctionnellement ; une mesure chiffrée, à
l'oscilloscope, est optionnelle.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | voie 1 : durées de la sonde contre celles de l'analyseur | — | écart de ±2 µs au plus, plus le quantum de 1 µs | | |
| 2 | voie 1 : trames décodées par la sonde et par l'analyseur | — | identiques | | |
| 3 | écarts entre réceptions (`t_us`) contre l'analyseur | — | quelques dizaines de µs | | |
| 4 | niveau bas de `D` pendant les trames du panneau | — | jugement fonctionnel : lignes 1 et 2 concluantes, capture propre, chaque impulsion de la voie 2 retrouvée sur la voie 1 ; si mesuré : sous 0,6 V | | sinon : relever le seuil (`R_be`, WIRING.md §5), puis refaire l'étape 5 |
| 5 | niveau bas de `D` pendant les trames de la carte | — | idem | | idem |
| 6 | voie 2 : temps de montée de `D` | — | c'est la tolérance de la voie 2 | | |

Instrument qui a donné les niveaux des lignes 4 et 5 : ☐ jugement fonctionnel
(analyseur) ☐ oscilloscope : ____.

Captures de la sonde versées dans `captures/` :
- [ ] `python3 tools/verse_capture.py logs/<fichier>.jsonl etape5b-<scénario>`

**Fin de séance, dans cet ordre (règle 8) :**
- [ ] 1. débrancher la hotte ;
- [ ] 2. retirer l'analyseur (USB et pinces) ;
- [ ] 3. ensuite seulement, rebrancher le chargeur du Mac.

**Photos :**
- [ ] Photo montage de l'analyseur : `docs/photos/etape5b-analyseur.jpg`
- [ ] Photo capture PulseView (copie d'écran) : `docs/photos/etape5b-pulseview.png`

**Sortie :**
- [ ] critères de la voie 1 remplis, niveaux bas jugés (lignes 4 et 5) : étape 6 permise ;
- [ ] le cas échéant : seuil relevé (`R_be` = ____) et étape 5 refaite.

## Étape 6 : décodage et choix de l'architecture

**Date :** 05/12/2026 (décodage ; panneau pas encore ouvert)

**Conditions :** captures des étapes 5 et 5b ; `tools/analyse.py`.

**Ouverture du panneau (ajout du 04/12/2026)**, hotte débranchée depuis 5 min,
avant le choix de l'architecture : déposer le panneau sans forcer (il est vissé),
photographier ses deux faces, relever les références des puces, et répondre à
une question : **la détection tactile est-elle une puce à part, avec une sortie
numérique par touche vers le microcontrôleur ?** Si oui, la voie C peut
« appuyer » sur ces sorties, sans toucher aux électrodes. Raison : l'étape 4 a
montré que le panneau pilote ses voyants et tient l'état de l'interface.

| Panneau ouvert | Relevé |
|---|---|
| photos des deux faces (`etape6-panneau-*.jpg`) | 05/12 : `etape6-panneau-face.jpg`, `etape6-panneau-dos.jpg` ; carte `AH60EC-SC`, déposée par 2 vis au châssis puis 4 vis de couvercle, ni colle ni résine |
| microcontrôleur (référence) | une seule puce, `IC1`, boîtier à 16 pattes (SOP-16) ; inscriptions illisibles sur les photos (gros plan à faire) ; connecteur de programmation `PRO` à 4 pastilles à côté : microcontrôleur à mémoire flash |
| puce tactile séparée ? référence | **non** : pas d'autre puce ; la détection tactile est faite par `IC1` lui-même. Électrodes : un **ressort** par touche (`K1` à `K5`, environ 4 cm de course), qui plaque un diffuseur contre la vitre, autour d'une LED (`LED1` à `LED5`) |
| sorties par touche (broches, niveaux au repos et à l'appui) | aucune sortie numérique par touche : les pastilles des ressorts vont droit à `IC1` ; les 5 LED passent chacune par une résistance de 1 kΩ (`R2`, `R4` à `R7`) |
| connecteur vers `CN3` : pistes vers le microcontrôleur (TX seul, ou aussi une entrée ?) | `CN1` 3 broches (`−`, `D`, `+`) ; `D` passe par **`R1` = 1 kΩ** vers `IC1` (sortie, ce qui borne un courant de conflit à environ 5 mA) ; `R3` (150 Ω) non posée ; `E1` 100 µF/16 V ; `CN2` « LED » à 2 broches, non équipé |

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | seuil de silence choisi après coup (`analyse.py trames --silence`) | µs | | 5 000 µs (seuil de la sonde) ; les trames sont séparées d'elles-mêmes par environ 447 ms de repos ; le bas de 9 ms de l'en-tête tombe dans ce silence (`PROTOCOL.md` §2) | |
| 2 | `analyse.py auto` : hypothèse retenue et taux d'erreur | — | UART (débits bas de 300 à 1 200 bauds compris, repos bas compris), distance d'impulsion (type WTC6534), ou Manchester | `auto` retient à tort un UART à 2 400 bauds (0 erreur sur un signal presque carré) ; codage réel : **distance d'impulsion**, T = 750 µs, « 0 » = espace de 1 T, « 1 » = espace de 5 T, en-tête 9 ms + 4,5 ms (famille NEC), 32 bits poids fort d'abord, somme de contrôle ; 5 625 trames, 5 625 sommes justes | |
| 3 | `analyse.py diff` : bits de chaque touche et de chaque état | — | | octet 0 : `0x48` lampe, `0x01` annonce ; octet 1 : `0x00` ; octet 2 : vitesse (`0x00`, `0x02`, `0x03`, `0x04`) ; octet 3 : somme (`PROTOCOL.md` §3 et §5) | |
| 4 | test 1 : après le relâchement, la trame revient-elle à « aucune touche » ? | — | oui : la carte détient l'état de la hotte | **non** : après l'annonce, la trame garde le nouvel état. C'est le **panneau** qui détient l'état (étape 4 : il le tient sans la carte) | |
| 5 | test 2 : la carte répond-elle après chaque trame ? Avec quel délai ? | — | | **non, jamais** : aucune trame de la carte, dans aucun scénario | |
| 6 | test 3 : y a-t-il des silences plus longs qu'une trame, où l'on pourrait injecter ? | — | | oui : environ 447 ms de repos entre deux trames (90 % du temps) ; mais la ligne est tenue haute activement (3c) | |
| 7 | test 4 : la carte émet-elle son état ou un paquet de voyants ? | — | | **non** : la carte n'émet rien | |
| 8 | test 5 : au repos sans appui (7b2, 7c1, 7c2), la carte répète-t-elle son état ? Avec quelle période ? | s | trames périodiques qui portent l'état (moteur, vitesse, ⏻, lampe), ou silence | oui, **par le panneau**, toutes les 500 ms : lampe et vitesse ; **ni ⏻, ni armée, ni prolongée** | répété : au démarrage, le module du produit relira l'état sur `D` avant de publier. Silence : l'état ne se relit pas par `D` ; la parade (lecture d'état annexe) est à cadrer au sous-projet 2 |
| 9 | test 6 : la fin de la marche prolongée laisse-t-elle une trame sur `D` (7b2) ? | — | | **oui** : annonce `01 00 00 01`, puis l'état éteint, à 14 min 59,1 s (le panneau compte la durée) | oui : le module du produit lira la fin sur le bus ; non : il la verra à la répétition suivante de l'état (test 5), ou, sans répétition, par la lecture d'état annexe (arrêt du moteur ; spec du produit, §5.9) |

**Voies ouvertes après l'ouverture du panneau (05/12/2026).** La puce `IC1` est
une **SinOne SC92F8371M** (cœur 8051, 8 Ko de flash, tactile capacitif intégré,
programmation par 2 fils `CLK`/`DIO`, sortie sur `PRO`) : pas de puce tactile à
part, pas de sortie par touche. Trois voies gardent des voyants synchronisés :

| Voie | Principe | Inconnue principale | Réversible |
|---|---|---|---|
| C | un PhotoMOS par touche, sur la pastille du ressort, ajoute une capacité quand le module « appuie » ; programme d'origine intact | fiabilité de l'imitation (le tactile se recalibre) | oui (5 ou 6 fils à dessouder) |
| D | notre propre carte de panneau, mêmes ressorts, LED et vitre ; elle émet les trames de `PROTOCOL.md` | conception d'un circuit, tactile à refaire | oui (carte d'origine rangée) |
| E | reprogrammer la puce : notre programme refait tout l'original et reçoit les ordres du module par un fil | tactile écrit par nous (sans la bibliothèque du fabricant), outils Windows | oui (puce d'origine dessoudée et gardée) |

Faits établis pour E (manuel SC LINK v1.3) : le logiciel SOC PRO51 programme,
vérifie, efface et contrôle une puce vide, mais **ne la lit pas** ; le chiffrement
(« 加密 ») y est coché d'office : le programme d'origine ne peut pas être
sauvegardé. Outils sous Windows seulement ; Keil gratuit limité à 2 Ko (supposé :
SDCC sous macOS pour compiler, SOC PRO51 pour programmer). Un ST-Link ne convient
pas (protocole propre à SinOne).

Ordre décidé avec l'utilisateur (05/12) : **essai gratuit de C d'abord** (panneau
seul alimenté par la sonde, hotte débranchée : une petite capacité sur la pastille
d'un ressort fait-elle réagir la touche ?) ; préparation de E en parallèle
(relevé électrique des voyants à l'analyseur, cartographie des broches de `IC1`,
achats groupés, spec §6.9).

**Mise à jour du 05/12/2026 : voie C écartée par l'utilisateur.** La suite est
la voie E (D en réserve) ; l'essai de C n'est pas fait. Achats : spec §6.9.

### Décision de l'étape 6

Entrées (en croisant avec l'étape 4) :

| Entrée | Source | Relevé |
|---|---|---|
| voyants du panneau seul quand on touche | étape 4 | ☒ s'allument seuls ☐ restent éteints ☐ étape sautée : seul le test 4 renseigne |
| état ou paquet de voyants émis par la carte | test 4 | ☐ oui ☒ non |
| `D` en drain ouvert ou en push-pull | étapes 3c et 5b | push-pull probable (3c : 0,07 V de chute sous 47 kΩ) ; 5b à faire |
| silences exploitables | test 3 | oui, environ 447 ms entre deux trames |
| trafic continu, ou réponse attendue dans un délai court | étape 3b, tests 2 et 3 | une trame d'état toutes les 500 ms ; aucune réponse |
| le panneau s'ouvre ; il est résiné | étape 0 | pas encore ouvert (vissé) : ouverture prévue en tête de cette étape |
| échelle de résistances au lieu d'un bus de données | étape 3b | non : bus de données |

Règle de choix (§4 de la spec) :

| Résultat de la reconnaissance | Choix | ☐ |
|---|---|---|
| **la carte pilote les voyants** (voyants éteints à l'étape 4, ou paquet de voyants émis par la carte), `D` en drain ouvert avec des silences exploitables | **A** | ☐ |
| **la carte pilote les voyants**, mais trafic continu, réponse attendue dans un délai court, ou `D` en push-pull | **B** | ☐ |
| **le panneau pilote ses voyants** (il les allume seul et la carte n'émet aucun état), ou `D` unidirectionnel sans état renvoyé | **C**, si le panneau s'ouvre | ☒ (les deux conditions sont réunies) |
| le panneau pilote ses voyants **et** il est résiné | pas de solution propre qui respecte la contrainte des voyants : on en rediscute avec l'utilisateur, faits en main | ☐ |
| échelle de résistances au lieu d'un bus de données | **A**, avec une résistance commutée vers `−`, si la carte pilote les voyants | ☐ |

**Choix retenu :** ☐ A ☐ B ☐ C ☐ aucune (on en rediscute avec l'utilisateur) — panneau ouvert le 05/12 (ni colle ni résine) : **E** (reprogrammer la puce du panneau), C écartée par l'utilisateur le 05/12, D en réserve

**Argumentaire** (critère 3 du §1) :

> Faits (05/12/2026) : sans la carte, le panneau allume seul ses voyants et tient
> tout l'automate (étape 4) ; `D` va du panneau vers la carte seulement, la carte
> n'émet jamais (étape 5, tests 2, 4 et `panneau-off`) ; le panneau répète son état
> toutes les 500 ms (test 5). Règle appliquée : ligne C. A et B sont exclues : même
> si la carte obéissait à une trame injectée (non vérifié ; supposé contredit par la
> trame d'état suivante du panneau), les voyants du panneau ne suivraient pas
> (critère éliminatoire du cadrage). Incertain :
> le panneau s'ouvre-t-il, et sa détection tactile se laisse-t-elle actionner
> proprement (puce à part avec sortie par touche, ou électrodes) ; push-pull à
> confirmer en 5b.

**Avenant d'injection**, écrit quel que soit le choix, chiffré d'après
`PROTOCOL.md`, et relu par l'utilisateur avant l'étape 7 :

| Valeur fixée par l'avenant | Valeur |
|---|---|
| syntaxe de `injecte` | |
| durée basse maximale par impulsion (`bas_max_us`) | |
| durée totale maximale par trame (`total_max_us`) | |
| silence minimal avant d'émettre (`silence_min_us`) | |
| attente maximale (`attente_max_ms`) | |
| délai minimal entre deux changements d'état du moteur (`delai_min_ms`, d'après l'étape −1, ligne 10) | |
| séquence d'arrêt de l'étape 7 : signe qui confirme l'arrêt du moteur avant « marche » (trame d'état de la carte, ou constat de l'utilisateur) et attente maximale de ce signe | |
| pour B : le mode relais ; pour C : le prototype PhotoMOS | |

**Sortie :**
- [x] `docs/PROTOCOL.md` est rédigé (05/12) ;
- [x] le choix est argumenté ci-dessus, et pour E dans [AVENANT-VOIE-E.md](AVENANT-VOIE-E.md) §1 (07/12) ;
- [x] l'avenant est écrit (lien : [AVENANT-VOIE-E.md](AVENANT-VOIE-E.md), 07/12 ; il remplace l'avenant d'injection ci-dessus, dont les durées se fixent à son essai 3) ;
- [x] l'avenant est relu par l'utilisateur (date : 07/12/2026, validé).

## Étape 7 : premier essai d'injection

> **Remplacée par la voie E (07/12/2026).** Le panneau étant reprogrammé, cette
> étape n'a plus lieu. À sa place : l'essai 3 de [AVENANT-VOIE-E.md](AVENANT-VOIE-E.md)
> §7, la sonde à la place du panneau devant la carte seule.

**En présence de l'utilisateur** (règle 11), sous tension, sonde sur batterie. L'utilisateur se
tient à portée de la fiche, voit le panneau, et débranche au moindre doute.

**Date :**

**Conditions :** choix ☐ A ☐ B ☐ C ; avenant relu ; ☐ critère 5 du banc validé
(collision détectée et émission arrêtée, `BANC.md`).

Préparation (choix A) :

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | différentiel testé, hotte dans son état précédent (tableau plus haut), puis hotte débranchée | — | lumière éteinte par T | | sinon **ARRÊT** |
| 2 | hotte débranchée : étage d'injection monté (WIRING.md §6), contrôles avant pose faits ; voie 2 de l'analyseur sur `TP_Dp` par le diviseur, masse d'abord sur `TP−` | visuel | | | |
| 3 | USB branché, `injection monte 1` envoyé | — | réponse `ok` | | |
| 4 | charger les valeurs de l'avenant : `injection regle <nom> <valeur>` (USB, hotte débranchée), une commande par valeur | — | chacune acceptée | | refusée (hors bornes) : l'avenant sort de l'enveloppe de sécurité du firmware, on le revoit |
| 5 | `config` : valeurs de l'avenant chargées | — | égales à celles de l'avenant | | sinon on corrige avant d'aller plus loin |
| 6 | USB débranché, sonde passée sur batterie | visuel | | | |
| 7 | contrôles de la règle 7 à jour (étape 2b refaite si le boîtier a été ouvert) ; Mac sur batterie, sans aucun autre câble | — | | | |
| 8 | hotte branchée ; `injection on` envoyé par `hotte_udp.py`, depuis un terminal, après la confirmation que l'utilisateur tape lui-même : « je suis devant la hotte » (jamais un script ni un agent) | — | injection armée | | |
| 9 | niveau bas obtenu par l'injection, pendant les premiers essais | — | jugement fonctionnel : la carte réagit (bip), et l'impulsion se retrouve sur la voie 2 de l'analyseur et dans `relu_us` de l'événement `injection` ; si mesuré (oscilloscope) : sous 0,8 V | | sinon : on arrête, `injection off`, hotte débranchée, puis 470 Ω remplacées par 220 Ω |

Instrument qui a donné le niveau de la ligne 9 : ☐ jugement fonctionnel
☐ oscilloscope : ____.

Analyseur : pinces puis USB posés hotte débranchée (règle 4) ; fin de séance
comme à l'étape 5b : hotte débranchée, analyseur retiré, puis seulement le
chargeur du Mac (règle 8).

Essais, dans cet ordre, **20 fois sur 20 chacun**. Chaque essai se compte par son
événement `injection` (même `id` que la commande, résultat `ok`). Le firmware
impose le délai minimal entre deux changements d'état du moteur. Une case par
essai : « Essais réussis » si l'on entend le bip, voit l'effet (lumière ou
moteur) et retrouve la trame sur le bus ; « Voyants qui suivent » si **le voyant
du panneau change** comme il faut.

**L'arrêt** est une séquence de deux injections : la vitesse active, puis
« marche ». « Marche » ne part qu'après **la confirmation de l'arrêt du
moteur**, par le signe que fixe l'avenant (trame d'état de la carte si elle en
émet, sinon constat de l'utilisateur : voyant de vitesse éteint, ⏻ fixe, moteur
silencieux), et au moins `delai_min_ms` après la première injection.
**Jamais « marche » moteur tournant** : elle lancerait la marche prolongée
(⏻ clignote). Un essai compte deux événements `injection`. Il est réussi si
les deux sont `ok` et si la hotte finit éteinte : moteur arrêté, ⏻ éteint,
sans clignotement, lampe inchangée. Si ⏻ clignote, c'est un échec : on revient
à l'état éteint au panneau (vitesse active, puis « marche ») et on note la
cause.

| Action | Essais réussis | Voyants qui suivent | Total |
|---|---|---|---|
| touche lumière | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ____ / 20 |
| vitesse 1 | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ____ / 20 |
| vitesse 2 | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ____ / 20 |
| vitesse 3 | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ____ / 20 |
| « marche » puis une vitesse | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ____ / 20 |
| arrêt : vitesse active, arrêt du moteur confirmé, puis « marche » (depuis V1, V2 et V3 à tour de rôle) | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ ☐☐☐☐☐ | ____ / 20 |

Fichiers d'enregistrement des essais : ____.

**Si le choix est B** (on suit l'avenant) :
- [ ] voie 2 montée (WIRING.md §7), hotte débranchée ;
- [ ] hotte débranchée, filtre retiré (sans ouvrir le boîtier) : `J1` ouvert ; filtre
  remis avant de rebrancher (règle 5) ;
- [ ] mode relais transparent : le panneau marche à travers la sonde ;
- [ ] puis mêmes injections (tableau ci-dessus) et même critère.

**Si le choix est C** (on suit l'avenant) :
- [ ] prototype PhotoMOS sur une touche ; le critère porte sur la touche prototypée.

**Photos :**
- [ ] Photo étage d'injection monté : `docs/photos/etape7-injection.jpg`

**Sortie :**
- [ ] 20 fois sur 20 pour chaque action, et les voyants du panneau suivent ;
- [ ] aucun comportement anormal de la carte ;
- [ ] le vrai panneau fonctionne toujours après l'essai (chaque touche) ;
- [ ] `injection off` ; entre deux sessions, sonde et batterie retirées, `J1` fermé
  (règle 13).

## Mesure M1 pour le produit : radio comparative, hotte débranchée (ajout du 28/09)

> **Renvoyée à la phase 7e (07/12/2026)**, avant le dessin du boîtier
> ([AVENANT-VOIE-E.md](AVENANT-VOIE-E.md) §9).

Elle prépare le sous-projet 2 et ne conditionne aucune étape de la
reconnaissance (spec §6, « Mesure M1 »). On la fait avant le dessin du boîtier
et avant tout achat de carte.

**Date :**

**Conditions :**
- [ ] hotte **débranchée pendant toute la séance** (débranchée à : ____), fiche à vue ; boîtier ouvert après 5 min ;
- [ ] sonde (modèle : ____) seule, hors du boîtier de mesure, sur sa batterie vérifiée, dans un sachet non métallisé ;
- [ ] point d'accès noté dans « Installation et instruments » ; personne ne passe entre lui et la hotte pendant les relevés.

Une commande par position, 30 s après avoir posé la sonde et refermé :
`python3 tools/hotte_udp.py enregistre hotte-sonde.local m1-<position> "json reseau 10000" --duree 180`.
Médiane du RSSI d'un fichier :

```
python3 -c 'import json,sys,statistics as s
v=[l["l"]["wifi"]["rssi_dbm"] for l in map(json.loads,open(sys.argv[1])) if l["l"].get("t")=="reseau" and (l["l"].get("wifi") or {}).get("rssi_dbm") is not None]
print(len(v),"releves ; mediane",s.median(v),"dBm ; min",min(v),"; max",max(v)) if v else print("aucun releve")' logs/<fichier>.jsonl
```

Les fichiers restent dans `logs/` : seules les médianes vont dans ce journal.

| # | Mesure | Calibre | Attendu | Relevé | Décision |
|---|---|---|---|---|---|
| 1 | P0 (`m1-p0`) : sous la hotte, sur un support isolant posé sur la plaque éteinte et froide, environ 10 cm sous le filtre, à l'aplomb du boîtier électronique, bord de l'antenne vers l'avant de la hotte | RSSI Wi-Fi, médiane sur 3 min | 15 relevés au moins | médiane ____ dBm (min ____, max ____) | |
| 2 | P1a (`m1-p1a`) : dans le boîtier, à l'emplacement prévu du module (quart haut-droit), bord de l'antenne vers l'avant de la hotte ; couvercle fermé, filtre remis, aucun câble sortant | idem | | | aucun relevé : Wi-Fi perdu, la ligne 8 décide |
| 3 | P1b (`m1-p1b`) : même endroit, bord de l'antenne vers le bas (vers le filtre) | idem | | | idem |
| 4 | P0 de nouveau (`m1-p0bis`), comme à la ligne 1 | idem | à 3 dB au plus de la ligne 1 | | plus de 3 dB : série à refaire |
| 5 | *facultatif :* P1, meilleure orientation, couvercle fermé, **filtre retiré** (`m1-p1-sansfiltre`) | idem | | | dit si le filtre est la principale barrière |
| 6 | *facultatif, boîtier ouvert :* quart haut-droit photographié avec une règle en plastique, posée sans toucher la carte ni les zones interdites, dans deux directions (`docs/photos/m1-volume.jpg`) | photo | | | volume libre pour le dessin du boîtier ; évite une ouverture de plus |
| 7 | `A` = ligne 1 − meilleure des lignes 2 et 3 | dB | | `A` = ____ dB ; orientation retenue : ____ | |
| 8 | `R_T` : RSSI moyen du lien Thread vers le routeur de bordure, lu par la C6 du banc Matter en MED (`parent_rssi`), médiane sur 3 min, en P0 ; ou directement en P1 si la C6 du banc peut y être posée | dBm | | `R_T` = ____ dBm, en ☐ P0 ☐ P1 (date du banc : ____) | en attente tant que le banc Matter n'est pas prêt |
| 9 | `M` = ligne 8 − `A` + 104 (mesure en P0), ou ligne 8 + 104 (mesure directe en P1) | dB | | `M` = ____ dB | tableau ci-dessous |

| Marge `M` | Décision | ☐ |
|---|---|---|
| plus de 20 dB | SuperMini violette gardée ; routeur Thread par défaut | ☐ |
| de 10 à 20 dB | SuperMini gardée, en MED ; essai de 48 h du lien avant de figer le boîtier | ☐ |
| moins de 10 dB, ou Wi-Fi perdu en P1 sans mesure Thread directe | carte à antenne déportée (par exemple XIAO ESP32-C6, u.FL) vers une partie non métallique ; M1 refaite avec elle | ☐ |

À moins de 3 dB d'un seuil : série refaite ; si l'écart demeure, la branche la
plus prudente.

**Fin de séance, hotte toujours débranchée :**
- [ ] sonde, batterie et sachet retirés du boîtier et comptés ;
- [ ] couvercle fermé, filtre remis, sans rien pincer ;
- [ ] étape 2b refaite si l'adaptateur est posé (tableau des nouveaux passages) ;
- [ ] sonde remise sur le boîtier de mesure dans le même sens, si elle en venait.

**Sortie :**
- [ ] `A` et `M` notées ; carte décidée (tableau ci-dessus).

## Critères de sortie du sous-projet

- [ ] 1. **Protocole documenté** dans `docs/PROTOCOL.md` : couche physique
  (tension de `+`, niveau de repos, niveau bas de chaque émetteur, jugé à
  l'étape 5b, drain ouvert ou push-pull, pull-up et son côté), codage, trame de
  chaque action, qui détient l'état et qui pilote les voyants ; **validé par la
  capture croisée de l'étape 5b**.
- [ ] 2. **Injection prouvée** : lumière, chaque vitesse, « marche » puis vitesse,
  arrêt (vitesse active, arrêt du moteur confirmé, puis « marche »), 20 fois sur
  20 chacune, et les voyants du panneau suivent (avec C : la touche prototypée).
- [ ] 3. **Architecture du produit choisie** et argumentée ci-dessus, ou constat
  argumenté qu'aucune ne respecte la contrainte des voyants.
