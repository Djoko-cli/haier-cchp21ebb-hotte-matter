# Phase 7a : essais de la voie E — plan d'exécution

> **Pour les agents :** sous-skill requise : superpowers:subagent-driven-development
> ou superpowers:executing-plans, tâche par tâche. Les étapes se cochent (`- [ ]`).
> Compléments obligatoires : plans-djoko, tests-djoko (tâches 3 et 5),
> verification-djoko.

**Objectif :** faire les quatre essais du §7 de l'avenant « voie E » avant
d'écrire le programme du panneau, et trancher la liaison entre le module et le
panneau (Q43).

**Architecture :** deux tâches de relevés à la main (Djoko, guidé par la
session) ; une extension de la sonde, `injecte trame`, qui lui fait jouer le
panneau devant la carte ; l'essai de la carte seule ; une chaîne de compilation
8051 sur le Mac ; l'essai témoin du SC-Link à l'arrivée des colis.

**Outils :** multimètre, vidéo au ralenti de l'iPhone, sonde (firmware
`sonde`, PlatformIO), `tools/hotte_udp.py`, SDCC (Homebrew), SOC PRO51 et
SC-Link (Windows).

**Spec :** [docs/AVENANT-VOIE-E.md](../../AVENANT-VOIE-E.md) (validé le
07/12/2026), §3, §4, §6b, §7, §8.

## Contraintes globales

- Anonymat : rien de réel dans un fichier commité ni un message de commit
  (garde `pre-push`, jamais `--no-verify`) ; l'utilisateur s'appelle Djoko.
- Toute intervention sur la hotte suit SPEC-RECONNAISSANCE.md §5 : hotte
  débranchée pour toute pose ou dépose, fiche à vue ; différentiel testé avant
  une séance sous tension ; Djoko présent (règle 11) ; sonde sur batterie, dans
  un sachet ; aucun câble entre le Mac et la hotte.
- Les garde-fous de l'injection restent : étage déclaré monté, armement avec la
  phrase tapée (`hotte_udp.py`), désarmement automatique (`arme_max_s`),
  `bas_max_us`, `total_max_us`, arrêt sur collision, `delai_min_ms` entre deux
  commandes (1 000 ms au moins).
- Trame de la ligne `D` (PROTOCOL.md) : T = 750 µs ; en-tête bas 9 000 µs puis
  haut 4 500 µs ; bit = 750 µs bas puis 750 µs haut (0) ou 3 750 µs haut (1) ;
  fin : 750 µs bas ; **bits de poids fort d'abord** (vérifié le 07/12 sur les
  20 journaux de l'étape 5 : 5 014 trames, 5 014 sommes justes en poids fort
  d'abord, 5 008 en poids faible d'abord) ; une trame d'état toutes les 500 ms.
