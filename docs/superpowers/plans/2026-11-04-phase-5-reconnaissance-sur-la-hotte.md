# Phase 5 : reconnaissance sur la hotte

Feuille de route : [../specs/2026-11-04-feuille-de-route.md](../specs/2026-11-04-feuille-de-route.md).
Le journal qui fait foi est [RECONNAISSANCE.md](../../RECONNAISSANCE.md) ; les
étapes sont décrites dans [SPEC-RECONNAISSANCE.md](../../SPEC-RECONNAISSANCE.md) §6,
et la sécurité dans [SECURITE.md](../../SECURITE.md). Jamais de 230 V touché sous
tension : hotte débranchée, et 5 minutes d'attente avant d'ouvrir.

### Tâche 1 : Étapes −1 et −1b : observation d'usage

- [x] Étape −1 : tableau des comportements rempli (27/09)
- [x] Étape −1b : lignes 11 à 14 de la marche prolongée (03/12)

### Tâche 2 : Étape 0 : photos, inventaire et cheminements

- [x] Connectique de `CN3` : XH (28/09)
- [x] Longueurs relevées (03/12)
- [-] Le panneau s'ouvre, ou il est résiné : reporté à l'étape 6 (boîtier vissé, pas ouvert ; seulement si C devient nécessaire)
- [x] Cheminement choisi, avec une photo (03/12) : trou latéral existant, sans agrandissement (essai à blanc du 03/12) ; boîtier de mesure sur le placard

### Tâche 3 : Étape 1 : test d'isolation

- [x] Feu vert pour construire l'adaptateur (28/09)

### Tâche 4 : Câble de sortie et adaptateur (FABRICATION §7, §8 et §9.1)

- [x] Câble de sortie (2,50 m mesurés à l'étape 0, plus la marge ; Kapton dans la hotte, tresse partout, faisceau à plat au trou latéral)
- [x] Adaptateur
- [x] Contrôles avant la première mise sous tension (WIRING §12, lignes 1 à 10) (04/12 ; ligne 8 visuelle à la pose, ligne 10 remplacée par les cavités deux à deux)

### Tâche 5 : Étape 2 : adaptateur et boîtier en place

- [x] Étape 2b : isolation revérifiée depuis les points de test (04/12)
- [x] Étape 2c : essai à vide (04/12)
- [x] Photos du montage dans le journal (04/12)

### Tâche 6 : Étape 3 : mesures au multimètre

- [x] 3a : fuite en charge, avant tout Mac ou analyseur (04/12 : 0,12 mA ; `−` flottant, étape 1 ligne b démentie)
- [x] 3b : tensions (04/12 : `+` 4,99 V ; `D` haut avec trafic continu)
- [x] 3c : test du pull-up (04/12 : `D` tenu haut activement, push-pull ou pull-up de 2 kΩ au plus)

### Tâche 7 : Étape 4 : panneau seul, hotte débranchée

- [x] On sait qui pilote les voyants (04/12 : le panneau, seul ; il émet son état toutes les 500 ms ; la carte bipe sans lui)

### Tâche 8 : Étape 5 : capture en place

- [x] Préalable : critère 4 **à la cuisine, en ouverture de l'étape 5** (05/12 : 0,113 %, trois pertes isolées, accepté par l'utilisateur) (décision du
  04/12/2026, remplace les dix minutes de `krona` au bureau, BANC.md §8.4) : sonde en
  place, hotte en service au repos, 10 min d'enregistrement du trafic du panneau
  (une trame toutes les 500 ms, étape 4) ; trous de `n` côté Mac **sous 0,1 %**, et
  côté sonde `debord`, `lignes_perdues`, `sautes` à +0. Sinon, arrêt et Wi-Fi à traiter
  (BANC.md §7, « Critère 4 : Wi-Fi (tâche 21) »). Raison : seul le lien radio de la
  cuisine reste à prouver ; la sonde n'a rien perdu ni au banc 16 (USB) ni le 10/11
  (Wi-Fi, +0 côté sonde)
- [x] Scénarios capturés, dont la marche prolongée et le repos sans appui (05/12 : `D` à sens unique, du panneau vers la carte ; captures dans `logs/`, versement après anonymisation)
- [-] Renvoyé à la phase 7b, où ces captures deviennent les références de P5 et se versent avec elles ([AVENANT-VOIE-E.md](../../AVENANT-VOIE-E.md) §9) : anonymiser `verse_capture.py` (champ `de` et adresse du bloc `reseau` remplacés par des valeurs de documentation), puis verser les captures de l'étape 5

### Tâche 9 : Étape 5b : validation croisée à l'analyseur

- [-] Captures de la sonde et de l'analyseur concordantes : renvoyé à la phase 7b, où l'analyseur compare la forme de nos trames à celle de l'original ; le décodage est déjà prouvé par 5 014 sommes de contrôle justes (07/12)

### Tâche 10 : Étape 6 : décodage et choix de l'architecture

- [x] Ouvrir le panneau, hotte débranchée (ajout du 04/12/2026, préalable au choix ; fait le 05/12, ligne « Panneau ouvert » plus bas) :
  photos des deux faces, références des puces, et surtout la **puce tactile** :
  est-elle séparée du microcontrôleur, avec une sortie numérique par touche ? (voie C,
  piste principale depuis l'étape 4 : c'est le panneau qui pilote les voyants)
- [x] Décodage et tests de l'étape 6 (05/12 : `docs/PROTOCOL.md`, 5 625 trames, sommes toutes justes)
- [-] Remplacé par `tools/trames_d.py` (phase 7a, tâche 3), qui décode la ligne `D` d'après PROTOCOL.md ; le défaut de `auto` reste noté dans PROTOCOL.md §7. Ancienne case : corriger `tools/analyse.py auto` : il retient un UART à 2 400 bauds et rate la distance d'impulsion (T = 750 µs, « 1 » = 5 T, en-tête 9 + 4,5 ms)
- [x] Panneau ouvert (05/12 : SinOne SC92F8371M, tactile intégré, ressorts-électrodes ; photos `etape6-panneau-*.jpg`)
- [-] Essai gratuit de la voie C au banc : non fait, voie C écartée par l'utilisateur le 05/12
- [-] Préparation de la voie E : relevé électrique des voyants à l'analyseur, cartographie des broches de `IC1`, outils Windows essayés : renvoyée à la phase 7a ([AVENANT-VOIE-E.md](../../AVENANT-VOIE-E.md) §7, essais 1, 2 et 4)
- [x] Achats (spec §6.9), commandes LCSC et AliExpress passées par l'utilisateur (07/12) : SC-Link, support SOP-16, adaptateurs, PhotoMOS (autres projets), condensateurs sur AliExpress ; 5 SC92F8371M16U chez LCSC (absentes d'AliExpress)
- [x] Architecture choisie : E (C écartée le 05/12, D en réserve), décrite dans [AVENANT-VOIE-E.md](../../AVENANT-VOIE-E.md) (07/12)
- [x] Avenant écrit : l'avenant « voie E » (07/12) remplace l'avenant d'injection ; relu et validé par l'utilisateur le 07/12 (RECONNAISSANCE.md, sortie de l'étape 6)

### Tâche 11 : Étape 7 : premier essai d'injection

- [x] Préalable : étage d'injection soudé sur le boîtier
  ([FABRICATION.md §6.7](../../FABRICATION.md#67-plus-tard--étage-dinjection-étape-7-ou-banc-critère-5)), quand les contacts seront arrivés
  (venu de la phase 4, tâche 5 ; banc 24 fait le 10/11 avec l'étage sur la plaque
  d'essai, BANC.md §7, « Montage du 10/11 ») : posé et contrôlé le 02/12
  (FABRICATION.md §6.7, « Pose du 02/12/2026 »)
- [x] Banc d'injection rejoué avec l'étage soudé (BANC.md §9) : 10 / 10 injections relues
  (écart max 4 µs), 10 / 10 collisions, après réparation d'un pont froid (02/12)
- [-] Remplacé par la voie E : l'essai 3 de l'avenant (phase 7a) reprend cette vérification. Avant toute injection : vérifier que l'étage ne force pas contre une sortie qui pousse `D` vers le haut (3c du 04/12 : push-pull probable) ; savoir qui pousse (étape 4 : panneau seul) et quelle résistance freine (`R1` 1 kΩ en série ?) ; injecter du côté qui ne pousse pas (`J1` ouvert) si besoin
- [-] Injection 20 sur 20, voyants qui suivent : sans objet avec la voie E (le panneau reprogrammé tient les voyants)

### Tâche 12 : Mesure M1 pour le produit : radio comparative, hotte débranchée

- [-] Relevé M1 consigné : renvoyé à la phase 7e, avant le dessin du boîtier (SPEC-PRODUIT §6.1 et §9.3 ; [AVENANT-VOIE-E.md](../../AVENANT-VOIE-E.md) §9)