- Commandes vérifiées le 07/12 : `sh tools/tests/test_hote.sh` → dernière
  ligne `tests hote : OK`, code 0 ; `python3 -m unittest discover -s tools/tests`
  (le `python3` du PATH, celui de PlatformIO, 3.11.7) → `Ran 188 tests`, `OK`
  (le `/usr/bin/python3` 3.9 échoue sur 6 imports : ne pas l'employer ici) ;
  `~/.platformio/penv/bin/pio run -e sonde` → `SUCCESS` en 12,6 s.
- Multimètre à calibre automatique : donner des seuils, jamais un calibre ;
  « OL » = plus de 1 MΩ.
- Aucun achat ; aucun téléchargement sans l'accord de Djoko (SOC PRO51 compris).

## Points de relecture

1. Une série qui continue après `injection off`, après le désarmement
   automatique ou après une commande perdue en Wi-Fi : Djoko attend l'arrêt.
   Banc de la tâche 3, étape 9.
2. `bas_max_us` laissé à 9 500 après les essais. Étape de remise à 3 000 et
   relecture de la config (tâches 3 et 4).
3. Une trame tenue basse si la sonde plante pendant l'émission : une trame doit
   tenir dans **une** mémoire RMT. Test `trame_symboles` (tâche 3).
4. La fiche du panneau restée sur l'adaptateur pendant l'essai 3 : deux
   émetteurs sur `D`. Liste de pose de la tâche 4 ; l'arrêt sur collision reste
   en place.
5. La carte qui démarre le moteur sur une trame étrangère : chaque scénario de
   l'essai 3 finit par une série « tout éteint », et Djoko garde la fiche de la
   hotte à portée de main.

---

### Tâche 1 : Carte des broches d'`IC1` (essai 1)

**Fichiers :**
- Créer : `docs/PANNEAU.md` (brochage relevé, puis relevés de la tâche 2)
- Modifier : `docs/AVENANT-VOIE-E.md` (§6b : broches réellement câblées)

**Gestes de Djoko**, guidés par la session (un schéma par geste, d'après
`docs/photos/etape6-panneau-*.jpg`). Aucune alimentation pendant la tâche.

- [ ] **Étape 1 :** hotte débranchée, fiche à vue ; panneau déposé (2 vis au
  châssis, puis 4 vis de couvercle : RECONNAISSANCE.md, étape 6).
- [ ] **Étape 2 :** pour chaque broche 1 à 16 d'`IC1`, mesurer la résistance vers
  chaque point : pastilles des ressorts `K1` à `K5`, côtés de `R1`, `R2`, `R4`
  à `R7`, pastilles `PRO`, broches de `CN2` et de `CN1`, bornes de `E1`, et
  tout condensateur voisin d'`IC1`. Seuils : moins de 2 Ω, lien direct ; une
  valeur stable entre 100 Ω et 100 kΩ, à travers une résistance (noter la
  valeur) ; « OL », aucun lien.
- [ ] **Étape 3 :** relever le condensateur relié à la broche 2 (CMOD) et celui
  de l'alimentation, valeurs marquées ou « non marqué ».
- [ ] **Étape 4 :** écrire dans `docs/PANNEAU.md` une ligne par broche (rôle relevé,
  ou « libre ») ; vérifier que les 16 lignes y sont et que les pastilles `PRO`
  mènent aux broches 1, 3, 5 et 6 (supposé par l'avenant, §6b).
- [ ] **Étape 5 :** reporter dans l'avenant (§6b) les broches libres, et ce que
  cela permet pour L2 et L3 ; commiter et pousser.

**Sortie :** 16 broches attribuées ou « libres » ; `PRO` et `CN2` relevés.

### Tâche 2 : Relevés de l'original (essai 2)

**Fichiers :**
- Modifier : `docs/PANNEAU.md` (section « Relevés de l'original »)
- Modifier : `docs/AVENANT-VOIE-E.md` (P1 : mesure par la vidéo, ci-dessous)

- [ ] **Étape 1 : délai de l'appui au voyant (P1).** Hotte en usage normal, sans
  outil. Vidéo au ralenti de l'iPhone (240 images/s), le doigt et le voyant
  dans l'image : 10 appuis par touche. Compter les images entre le contact du
  doigt et le changement du voyant ; noter, par touche, la médiane et le maximum
  en ms (une image = 4,17 ms).
- [ ] **Étape 2 : courant des LED (P4).** Montage de l'étape 4 (panneau seul,
  alimenté par la sonde, hotte débranchée : RECONNAISSANCE.md, étape 4).
  Chaque voyant allumé tour à tour : tension aux bornes de sa résistance de
  1 kΩ (`R2`, `R4` à `R7`), courant = tension / 1 000 en mA.
- [ ] **Étape 3 : clignotement de la marche prolongée (P3, P4).** Vidéo de 60 s
  pendant une prolongation : nombre de cycles, d'où la période.
- [ ] **Étape 4 : références des trames (P5).** Les 20 journaux de l'étape 5
  (`logs/2026-12-05-1*.jsonl`, locaux) servent de référence : en citer la liste
  et le décompte par trame dans `PANNEAU.md`, sans les copier. Rien à capturer
  de nouveau.
- [ ] **Étape 5 :** commiter et pousser.

**Sortie :** médiane et maximum du délai par touche ; courant de chaque LED ;
période du clignotement ; liste des journaux de référence.

### Tâche 3 : La sonde joue le panneau : `injecte trame`

Code, en copie de travail `.superpowers/wt-phase-7a` (`git check-ignore` d'abord),
reporté sur `main` après relecture et banc (voie courte de CLAUDE.md).

**Fichiers :**
- Modifier : `src/injection_regles.h`, `src/injection_regles.cpp`
- Modifier : `src/injection.cpp` (série : une trame par échéance de 500 ms)
- Modifier : `src/cli.cpp` (aiguillage de `injecte trame`, usage, refus)
- Modifier : `src/json_out.h:41` (`kInjDurMax` 64 → 68), et l'écriture de
  l'événement `injection` (`git grep -n kInjDurMax src`)
- Modifier : `tools/json_check.py` et `tools/tests/test_json_check.py`, si
  l'événement `injection` y est validé champ par champ
- Créer : `tools/trames_d.py`, `tools/tests/test_trames_d.py`
- Modifier : `docs/PROTOCOLE-JSON.md` (commande, `dur_us` de 1 à 68, `rang`, `de`)
- Tester : `tools/tests/test_injection.cpp` (par `sh tools/tests/test_hote.sh`)
- Lecteurs de `inj::kDurMax` (relevés par `git grep -n kDurMax`, 07/12) :
  `injection_regles.h` et `.cpp`, `injection.cpp` (`static_assert` avec
  `jsonp::kInjDurMax`, `sRelu`), `cli.cpp:234`, `json_out.h:41`,
  `test_injection.cpp` (lignes 122-123, 236 et suivantes). `capt::kDurMax`
  est une autre constante : n'y pas toucher.

**Interfaces :**
- Produit (`namespace inj`) :
  ```cpp
  constexpr uint16_t kDurMax = 68;  // une trame de PROTOCOL.md en prend 67
  constexpr uint32_t kTUs = 750, kEnteteBasUs = 9000, kEnteteHautUs = 4500, kUnHautUs = 3750;
  constexpr uint16_t kDureesTrame = 67;
  constexpr uint32_t kCadenceMs = 500;
  constexpr uint8_t kTramesMax = 4, kSerieMax = 40;
  struct Serie { uint8_t nb = 0, total = 0; uint8_t octets[kTramesMax][4] = {}; };
  uint16_t versDurees(const uint8_t octets[4], Demande *out);          // rend 67
  Refus analyserTrame(const char *args, const Params &p, Serie *out);  // "trame <h8> [<h8> ...] [x<n>]"
  const uint8_t *trameDuRang(const Serie &s, uint8_t rang);            // nullptr si rang >= total
  // Refus : valeur ajoutée SerieEnCours, texte "serie en cours"
  // Etat : void debutSerie() ; void finSerie(uint32_t nowMs) (note l'émission) ;
  //        Refus admettreSuite(uint32_t nowMs, const Params &p) const (montée, armée ; sans délai)
  //        admettre() rend SerieEnCours entre debutSerie et finSerie
  ```
- Produit (outil du Mac) : `tools/trames_d.py`, fonction
  `octets(durees: list[int]) -> list[int]` (capture de la sonde, qui commence au
  haut de 4,5 ms : 66 durées ou plus), et
  `python3 tools/trames_d.py <journal.jsonl>` : une ligne par trame, avec son
  heure (`t_us`), ses octets et l'écart avec la précédente.
- Grammaire : `injecte trame <h8> [<h8> ...] [x<n>]`. Chaque `<h8>` fait 8 chiffres
  hexadécimaux, soit les 4 octets émis tels quels (somme non recalculée,
  exprès). De 1 à 4 trames listées ; `n` total, de `nb` à 40 (défaut : `nb`). Une
  trame par échéance de 500 ms, depuis le début de la série, dans l'ordre de la
  liste, puis la dernière répétée jusqu'à `n`.

- [ ] **Étape 1 : extraire une trame réelle, témoin des tests.**
  ```bash
  python3 - <<'EOF'
  import json, glob
  for f in sorted(glob.glob('logs/2026-12-05-1*.jsonl')):
      for l in open(f):
          m = json.loads(l).get("l", {})
          d = m.get("dur_us", [])
          if m.get("t") == "trame" and len(d) >= 66:
              b = [1 if v > 2000 else 0 for v in d[2:65:2]]
              o = [sum(b[8*i+k] << (7-k) for k in range(8)) for i in range(4)]
              if o == [1, 0, 3, 4]: print(d[:66]); raise SystemExit
  EOF
  ```
  Attendu : 66 entiers, le premier proche de 4 500. Les coller comme constante
  `kCaptureAnnonceV2` dans `test_injection.cpp` et dans `test_trames_d.py` (des
  durées seulement, rien de réel).
- [ ] **Étape 2 : tests rouges** dans `test_injection.cpp` :
  - `trame_etat_v1` : `versDurees({0x00,0x00,0x02,0x02})` rend 67 ; `dur[0] == 9000`,
    `dur[1] == 4500` ; pour i de 0 à 31, `dur[2+2i] == 750` et `dur[3+2i] == 3750`
    si i vaut 22 ou 30, sinon 750 ; `dur[66] == 750` ; `totalUs == 68250`.
  - `trame_capture_reelle` : `versDurees({0x01,0x00,0x03,0x04})`, puis pour k de 0
    à 65, `|dur[k+1] - kCaptureAnnonceV2[k]| <= 60`.
  - `trame_symboles` : `versSymboles` de la trame `FF FF FF FF` rend 34, et
    `34 <= kSymMax` : une seule mémoire RMT.
  - `analyse_trame` : `"trame 00000202"` → `Aucun`, nb 1, total 1 ;
    `"trame 01000203 00000202 x20"` → `Aucun`, nb 2, total 20 ; refus `Syntaxe`
    pour `"trame"`, `"trame 0000020"`, `"trame 0000020G"`, `"trame 00000202 x41"`,
    `"trame 00000202 x0"`, `"trame 01000203 00000202 x1"` et 5 trames listées ;
    `BasTropLong` avec `basMaxUs = 3000` ; `TropLong` avec `totalMaxUs = 100000`
    et `FFFFFFFF` (158 250 µs) ; `*out` inchangé à chaque refus.
  - `rang_serie` : nb 2, total 5 → rang 0 : octets[0] ; rangs 1 à 4 : octets[1] ;
    rang 5 : `nullptr`.
  - `serie_admission` : après `debutSerie`, `admettre` rend `SerieEnCours` ;
    `admettreSuite` rend `Aucun` armée, `NonArmee` désarmée ; après
    `finSerie(t)`, `admettre(t + 500)` rend `Delai` (délai de 3 000 ms) et
    `admettre(t + 3000)` rend `Aucun`.
  - Commit des tests avec les signatures vides qui les font compiler (règle 4 de
    plans-djoko) : à ce commit, `sh tools/tests/test_hote.sh` compile et ces
    tests échouent.
- [ ] **Étape 3 : lancer** `sh tools/tests/test_hote.sh` ; attendu : échec sur les
  tests neufs, rien d'autre.
- [ ] **Étape 4 : écrire** `versDurees`, `analyserTrame`, `trameDuRang`, les
  ajouts de `Etat` et `kDurMax = 68`. Puis `json_out.h` (`kInjDurMax = 68`) et
  le message de `cli.cpp:234`.
- [ ] **Étape 5 : relancer** `sh tools/tests/test_hote.sh` → `tests hote : OK`.
- [ ] **Étape 6 : `tools/trames_d.py`**, avec ses tests d'abord dans
  `test_trames_d.py` : `octets(kCaptureAnnonceV2) == [1, 0, 3, 4]` ; une trame
  bâtie avec les bits de poids faible d'abord ne donne pas `[1, 0, 3, 4]` ;
  journal factice de 3 trames à 500 ms → 3 lignes et deux écarts de 500 ms.
  `python3 -m unittest discover -s tools/tests` → `OK`, 188 tests et plus.
- [ ] **Étape 7 : le firmware.** `cli.cpp` aiguille `injecte trame` vers
  `analyserTrame`, refuse en `SerieEnCours` pendant une série et garde
  `injecte durees`. `injection.cpp` : à l'acceptation, `debutSerie` et heure de
  début. À chaque tour de boucle, à l'échéance du rang k (début + k × 500 ms) :
  - `admettreSuite` ;
  - `versDurees(trameDuRang(serie, k))`, puis l'émission existante (silence,
    RMT, surveillance) ;
  - un événement `injection` par trame, avec `rang` (de 1 à n) et `de` (n) ;
  - arrêt sur refus, collision, délai ou erreur ; `finSerie` à la fin ou à
    l'arrêt.

  Mettre `PROTOCOLE-JSON.md` à jour, puis `json_check.py` s'il le faut.
  `~/.platformio/penv/bin/pio run -e sonde` → `SUCCESS`.
- [ ] **Étape 8 : mutations** (tests-djoko, règle 3), une par exigence, le
  travail commité d'abord (`git diff --stat` vide) :

  | Mutation | Test qui doit tomber |
  |---|---|
  | bits de poids faible d'abord | `trame_etat_v1`, `trame_capture_reelle` |
  | « 1 » à 750 µs | `trame_etat_v1` |
  | en-tête bas à 9 500 µs | `trame_etat_v1`, `trame_capture_reelle` |
  | dernière trame non répétée (`octets[0]` au-delà de `nb`) | `rang_serie` |
  | `x41` accepté | `analyse_trame` |
  | contrôle de `basMaxUs` retiré | `analyse_trame` |
  | `admettre` sans `SerieEnCours` | `serie_admission` |

  Restaurer avec `git checkout -- <fichier>`, puis vérifier que `git diff --stat`
  est vide.
- [ ] **Étape 9 : banc, sans la hotte** (montage du 02/12, BANC.md §9 : boîtier
  de mesure, `TP_Dp` et `TP−` sur une ligne tirée à 5 V par 10 kΩ, variante 1 de
  WIRING.md §10, le 5 V venant de la grosse C6 sur l'USB du Mac, sans liaison
  avec la hotte ; à remonter si la plaque a été démontée : une résistance de
  10 kΩ et deux fils). Flasher la sonde par l'USB, puis :
  1. témoin : `injecte durees 750 750 750 2250` → `ok`, relu à ±20 µs ;
  2. `injection regle bas_max_us 9500`, `capture tout`,
     `injecte trame 01000203 00000202 x6` → 6 événements `injection` `ok`, de
     `rang` 1 à 6 ; puis `python3 tools/trames_d.py <journal>` → `01 00 02 03`,
     puis 5 fois `00 00 02 02`, écarts de 500 ms à ±2 ms ;
  3. `injecte trame 00000000 x40`, puis `injection off` au bout de 3 s environ →
     au plus 7 trames émises, arrêt noté dans l'événement ;
  4. pendant une série, un second `injecte trame 00000000` → `refuse`,
     `serie en cours` ;
  5. `injection regle bas_max_us 3000` → la config relue dit 3 000.
- [ ] **Étape 10 : relecture** par un agent neuf (Sonnet), sur une révision figée,
  avec la fiche des fichiers, des interfaces et des points de relecture 1 à 4.
  Son contrôle de risque : le pire cas des symboles (`trame_symboles`) et
  l'arrêt d'une série au désarmement.
- [ ] **Étape 11 :** report sur `main`, en commits clairs ; tests et build
  relancés sur `main` ; poussé.

### Tâche 4 : La carte seule devant la sonde (essai 3)

**Fichiers :** modifier `docs/AVENANT-VOIE-E.md` (Q44, Q46, bips) et
`RECONNAISSANCE.md` (journal de la séance).

**Consomme :** `injecte trame` (tâche 3), sur `main`.

- [ ] **Étape 1 : pose**, hotte débranchée. Montage de l'étape 5 (adaptateur sur
  `CN3`, sonde sur le boîtier, sur batterie) ; **fiche du panneau retirée de
  l'embase de l'adaptateur** : vérifier à l'œil, et le noter.
- [ ] **Étape 2 :** différentiel testé ; Djoko à côté de la fiche ; hotte
  branchée ; `injection monte 1` par l'USB avant la pose, puis par le Wi-Fi :
  `injection regle bas_max_us 9500`, `injection on` (phrase tapée),
  `capture tout`.
- [ ] **Étape 3 : scénarios, dans l'ordre**, entre deux commandes au moins
  `delai_min_ms` ; la question posée à Djoko avant chaque scénario, en choix
  (tests-djoko, règle 18). On lit la réponse, puis on donne le feu vert du
  suivant, dans un autre message.

  | # | Commande | Question à Djoko | Rôle |
  |---|---|---|---|
  | S0 | `injecte trame 00000000 x40` | les bips toutes les 5 s : cessent / continuent | témoin : la carte prend la sonde pour un panneau |
  | S1 | `injecte trame 01000203 00000202 x20` | moteur : V1 / rien ; bip : un / aucun | témoin : un appui imité (écart avec le panneau : l'état suit à 500 ms, pas à 9 ms) |
  | S2 | `injecte trame 01000001 00000000 x20` | moteur : s'arrête / tourne ; bip : un / aucun | retour à l'arrêt |
  | S3 | `injecte trame 00000303 x20` | moteur : V2 / rien ; bip : un / aucun | **Q44** : état sans annonce |
  | S4 | `injecte trame 00000000 x20` | moteur : s'arrête / tourne | retour |
  | S5 | `injecte trame 48000048 x20` | lampe : s'allume / rien ; bip : un / aucun | Q44 pour la lampe |
  | S6 | `injecte trame 00000000 x20` | lampe : s'éteint / reste | retour |
  | S7 | `injecte trame 00000305 x10` | moteur : V2 / rien ; bip : un / aucun | **Q46** : somme fausse |
  | S8 | `injecte trame 00000000 x10`, puis `injecte durees 2250 2250 2250 2250 750`, puis `injecte trame 00000000 x10` | rien / bip / changement | **Q46** : salve hors protocole |

  Si S0 ou S1 échoue, l'essai s'arrête : on ne lit rien de S3 à S8, et l'écart
  du banc avec le panneau devient la question.
- [ ] **Étape 4 : fin.** `injection off` ; `injection regle bas_max_us 3000`,
  relu ; hotte débranchée ; sonde et batterie retirées ; fiche du panneau
  remise sur l'embase ; hotte rebranchée ; une touche essayée.
- [ ] **Étape 5 :** réponses de Q44 et Q46 et constats sur les bips, dans l'avenant
  et dans le journal ; commiter et pousser.

### Tâche 5 : Compiler pour la SC92F8371 sur le Mac

**Fichiers :**
- Créer : `panneau/` (programme du panneau), avec `panneau/sc92f837x.h` (en-tête
  SFR minimal, tiré de la fiche), `panneau/temoin.c` (LED sur la broche 16,
  P0.0, à 1 Hz) et `panneau/Makefile`
- Modifier : `.gitignore` (produits de compilation de `panneau/`)

- [x] **Étape 1 :** `brew install sdcc`, puis `sdcc --version` ; noter la version.
  Fait le 07/12 : SDCC 4.6.0 (avec sa dépendance `gputils`).
- [x] **Étape 2 :** relever dans la fiche (`.superpowers/fiches/`, table des SFR)
  les adresses utiles au témoin : port P0, registre de mode de P0, tirage
  haut de P0 (`P0PH`, 9BH), `WDTCON` (CFH). Chaque adresse est citée avec sa
  page dans un commentaire de l'en-tête.
- [x] **Étape 3 :** `temoin.c` : P0.0 en sortie push-pull, bascule toutes les
  500 ms par une attente calibrée à 12 MHz (horloge choisie dans les options
  au flashage, tâche 6). Attente mesurée par le minuteur 0 (fSYS/12, dix
  débordements de 50 ms), pas par une boucle : sa durée ne dépend pas du code
  produit.
- [x] **Étape 4 :** `make -C panneau` → `panneau/temoin.hex` produit, et la taille du
  code (sortie de SDCC) sous 8 192 octets. Constaté le 07/12 : 226 octets
  (`temoin.mem`) ; adresses des registres relues dans `temoin.asm`.
- [x] **Étape 5 :** commiter et pousser.

### Tâche 6 : Essai témoin du SC-Link (essai 4, à l'arrivée des colis)

**Consomme :** `panneau/temoin.hex` (tâche 5). Téléchargement de SOC PRO51 :
demander l'accord de Djoko (nom, source, taille).

- [x] **Étape 1 :** SOC PRO51 installé dans la VM Windows du Mac ; le SC-Link
  branché à la VM ; SOC PRO51 le voit : oui / non. Non : MacBook Air sous
  Windows 10, même essai (Q48).
  Fait le 19/12 avec SOC Programming Tool Enhance v1.85, successeur de SOC
  PRO51 recommandé par SinOne : « SC LINK has connected » dans la VM
  (VMware Fusion), Q48 : oui. Firmware du SC-Link mis à jour en V3.40
  (branché touche KEY enfoncée) ; la SC92F8371 figure dans la liste des puces.
- [ ] **Étape 2 :** une puce vierge dans le support à clapet, sur la breadboard ;
  câblage : VCC → broche 1, CLK → broche 5, DIO → broche 6, GND → broche 3 ;
  LED et 1 kΩ entre la broche 16 et la masse. Tension fournie par le SC-Link :
  à lire dans son manuel avant de brancher.
- [ ] **Étape 3 :** options choisies et notées : chien de garde coupé, horloge
  12 MHz, seuil de réinitialisation basse tension 2,3 V.
- [ ] **Étape 4 :** programmer `temoin.hex`, puis « vérifier » → succès ; la LED
  clignote à 1 Hz : oui / non (Q49).
- [ ] **Étape 5 :** réponses de Q48 et Q49 dans l'avenant ; commiter et pousser.

### Tâche 7 : Trancher la liaison et clore la phase 7a

- [ ] **Étape 1 :** proposer à Djoko le choix de Q43, d'après les tâches 1 et 4 :
  - L1 si la carte ignore la somme fausse et la salve (S7, S8) ;
  - sinon une UART sur `PRO`, si les broches 5 et 6 sont libres (tâche 1) ;
  - sinon L2 ou L3.

  Djoko tranche.
- [ ] **Étape 2 :** l'avenant prend les réponses : Q43, Q44, Q46, Q48, Q49, P1
  mesurée à la vidéo. Le registre des faits démentis est tenu, s'il y en a
  (plans-djoko, règle 18).
- [ ] **Étape 3 : clôture** (plans-djoko, règle 20) :
  1. cases du plan cochées, contrôle Jalons ;
  2. inventaire de l'arbre ignoré de la copie de travail de la tâche 3, et ce
     qui manque copié sans écraser (`cp -pn`, preuve par `diff -rq`) ;
  3. remontée et copie soumises à Djoko dans une même question ;
  4. suppression de l'espace de travail, dans un appel à part, avec son accord.

**Critères de sortie de la phase 7a :** `PANNEAU.md` complet (16 broches,
relevés de l'original) ; `injecte trame` sur `main` (tests hôte et Python verts,
build, banc) ; essai 3 fait, Q44 et Q46 répondues ; témoin compilé par SDCC ;
essai 4 fait, Q48 et Q49 répondues ; Q43 tranchée par Djoko.
