# Banc de validation

Avant la hotte, on vérifie la sonde sur un bus imité (§10 de
[SPEC-RECONNAISSANCE.md](SPEC-RECONNAISSANCE.md)). Un second ESP32-C6, avec le
firmware `generateur`, émet sur une ligne de 5 V à drain ouvert des motifs dont
on connaît le contenu au bit près. La sonde les capture. `tools/banc.py` compare
chaque capture au motif émis. **Aucun secteur au banc, et aucune liaison avec
la hotte** (§2) : les deux C6 sont sur l'USB du Mac.

Montage détaillé : [WIRING.md §10](WIRING.md#10-générateur-du-banc). Ce fichier
donne la procédure, les commandes, les critères et les résultats. Il est versé
dans un **dépôt public** : ni SSID, ni mot de passe, ni clé.

## 1. Matériel

- la sonde (C6 SuperMini, firmware `sonde`) et un étage d'écoute (WIRING §5) :
  celui du boîtier de mesure **détaché de la hotte**, ou celui d'une plaque
  d'essai du banc (§2.1) ;
- pour la plaque d'essai : plaque sans soudure ; NPN (BC547 ou 2N3904),
  100k × 2 (série et `R_be`), 10k (collecteur) ;
- le générateur (second C6 SuperMini, firmware `generateur`) ;
- Q3 (BC547 ou 2N3904), 4,7k (base), 10k (base-émetteur) ;
- 47k et 68k : diviseur de la voie D0 de l'analyseur (§2.3) ;
- testeur USB, s'il y en a un (critère 6, §2.4 et §8.3) ;
- la batterie USB de l'étape 5 (§8) et, sans testeur USB, un câble USB de
  cette batterie qu'on peut ouvrir (fils VBUS et GND accessibles, §8.3) ;
- pull-up de ligne : 10k (variante 1) ; 4,7k et 1 nF (variante 2) ;
- fils Dupont, un fil de masse ;
- multimètre (contrôles, critère 6) ;
- plus tard : l'analyseur FX2 (critère 2 complet) ; l'étage d'injection de la
  sonde (critère 5, §9) : Q2 (BC547 ou 2N3904), 4,7k, 10k, 470 Ω.

## 2. Montage

**Le banc n'a jamais de liaison avec la hotte** : ni le générateur, ni la
sonde, ni le Mac, ni l'analyseur
([SECURITE.md](SECURITE.md#banc-de-validation--aucune-liaison-avec-la-hotte),
[WIRING.md §10](WIRING.md#10-générateur-du-banc)). Tout se câble **les câbles
USB débranchés** : ceux de la sonde, du générateur, et de l'analyseur s'il est
là.

### 2.1 Où monter la sonde

Au choix, noté au §7 (« Montage et firmwares ») :

- **Sur le boîtier de mesure, détaché de la hotte**, seulement si :
  1. la hotte reste **débranchée pendant toute la séance** (sa fiche hors de
     la prise, à vue) ;
  2. le **câble de sortie est déconnecté du boîtier** : fiche XH 4 broches
     retirée de l'embase, hotte débranchée ;
  3. **avant de brancher le moindre USB**, contrôle hors tension, multimètre
     au calibre le plus élevé : `TP−` (A06) vers `TP+` (D04) : **OL**. Câble
     encore branché, on lirait l'électronique de la hotte (2,6 ou 9,5 kΩ selon
     le sens) (le `−` de la hotte étant flottant, mesuré le 04/12, une mesure vers la terre lirait OL même câble branché : elle ne prouve pas le détachement). Sinon, on ne branche rien : une liaison
     reste, on la cherche.

  `J2` reste ouvert, `TP+` libre. Le boîtier ne retourne sur la hotte qu'une
  fois le banc démonté (étage d'injection du critère 5 compris), après ses
  contrôles ([WIRING.md §12](WIRING.md#12-contrôles-avant-pose), lignes 11 à
  17), fiche XH 4 broches remise hotte débranchée.
- **Sinon, sur une plaque d'essai du banc**, avec son propre étage d'écoute,
  aux valeurs de WIRING §5 : 100k de la LIGNE à la base d'un NPN, `R_be` de
  100k entre base et émetteur, 10k du `3V3` de la sonde au collecteur,
  collecteur sur GPIO6, émetteur au `GND` de la sonde.

Dans la suite, `TP_Dp` est l'entrée de l'étage d'écoute (son 100k côté LIGNE)
et `TP−` le `GND` de la sonde, sur le boîtier comme sur la plaque d'essai.

### 2.2 Ligne et générateur

```
  5V (générateur) ── R_pu ──┬────────────────────────► LIGNE ──► TP_Dp de la sonde
                            │                                    (entrée 100k de l'étage d'écoute)
                            ├── 1 nF ── GND  (variante 2 seulement)
                            └── collecteur de Q3
  GPIO7 (générateur) ── 4,7k ──┬── base de Q3
                              10k
  GND (générateur) ────────────┴── émetteur de Q3 ──────────► TP− de la sonde (fil de masse)

  R_pu : 10k (variante 1), ou 4,7k avec 1 nF vers la masse (variante 2).
```

1. **Fil de masse** entre le `GND` du générateur et `TP−` (le `GND` de la sonde).
2. **Pull-up** entre le `5V` du générateur et la LIGNE : 10k pour la variante 1 ;
   4,7k, plus 1 nF entre la LIGNE et la masse, pour la variante 2 (le filtre
   supposé de la carte).
3. **Q3** : base par 4,7k sur GPIO7 du générateur, 10k entre base et émetteur,
   émetteur à la masse, collecteur sur la LIGNE. GPIO7 haut = ligne basse.
4. **La LIGNE sur `TP_Dp`**, l'entrée de l'étage d'écoute de la sonde.
5. L'étage d'injection n'est pas monté (sauf pour le critère 5) ; sur le
   boîtier, `J2` ouvert, `TP+` libre.
6. **Contrôles hors tension, au multimètre** : LIGNE vers masse, plus de 10 kΩ
   (pas de court-circuit) ; GPIO7 du générateur n'est relié qu'au 4,7k ; GPIO6 de
   la sonde n'est relié qu'au collecteur de l'étage d'écoute et à son 10k ; sur
   le boîtier, les deux **OL** du §2.1, avant tout USB.

### 2.3 Analyseur FX2 (critère 2 à l'analyseur)

Il mesure le délai et l'asymétrie de l'étage d'écoute seul. Il se pose les
câbles USB débranchés, **masse de l'analyseur d'abord**, sur `TP−`. La LIGNE
passe par le diviseur 47k/68k de WIRING §8 ; jamais la LIGNE en direct sur une
voie.

```
  LIGNE ── 47k ──┬────────────► D0   (LIGNE × 0,59)
                 │
                68k
                 │
  TP− ───────────┴────────────► GND de l'analyseur (posé en premier)

  GPIO6 (sonde) ──────────────► D1   (sortie de l'étage d'écoute, 3,3 V)
  GPIO7 (générateur) ─────────► D2   (facultatif : commande de Q3, 3,3 V)
```

- D1 va sur GPIO6 **de la sonde**, D2 sur GPIO7 **du générateur** : aucune
  voie sur GPIO7 de la sonde.
- Chargée par le diviseur, la LIGNE au repos descend vers 4,0 à 4,7 V.
- PulseView, pilote `fx2lafw` : 12 MHz (24 MHz si la capture passe sans
  erreur), au moins 1,5 s de capture (20 M échantillons à 12 MHz, 40 M à
  24 MHz), déclenchement sur un front descendant de D0.
- Délais au décodeur « Jitter » de PulseView, une rangée par sens (Clock : la
  voie de départ ; Resulting signal : la voie d'arrivée) :
  - front descendant de la LIGNE : Clock D0 `falling`, Resulting signal D1
    `rising` (l'étage inverse) ;
  - front montant de la LIGNE : Clock D0 `rising`, Resulting signal D1
    `falling` ;
  - avec D2 (Q3) : Clock D2 `rising`, Resulting signal D0 `falling`, puis
    Clock D2 `falling`, Resulting signal D0 `rising`.

  À défaut, les deux curseurs de PulseView, front par front.
- Asymétrie = délai moyen des fronts descendants − délai moyen des fronts
  montants (fronts de la LIGNE). Positive, elle allonge les niveaux hauts
  capturés, comme un `--decalage-us` positif : sur toute la chaîne, `banc.py`
  trouve N ≈ asymétrie de l'étage + asymétrie de Q3.
- Le FX2 est numérique : il donne des instants, pas des tensions. Un relevé
  chiffré des niveaux de la LIGNE est optionnel, à l'oscilloscope, et
  l'instrument est noté au §7.
- En variante 2, la LIGNE monte lentement (4,7k et 1 nF : environ 5 µs). D0
  franchit son seuil (vers 2,5 V sur la LIGNE) après l'étage (vers 1,2 V) :
  le délai montant y paraît plus court de 2 à 3 µs, parfois négatif.
  L'étage seul se lit en variante 1.

### 2.4 Courant de la sonde (critère 6)

Deux méthodes ; l'instrument est noté au §7. Wi-Fi actif, sur la batterie :
§8.3.

- **Testeur USB**, s'il y en a un, entre la source et le câble USB de la
  sonde : le port du Mac (sans Wi-Fi) ou la batterie (Wi-Fi actif). On lit le
  courant affiché.
- **Sinon, multimètre en série sur VBUS**, vers la broche `5V` de la sonde :
  1. tous les USB débranchés ; **l'USB-C de la sonde reste débranché pendant
     toute la mesure** : jamais deux sources sur sa broche `5V` ;
  2. multimètre en courant continu, **calibre 200 mA** : borne mA sur le `5V`
     du générateur (le VBUS de son USB), COM sur la broche `5V` de la sonde ;
     la masse est déjà commune (fil de masse) ; sur le boîtier, `J2` reste
     ouvert ;
  3. brancher l'USB du générateur seul : la sonde démarre par sa broche `5V`,
     capture active, et rejoint seule le Wi-Fi s'il est configuré. Lire le
     courant. S'il saute sans cesse, ou si la session Wi-Fi tombe, la chute
     de tension dans le calibre est trop forte : passer sur l'entrée 10 A ;
  4. à la fin, débrancher l'USB du générateur et retirer le multimètre : plus
     rien ne relie les deux `5V`.

L'afficheur donne une moyenne ; les pointes d'émission du Wi-Fi (350 mA au
plus, fiche du C6) ne s'y lisent pas. Ordres de grandeur : 20 à 50 mA sans
Wi-Fi, de l'ordre de 100 mA Wi-Fi actif (spec §8.7).

## 3. Logiciels et ports

- **Ports.** Brancher la sonde seule, `ls /dev/cu.usbmodem*`, noter son port
  (`PORT_SONDE`). Brancher ensuite le générateur, relancer la commande, noter le
  nouveau port (`PORT_GEN`). Toujours les mêmes prises du Mac.
- **Flash** (depuis la racine du dépôt) :
  - `~/.platformio/penv/bin/pio run -e sonde -t upload --upload-port $PORT_SONDE`
  - `~/.platformio/penv/bin/pio run -e generateur -t upload --upload-port $PORT_GEN`
- **Console du générateur**, dans un terminal à part, ouvert pendant tout le banc :
  `~/.platformio/penv/bin/pio device monitor -e generateur -p $PORT_GEN`.
  Commandes : `motif <nom> [n] [pause_ms]` (1 000 trames par défaut, 1 pour la
  rafale ; 0 : sans fin), `impulsions <bas_us> <periode_ms> [n]` (critère 5,
  §9 ; 0 ou rien : sans fin), `stop`, `etat`, `help`. Il affiche
  `motif <nom> trame <index>` à chaque trame, puis `motif <nom> fini : <n> trames`
  (`impulsion <index>` à chaque impulsion). Console fermée, le générateur
  n'attend pas : les lignes qui ne tiennent plus dans son tampon USB sont
  sautées et la ligne `fini` en donne le nombre (`; <k> ligne(s) de progression
  sautee(s), console non lue`) ; la cadence des trames n'en dépend pas.
- **Enregistrement de la sonde** (mode machine par l'USB, fichier
  `logs/AAAA-MM-JJ-hhmm-<scénario>.jsonl`) :
  `python3 tools/serie_enregistre.py $PORT_SONDE <scénario> "capture tout" "seuils 1 <silence>" --duree <s>`.
  Aucun terminal ne doit tenir `PORT_SONDE` pendant ce temps.
- **Verdicts** :
  - `python3 tools/banc.py <capture> <motif> [--decalage-us N]` : critères 1 à 3 ;
  - `python3 tools/analyse.py auto <capture> --max 3` : la même capture vue par
    l'outil de l'étape 6, sans connaître le motif ;
  - `python3 tools/json_check.py -q <capture>` : conformité des lignes machine.

## 4. Réglages par motif

Le seuil de silence de la sonde clôt une réception : il doit dépasser le plus long
palier **hors repos** d'une trame (18 ms pour l'octet 0x00 à 500 bauds), et rester
sous le repos qui suit la trame (bit de stop et pause). Pour `krona`, les octets
0xFF et 0xFE suivis de la pause de 4 ms font 20 à 22 ms de repos **dans** la
trame : la sonde coupe alors la trame entre deux octets, sans rien perdre, et
`banc.py` la recolle. `--duree` couvre l'émission des trames, plus 180 s pour
lancer le motif : ni 20 s ni 60 s ne suffisent toujours entre le « vas-y » de
l'agent et la frappe de la commande (05/11 : `uart500` coupé à 964 trames avec
20 s, puis à 872 trames avec 60 s). Le silence en trop ne gêne pas l'analyse.

| Motif | Seuils de la sonde | `--duree` (s) | Générateur | Émission (s) |
|---|---|---|---|---|
| `uart500` | `seuils 1 19000` | 320 | `motif uart500` | 140,0 |
| `uart500inv` | `seuils 1 19000` | 320 | `motif uart500inv` | 140,0 |
| `uart2400` | `seuils 1 5000` | 225 | `motif uart2400` | 45,0 |
| `uart2400inv` | `seuils 1 5000` | 225 | `motif uart2400inv` | 45,0 |
| `uart9600` | `seuils 1 5000` | 210 | `motif uart9600` | 26,3 |
| `uart9600inv` | `seuils 1 5000` | 210 | `motif uart9600inv` | 26,3 |
| `wtc` | `seuils 1 5000` | 240 | `motif wtc` | 56,9 |
| `krona` | `seuils 1 19000` | 315 | `motif krona` | 134,0 |
| `rafale` | `seuils 1 5000` | 195 | `motif rafale` | 11,0 |

Contenus (identiques dans `src/motifs.cpp` et `tools/signaux.py`) :
- `uartNNN` : 8N1 à NNN bauds, repos haut (`inv` : repos bas, niveaux inversés),
  octets `A5 5A 00 FF i s` (i = index & 0xFF, s = somme & 0xFF), pause de 20 ms ;
- `wtc` : distance d'impulsion, T = 750 µs, départ 2T bas, « 0 » = 1T haut +
  1T bas, « 1 » = 1T haut + 3T bas, 16 bits `0x0100 << (index % 8)`, puis une
  réponse simulée de la carte 4T après : 8 bits `index & 0xFF` ; pause de 6 ms ;
- `krona` : `55 k ~k 00 s` (k = index % 8), 500 bauds 8N1 inversé (repos bas),
  4 ms entre deux octets, 18 ms après la trame ;
- `rafale` : 100 000 paliers de 100 µs (un front toutes les 100 µs pendant 10 s),
  une seule trame, pause de 1 s.

## 5. Déroulé d'un motif

1. L'agent lance l'enregistrement (réglages du §4) :
   `python3 tools/serie_enregistre.py $PORT_SONDE banc-v<variante>-<motif> "capture tout" "seuils 1 <silence>" --duree <s>`.
2. Dès que le terminal affiche la réponse `ok` de `seuils`, l'utilisateur tape
   `motif <motif>` dans la console du générateur.
3. L'utilisateur regarde défiler `motif <motif> trame <index>` jusqu'à
   `motif <motif> fini : 1000 trames` ; l'enregistrement s'arrête seul.
4. L'agent lance `banc.py`, `analyse.py auto` et `json_check.py` sur le fichier
   écrit, et note les résultats au §7.

## 6. Critères (§10 de la spec)

| # | Critère | Comment on le vérifie | Tâche |
|---|---|---|---|
| 1 | Pour chaque motif, 1 000 trames décodées **au bit près** par `analyse.py auto`, sans forcer le décodeur | `banc.py` : `critere 1 : 1000 / 1000` et décodeur attendu ; `analyse.py auto` : l'hypothèse 1 est ce décodeur, 0 erreur | 16 |
| 2 | Durées à ±2 µs du nominal, une fois corrigé le décalage de l'étage ; asymétrie inférieure à 5 µs, ou documentée et compensée | sans FX2 : `banc.py` donne le `decalage suggere` (asymétrie de toute la chaîne), puis `--decalage-us` et `critere 2 : ... OK`. Avec le FX2 : une voie sur la LIGNE à travers 47k/68k, une voie sur GPIO6, délai et asymétrie de l'étage mesurés | 16 (sans FX2), puis à l'arrivée du FX2 |
| 3 | Rafale : aucune perte, ou une perte signalée par `debord`, et le débit maximal documenté | `banc.py <capture> rafale` : `critere 3`, compteurs de la sonde (`debord`, `lignes_perdues`, `sautes`) | 16 |
| 4 | 10 min de `krona` par le Wi-Fi, mode `tout`, sonde à son emplacement de test : zéro perte côté sonde, trous de `n` côté Mac sous 0,1 %, avec le RSSI | `hotte_udp.py enregistre`, `json_check.py --jsonl`, compteurs | 21 |
| 5 | Collision détectée et émission arrêtée ; à défaut, la limite est documentée | étage d'injection monté au banc (§9) ; `impulsions 500 50` du générateur pendant une injection : résultat `collision`, et la trame capturée s'arrête à l'impulsion du générateur | 24 |
| 6 | Consommation de la sonde relevée, Wi-Fi actif | USB d'abord (tâche 16), Wi-Fi actif ensuite | 16 (USB), 21 (Wi-Fi) |

## 7. Résultats

### Banc 0 : les firmwares seuls, sans étages (28/09/2026)

En attendant les pièces, les deux C6 sont reliés **directement** : GPIO7 du
générateur sur GPIO6 de la sonde, masses communes, les deux sur l'USB du Mac
(câblage fait USB débranché). Ni NPN, ni pull-up, ni étage d'écoute, ni
5 V. Les deux inversions s'annulent : le générateur met GPIO7 haut pour une
ligne basse, et la sonde, en `inverse` (réglage par défaut), lit GPIO bas
comme bus haut. Ce banc valide les firmwares et la chaîne d'outils (capture
RMT, découpe, décodeurs, `banc.py`), **pas les étages** : variantes, décalage,
tensions et consommation restent pour la tâche 16. Les motifs ont été lancés
par un script de l'agent : réglages du §4, générateur mis à `stop` avant
chaque capture, sa console lue pendant le motif.

Sonde `0.1.0-2b223b1` sur `/dev/cu.usbmodem144401`, générateur
`0.1.0-68262a1` sur `/dev/cu.usbmodem144201`.

| Motif | Fichier `logs/` | Trames reconnues / 1000 | Décodeur de `auto` | Écart moyen hauts / bas (µs) | Écart max (µs) | Décalage suggéré (µs) | Verdict |
|---|---|---|---|---|---|---|---|
| `uart500` | `2026-09-28-1348-banc0-uart500.jsonl` | 1000 | uart 500 bauds, 0 erreur | −0,01 / −0,01 | 1 | 0,0 | OK |
| `uart500inv` | `2026-09-28-1351-banc0-uart500inv.jsonl` | 1000 | uart 500 bauds inverse, 0 erreur | −0,01 / −0,01 | 1 | 0,0 | OK |
| `uart2400` | `2026-09-28-1340-banc0-uart2400.jsonl` | 1000 | uart 2400 bauds, 0 erreur | 0,00 / 0,00 | 1 | 0,0 | OK |
| `uart2400inv` | `2026-09-28-1342-banc0-uart2400inv.jsonl` | 1000 | uart 2400 bauds inverse, 0 erreur | 0,00 / 0,00 | 1 | 0,0 | OK |
| `uart9600` | `2026-09-28-1339-banc0-uart9600.jsonl` | 1000 | uart 9600 bauds, 0 erreur | 0,00 / 0,00 | 1 | 0,0 | OK |
| `uart9600inv` | `2026-09-28-1340-banc0-uart9600inv.jsonl` | 1000 | uart 9600 bauds inverse, 0 erreur | 0,00 / 0,00 | 1 | 0,0 | OK |
| `wtc` | `2026-09-28-1343-banc0-wtc.jsonl` | 1000 | distance d'impulsion T = 750 µs, 0 erreur | 0,00 / 0,00 | 1 | 0,0 | OK |
| `krona` | `2026-09-28-1345-banc0-krona.jsonl` | 1000 (1250 réceptions, 750 trames comparées) | uart 500 bauds inverse, 0 erreur | −0,01 / −0,02 | 1 | 0,0 | OK |
| `rafale` | `2026-09-28-1344-banc0-rafale.jsonl` | critère 3 : 1 / 1 rafale complète, aucune perte (10 000 fronts/s) | — | 0,00 / 0,00 | 1 | 0,0 | OK |

Pour tous les motifs : `debord`, `lignes_perdues` et `sautes` restent à 0, et
`json_check.py` ne signale ni erreur ni trou de `n`.

Défauts trouvés par ce banc, puis corrigés :
- `68262a1`, générateur : console fermée, chaque ligne `motif … trame N`
  attendait 2 s (HWCDC : 20 essais de 100 ms), et le motif tombait à une trame
  toutes les 2 s. La ligne est maintenant sautée et comptée (ligne `fini`).
- `2b223b1`, sonde : dans une réception à nombre pair de durées, le mot qui
  porte le marqueur de fin du RMT reprend la dernière durée, qui était comptée
  deux fois. Premier relevé : trame 0 de `krona` (repos pris 18 ms avant, sous
  le silence de 19 ms), 2000 µs lus 4000, soit 0xFF lu 0xFE, d'où
  `critere 1 : 999 / 1000`. Reproduit avec `uart9600inv` et une pause de 3 ms :
  208 µs lus 416. Sur la hotte, une réception peut aussi commencer par un
  palier de repos, par exemple si la capture démarre en pleine trame.

Observation sans effet sur les critères : la pause du générateur vaut la
valeur demandée plus 48 à 51 µs (médiane). Mais 3 à 10 pauses sur 1000 durent
1 à 4 ms de plus, la tâche `loop` du générateur ayant pris du retard. Seul
compte ici un repos au moins égal au silence de la sonde.

Par le Wi-Fi, en préliminaire au critère 4 (§8.1, puis §8.4 adapté) : sonde
`0.1.0-2b223b1` alimentée par l'USB du Mac (pas par la batterie), posée sur le
bureau à côté du Mac ; le motif est lancé par le script de l'agent. `krona`,
4 500 trames (10 min 3 s), enregistrées 660 s par `hotte_udp.py enregistre` :
`2026-09-28-1417-banc0-wifi-krona.jsonl`.

| RSSI (dBm) | Critère 1 | Écart max (µs) | Trous de `n` (`json_check`) | Compteurs de la sonde | H1 | `wifi.pertes` | Verdict |
|---|---|---|---|---|---|---|---|
| −75 à −64 (22 relevés) | 4500 / 4500 | 1 | 0 sur 7 179 lignes (0,000 %) | `debord`, `lignes_perdues`, `sautes`, `json_perdus` : +0 | 0 rejetée, 0 renvoi, 1 session | 0 | OK |

Reste pour la tâche 21 : la même mesure sur la batterie, à l'emplacement de
test.

### Montage et firmwares

Sonde sur : `boîtier` (détaché de la hotte, §2.1) ou `plaque` (plaque d'essai
du banc). Contrôle `TP−` vers la terre de la fiche et vers la vis de la
carcasse : boîtier seulement, avant tout USB, une ligne par séance.

| Date | Tâche | Variante (R_pu) | Sonde sur | `TP−` → terre / vis (boîtier) | `fw` de la sonde | `fw` du générateur | `PORT_SONDE` | `PORT_GEN` | LIGNE au repos (V) |
|---|---|---|---|---|---|---|---|---|---|
| 05/11/2026 | 16 | 1 (10k) | boîtier | sans objet : `X1` vide, aucun câble vers la hotte | 0.1.0-5d01e4a | nanoESP32-C6 (MUSE LAB), flashé le 04/11 | `usbmodem144301` | `usbmodem144401` | non mesurée |
| 05/11/2026 | 16 | 2 (4,7k + 1 nF) | boîtier | sans objet : `X1` vide, aucun câble vers la hotte | 0.1.0-5d01e4a | nanoESP32-C6 (MUSE LAB), flashé le 04/11 | `usbmodem144301` | `usbmodem144401` | non mesurée |
| 05/11/2026 | 16b | 1 (10k) | boîtier | sans objet : `X1` vide, aucun câble vers la hotte | 0.1.0-5d01e4a | nanoESP32-C6 (MUSE LAB), flashé le 04/11 | `usbmodem144301` | `usbmodem144401` | 4,4 |
| 09/11/2026 | 16b | 2 (4,7k + 1 nF) | boîtier | sans objet : `X1` vide, aucun câble vers la hotte | 0.1.0-5d01e4a | nanoESP32-C6 (MUSE LAB), flashé le 04/11 | `usbmodem144301` | `usbmodem144401` | 4,74 |
| | 21 | 1 (10k) | | | | | | | |
| 10/11/2026 | 24 | 1 (10k) | boîtier ; étage d'injection sur la plaque d'essai, R3 dans les contacts M01-Q01 du boîtier | sans objet : `X1` vide, aucun câble vers la hotte | 0.1.0-8edfb6a | nanoESP32-C6 (MUSE LAB), flashé le 04/11 | `usbmodem144301` | `usbmodem144401` | 4,36 (diviseur de l'analyseur en place) |

### Critères 1 et 2, variante 1 (10k)

| Motif | Fichier `logs/` | Trames reconnues / 1000 | Décodeur de `auto` | Écart moyen hauts / bas (µs) | Écart max (µs) | Décalage suggéré (µs) | Verdict |
|---|---|---|---|---|---|---|---|
| `uart500` | `2026-11-05-0049-banc-v1-uart500.jsonl` | 1000 | uart 500 bauds | +0,76 / −0,79 | 1 | +0,8 | OK |
| `uart500inv` | `2026-11-05-0053-banc-v1-uart500inv.jsonl` | 1000 | uart 500 bauds inverse | +0,76 / −0,79 | 1 | +0,8 | OK |
| `uart2400` | `2026-11-05-0117-banc-v1-uart2400.jsonl` | 1000 | uart 2400 bauds | +0,77 / −0,78 | 1 | +0,8 | OK |
| `uart2400inv` | `2026-11-05-0119-banc-v1-uart2400inv.jsonl` | 1000 | uart 2400 bauds inverse | +0,78 / −0,78 | 1 | +0,8 | OK |
| `uart9600` | `2026-11-05-0121-banc-v1-uart9600.jsonl` | 1000 | uart 9600 bauds | +0,78 / −0,78 | 1 | +0,8 | OK |
| `uart9600inv` | `2026-11-05-0122-banc-v1-uart9600inv.jsonl` | 1000 | uart 9600 bauds inverse | +0,78 / −0,78 | 1 | +0,8 | OK |
| `wtc` | `2026-11-05-0124-banc-v1-wtc.jsonl` | 1000 | distance d'impulsion, T = 751 µs | +0,78 / −0,78 | 1 | +0,8 | OK |
| `krona` | `2026-11-05-0126-banc-v1-krona.jsonl` | 1000 (1 250 réceptions recollées) | uart 500 bauds inverse | +0,77 / −0,79 | 1 | +0,8 | OK |

Premier essai `uart500` (`2026-11-05-0046-…`) : 964 trames parfaites, les 36
dernières perdues parce que l'enregistrement s'est arrêté 5 s avant la fin du
motif (marge de 20 s). Refait avec 60 s de marge (§4).

### Critères 1 et 2, variante 2 (4,7k + 1 nF)

| Motif | Fichier `logs/` | Trames reconnues / 1000 | Décodeur de `auto` | Écart moyen hauts / bas (µs) | Écart max (µs) | Décalage suggéré (µs) | Verdict |
|---|---|---|---|---|---|---|---|
| `uart500` | `2026-11-05-1254-banc-v2-uart500.jsonl` | 1000 | uart 500 bauds | −1,24 / +1,22 | 2 | −1,2 | OK |
| `uart500inv` | `2026-11-05-1259-banc-v2-uart500inv.jsonl` | 1000 | uart 500 bauds inverse | −1,24 / +1,21 | 2 | −1,2 | OK |
| `uart2400` | `2026-11-05-1305-banc-v2-uart2400.jsonl` | 1000 | uart 2400 bauds | −1,22 / +1,22 | 2 | −1,2 | OK |
| `uart2400inv` | `2026-11-05-1309-banc-v2-uart2400inv.jsonl` | 1000 | uart 2400 bauds inverse | −1,23 / +1,22 | 2 | −1,2 | OK |
| `uart9600` | `2026-11-05-1313-banc-v2-uart9600.jsonl` | 1000 | uart 9600 bauds | −1,23 / +1,23 | 2 | −1,2 | OK |
| `uart9600inv` | `2026-11-05-1316-banc-v2-uart9600inv.jsonl` | 1000 | uart 9600 bauds inverse | −1,22 / +1,22 | 2 | −1,2 | OK |
| `wtc` | `2026-11-05-1320-banc-v2-wtc.jsonl` | 1000 | distance d'impulsion, T = 749 µs | −1,22 / +1,21 | 2 | −1,2 | OK |
| `krona` | `2026-11-05-1324-banc-v2-krona.jsonl` | 1000 (1 250 réceptions recollées) | uart 500 bauds inverse | −1,24 / +1,21 | 2 | −1,2 | OK |

Premier essai `uart500` (`2026-11-05-1250-…`) : 872 trames parfaites, les 128
dernières perdues, l'enregistrement s'étant arrêté avant la fin du motif (marge
de 60 s). Refait avec 180 s de marge (§4).

### Décalage retenu (critère 2)

| Variante | Décalage retenu (`--decalage-us`) | Écart max après correction (µs) | Remarque |
|---|---|---|---|
| 1 (10k) | 0 (aucun nécessaire) | 1 | décalage suggéré +0,8 µs, sous la résolution de 1 µs de la capture ; écart max 1 µs sans correction |
| 2 (4,7k + 1 nF) | 0 (aucun nécessaire) ; −1 en option | 2 sans correction ; 1 avec `--decalage-us -1` (`uart9600`, `wtc`, `krona`) | décalage suggéré −1,2 µs : le signe s'inverse par rapport à la variante 1, car le 1 nF ralentit la remontée de la LIGNE et les hauts sont capturés plus courts ; écart max 2 µs, à la limite du critère sans le dépasser |

### Critère 2 à l'analyseur (tâche 16b)

Analyseur et fréquence d'échantillonnage : FX2 « 24MHz8CH » (pilote `fx2lafw`,
vu comme « Saleae Logic »), 24 MHz, 50 M échantillons, déclenchement sur un
front descendant de D0, par `sigrok-cli` 0.7.2 (PulseView 0.4.2, Intel sous
Rosetta, s'est figé au lancement). Délais calculés sur tous les fronts de la
capture (fichier `.sr` converti en VCD), pas seulement 20. Instrument des
niveaux de la LIGNE : ☒ aucun (le FX2 ne donne que des instants) ☐ oscilloscope : ____.

Diviseur de l'option 5b (FABRICATION §6.6), avant le premier USB : `R6` posée
à 47 Ω au lieu de 47 kΩ, passée inaperçue aux contrôles e) et g), vue au
contrôle « LIGNE vers GND » (0 Ω, FX2 branché éteint) ; remplacée. Puis
`TP_Dp` → `V2` : 40 kΩ ; `V2` → GND : 50 kΩ ; `TP_Dp` → `TP−` : 72 kΩ (FX2
débranché), 47 à 55 kΩ (FX2 branché éteint). Multimètre à calibre automatique.

Délais sur 20 fronts de chaque sens, moyenne / max, en µs (§2.3) : étage =
LIGNE (D0) vers GPIO6 (D1) ; Q3 = GPIO7 du générateur (D2) vers la LIGNE,
facultatif. Asymétrie = descendant − montant (fronts de la LIGNE).

| Variante | Motif | Fichiers `logs/` (`.sr`, `.jsonl`) | Étage : descendant | Étage : montant | Asymétrie de l'étage | Q3 (D2) : asymétrie | N retenu (tâche 16) | `banc.py`, même capture : trames, décalage suggéré | Remarque |
|---|---|---|---|---|---|---|---|---|---|
| 1 (10k) | `uart9600` | `2026-11-05-banc-v1-fx2-uart9600.sr`, `2026-11-05-2223-banc-v1-fx2-uart9600.jsonl` | 1,01 / 1,04 (289 fronts) | −0,23 / −0,25 (290 fronts) | 1,24 | non posé | 0 | 20 / 20, +0,6 µs | montant négatif : l'étage bascule (LIGNE vers 1,2 V) avant le seuil de D0 (LIGNE vers 2,5 V) |
| 1 (10k) | `wtc` | `2026-11-05-banc-v1-fx2-wtc.sr`, `2026-11-05-2227-banc-v1-fx2-wtc.jsonl` | 1,01 / 1,04 (519 fronts) | −0,23 / −0,25 (520 fronts) | 1,24 | non posé | 0 | 20 / 20, +0,7 µs | idem |
| 2 (4,7k + 1 nF) | `uart9600` | `2026-11-09-banc-v2-fx2-uart9600-2.sr`, `2026-11-09-1302-banc-v2-fx2-uart9600.jsonl` | 1,06 / 1,08 (289 fronts) | −0,95 / −1,00 (290 fronts) | 2,01 | non posé | 0 | 20 / 20, −1,2 µs | une capture de 12 h 45 (`…-uart9600.sr`, sans enregistrement de la sonde, USB de la sonde déconnecté juste avant) donnait 2,14 / −1,42 / 3,55 |
| 2 (4,7k + 1 nF) | `wtc` | `2026-11-09-banc-v2-fx2-wtc.sr`, `2026-11-09-1306-banc-v2-fx2-wtc.jsonl` | 1,43 / 1,46 (519 fronts) | −1,18 / −1,25 (520 fronts) | 2,61 | non posé | 0 | 20 / 20, −0,6 µs | |

Asymétrie de l'étage sous 5 µs : ☒ oui ☐ non (elle est alors documentée ici
et compensée par `--decalage-us`).

**Pour l'injection (`tol_us`)** : plus grand délai mesuré (étage, plus Q3 si
D2 est posé) + 10 µs de marge = 2,17 + 10 = 12,2 µs (Q3 non mesuré) ; on garde 20 µs, la valeur par
défaut, si le calcul donne moins. Valeur reportée dans l'avenant de l'étape 6
(`RECONNAISSANCE.md`) et réglée avant les essais d'injection du banc
(`injection regle tol_us <valeur>`).

### Critère 3 : rafale

| Variante | Fichier `logs/` | Rafales complètes | Parties avec `debord` | Réceptions incomplètes | `debord` / `lignes_perdues` / `sautes` (hausse) | Débit tenu | Verdict |
|---|---|---|---|---|---|---|---|
| 1 (10k) | `2026-11-05-0130-banc-v1-rafale.jsonl` | 1 / 1 (99 999 durées) | 0 | 0 | +0 / +0 / +0 | 10 000 fronts/s | OK |
| 2 (4,7k + 1 nF) | `2026-11-05-1330-banc-v2-rafale.jsonl` | 1 / 1 (99 999 durées) | 0 | 0 | +0 / +0 / +0 | 10 000 fronts/s | OK |

### Critère 4 : Wi-Fi (tâche 21)

| Date | Emplacement | RSSI (dBm) | Durée | `lignes_perdues` / `debord` / `sautes` | Trous de `n` (Mac) | Verdict |
|---|---|---|---|---|---|---|
| 09/11/2026 | table du banc, sonde sur la batterie, à 2,5 m du point d'accès proche ; sonde `cccd987` rattachée au point d'accès lointain (canal 1, un étage plus bas) | −97 à −90 (22 relevés) | 660 s (`2026-11-09-1612-banc-wifi-krona.jsonl`) | +0 / +0 / +0 | 91 trous, 189 lignes perdues sur 6 663 (2,758 %) ; critère 1 : 4105 / 4500 (91,2 %) | ÉCHEC : mauvais point d'accès |
| 10/11/2026 | même place ; sonde `8edfb6a` (balayage du démarrage), sur le point d'accès proche (canal 6) tout l'essai, `wifi.pertes` 0 | −74 à −65 (23 relevés) | 660 s (`2026-11-10-1356-banc-wifi-krona-bal.jsonl`) | +0 / +0 / +0 | 43 trous, 115 lignes perdues sur 7 050 (1,605 %) ; critère 1 : 4397 / 4500 (97,7 %) | ÉCHEC : coupures Wi-Fi périodiques, hors de la sonde |

Diagnostic (09 et 10/11) :

- **Choix du point d'accès (corrigé).** Sur la batterie, après un démarrage à
  froid, la sonde rejoignait parfois le point d'accès lointain (−95 dBm, canal
  1) au lieu du proche (−64 à −78 dBm, canal 6), même après `01d7741`
  (balayage de tous les canaux, tri par signal) : 5 démarrages sur 8. Le
  champ `wifi.balayage` de `8edfb6a` montre ce que la sonde voit avant de
  choisir ; avec lui, 5 démarrages à froid sur 5 sur le point d'accès proche.
  Cause exacte non établie (supposé : le premier balayage d'un démarrage à
  froid rate le point d'accès proche ; le balayage ajouté occupe la radio 2 s
  avant la connexion). Sur l'USB du Mac : 6 sur 6 avant comme après.
- **Pertes restantes (hors de la sonde).** Les trous du 10/11 tombent par
  salves d'environ 0,5 s (côté sonde), toutes les 17 s pendant le motif.
  Ping de 2 min à 0,1 s depuis le Mac, sans motif : la sonde perd 0,7 à
  2,3 % en salves toutes les 20 à 21 s, avec le firmware actuel comme avec
  `5d01e4a`, sur la batterie comme sur l'USB du Mac, canal du point d'accès
  en automatique comme fixé ; en même temps, 0 % vers le point d'accès
  lui-même (joint par le CPL seul) et vers la box (Ethernet). La coupure est
  donc sur le lien Wi-Fi entre le point d'accès et la sonde. Elle n'existait
  pas le 09/11 vers 13 h – 14 h 20 (aucun trou sur 30 min, ni sur les
  captures de 107 s du banc 16b). Cause non établie : point d'accès, ou
  brouilleur 2,4 GHz ; reste à pinguer un deuxième client 2,4 GHz du même
  point d'accès en même temps que la sonde.
- **Suite.** Le §8.4 se refait quand le lien est propre : 2 min de ping à
  0,1 s (`ping -i 0.1 -c 1200 hotte-sonde.local`) sans salve avant les 10 min.
  Le produit passe par Thread, pas par le Wi-Fi : ce défaut ne touche que le
  banc de la sonde.
- **04/12/2026, à l'emplacement de l'étape 4** (sonde seule, alimentée par un
  chargeur USB mural, posée sur le plan de travail à côté du boîtier de mesure,
  sous la hotte) : `ping -i 0.1 -c 1200 hotte-sonde.local` depuis le Mac du
  bureau : 1 196 réponses sur 1 200 (0,3 % perdus) ; deux salves (n° 458 à 464,
  environ 0,7 s, et 768 à 772, environ 0,5 s, à 31 s d'écart) et deux absences
  isolées ; délai moyen 43 ms, maximum 1,1 s (la plupart des « perdus » de ces
  salves arrivent en retard). Mieux que le 10/11, mais pas « sans salve » : le
  critère 4 reste à refaire avant l'étape 5. Journal :
  `logs/2026-12-04-2010-ping-sonde-cuisine.log` (local).
- **05/12/2026, même emplacement, hotte débranchée** (test demandé par
  l'utilisateur : la batterie polluerait-elle le Wi-Fi ?) : 2 min de ping à
  0,1 s, l'un après l'autre, sans rien déplacer : sonde **sur la batterie**
  (13 h 57) : **2,0 %** perdus ; sonde **sur le chargeur mural** (14 h 01) :
  **3,3 %**. La batterie n'est pas en cause, ni la hotte (débranchée). Avec le
  0,3 % du 04/12 à 20 h 10 et le 0,11 % du critère 4 (05/12, 12 h 42), le lien
  de la cuisine varie fortement au fil de la journée : cause dans
  l'environnement radio. Pendant ces deux essais (et toute l'étape 5), un iPad
  Pro allumé et la batterie Anker (Bluetooth désactivé) étaient à 10 cm de la
  sonde. Essais suivants, 2 min chacun, hotte débranchée :

  | Heure | Sonde alimentée par | Batterie | iPad | Pertes |
  |---|---|---|---|---|
  | 13 h 57 | batterie | à côté | à 10 cm | 2,0 % |
  | 14 h 01 | chargeur | à côté | à 10 cm | 3,3 % |
  | 14 h 06 | chargeur | à plus de 3 m | à plus de 3 m | 0,2 % |
  | 14 h 11 | batterie | à côté | à plus de 3 m | 0,0 % |
  | 14 h 15 | chargeur | à plus de 3 m | à 10 cm | 0,4 % |

  Ni la batterie seule ni l'iPad seul ne refont les 2 à 3 % : soit le lien
  s'est amélioré de lui-même après 14 h (environnement), soit les deux ensemble
  gênent (supposé : échange Bluetooth entre l'iPad et la batterie). À trancher
  en refaisant la configuration de 14 h 01. En attendant, règle pratique :
  tablette et téléphone à plus de 1 m de la sonde pendant une capture.

### Critère 5 : collision (tâche 24)

| Date | Essai (§9) | Résultat de `injection` | Émission arrêtée ? | Remarque |
|---|---|---|---|---|
| 10/11/2026 | 9.1 refus : sans montage, sans armement | `non montee`, `non armee` | — | GPIO7 0,03 V, LIGNE 4,36 V ; `tol_us` laissé à 20 |
| 10/11/2026 | 9.2 injection simple × 10 | `ok` : 10 / 10 ; écart max relu − émis : 4 µs | — | trame capturée identique (±2 µs après décalage) : 10 / 10 (±1 µs) ; `delai minimal` vu : oui (10 / 10) |
| 10/11/2026 | 9.3 collision × 10 | `collision` : 10 / 10 | bas le plus long sous 2 000 µs : 10 / 10 | 2 à 4 durées relues ; bas le plus long 500 µs à chaque essai |
| 10/11/2026 | 9.4 bus jamais silencieux | `delai`, attente 1 000 855 µs | `relu_us` vide : oui | |
| 10/11/2026 | 9.5 désarmement seul (30 s) | annonce reçue : oui ; puis `non armee` : oui | — | `arme_max_s` remis à 600 |
| 10/11/2026 | 9.6 fin | GPIO7 au repos : non remesuré (0,03 V au §9.1 ; la sonde voit ensuite la LIGNE au repos haut) | — | `injection monte 0` envoyé : oui ; `seuils 1 5000` ; par l'UDP, `injection regle` et `injection monte` : `interdite` |
| 10/11/2026 | 9.6 démontage, USB débranchés | étage d'injection démonté : oui | — | `TP_Dp` → broche 7, deux sens : OL / 4 110 kΩ (plus de 100 kΩ), mesuré depuis la LIGNE (J13), reliée à `TP_Dp` par le fil blanc |
| 02/12/2026 | 9.1 refus, étage soudé (1er passage) | `non montee`, `non armee` | — | GPIO7 0,002 V, LIGNE 4,369 V |
| 02/12/2026 | 9.2 × 10, étage soudé (1er passage) | `ok` : 10 / 10, mais **aucune durée relue** | — | annonce du firmware « aucun front relu » ; cause : pont d'étain froid L04-L05 (côté soudures) entre l'émetteur de Q2 et la masse (« Montage du 02/12 ») |
| 02/12/2026 | 9.2 × 10, étage soudé (après réparation) | `ok` : 10 / 10 ; 7 durées relues sur 7 ; écart max relu − émis : 4 µs | — | identique au 10/11 |
| 02/12/2026 | 9.3 collision × 10, étage soudé | `collision` : 10 / 10 | bas le plus long : 500 µs à chaque essai | identique au 10/11 |
| 02/12/2026 | 9.4, 9.5, 9.6, étage soudé | `delai` ; désarmement seul après 30 s ; `injection monte 0` | — | conformes |
| 02/12/2026 | 9.6 démontage, USB débranchés | R3 et R5 retirées : oui | — | `TP_Dp` → tulipe Q01 (broche 7), deux sens : OL / OL |

Montage du 10/11 : étage d'injection sur la plaque d'essai (§9 le permet ;
les contacts de l'étage soudé n'étaient pas encore reçus), Q2 en G18-G20, 10k
base-émetteur I19-I20, 470 Ω de H13 (LIGNE) à H18, émetteur à la masse par un
fil F20-D15 ; R3 (4,7k) dans les contacts M01-Q01 du boîtier, reliée à la base
de Q2 par un grippe-fil. Pièces mesurées : R_pu 9,96 kΩ, base-émetteur
9,99 kΩ, 470 Ω à 471,4 Ω, R3 4,722 kΩ. Contrôles hors tension avant tout USB :
émetteur de Q2 à la masse, LIGNE vers masse au-dessus de 10 kΩ dans les deux
sens, base de Q2 vers GPIO7 d'environ 4,7 kΩ (conformes, valeurs non notées) ;
GPIO7 vers GPIO6 : 478 / 200 kΩ (aucun pont). L'étage soudé (FABRICATION §6.7)
reste à poser avant l'étape 7.

Montage du 02/12 : étage d'injection **soudé sur le boîtier** (FABRICATION §6.7,
« Pose du 02/12/2026 »), R3 (4,723 kΩ) et R5 (471 Ω) dans leurs contacts tulipe
pour la séance ; breadboard en variante 1, générateur sur la grosse C6, fil blanc
vers `TP_Dp`, fil marron vers `TP−`. Contrôles hors tension : masse C6 → `TP−`
0 Ω ; broche 7 → base de Q3 4,692 kΩ ; 5V → LIGNE 9,5 kΩ (variante 1) ; LIGNE →
`TP−` 47,70 kΩ, puis 47,75 kΩ dans les deux sens avec R3 et R5. Premier passage :
injections émises mais jamais relues. Diagnostic : Q2 sain sur ses pattes (mode
diode 0,696 V aux deux jonctions, témoin Q3 0,682 V), émetteur sans masse (patte
L02 → `TP−` : OL) ; pont d'étain froid L04-L05 refait, puis L02 → `TP−` 0 Ω et
base → `TP−` 0,685 V (mode diode). Ce pont avait lu 0 Ω à la pose : il se fermait
sous la pression de la pointe, la plaque reposant sur des pattes non coupées
(coupées depuis). Les ports USB des deux C6 changent d'un branchement à l'autre :
identifier chaque carte (`info`) avant toute commande.

### Critère 6 : consommation de la sonde

| Date | Alimentation, instrument (§2.4) | Situation | Courant (mA) |
|---|---|---|---|
| 05/11/2026 | USB du Mac, sans Wi-Fi ; testeur USB FNIRSI FNAC-28, 5,15 V | capture active, bus au repos | 25,7 |
| 05/11/2026 | USB du Mac, sans Wi-Fi ; testeur USB FNIRSI FNAC-28, 5,15 V | capture active, motif `krona` (`2026-11-05-1342-banc-v2-courant.jsonl` : 1000 / 1000, verdict OK) | 25,7 à 25,8 |
| 09/11/2026 | batterie Anker Prime 250 W, Wi-Fi actif ; testeur USB FNIRSI FNAC-28 (§8.3) ; sonde au point d'accès lointain, −92 dBm | session UDP, bus au repos (`2026-11-09-1555-banc-conso-wifi.jsonl`) | 91 |
| 09/11/2026 | même montage | session UDP, motif `krona 400` | 95 à 141 en lecture courante ; pointes jusqu'à 223 |

### Batterie USB : 30 min en Wi-Fi (tâche 21)

| Date | Modèle de la batterie | Fichier `logs/` | Boots | `up_s` (début → fin) | Plus grand trou de `rx_ms` (s) | Verdict |
|---|---|---|---|---|---|---|
| 09/11/2026 | Anker Prime Power Bank 250 W (99,54 Wh) | `2026-11-09-1347-batterie-30min.jsonl` | 1 | 51 → 1 911 (croissant) | 0,256 | OK |

### Conclusions

- Débit maximal de la capture : 10 000 fronts/s tenus sans perte dans les deux
  variantes (rafale de 99 999 durées, compteurs `debord`, `lignes_perdues` et
  `sautes` inchangés). Au-delà, non testé. Les huit motifs passent à 1000 / 1000
  dans les deux variantes, et `analyse.py auto` reconnaît chaque codage sans le
  connaître d'avance (tâche 16, 05/11).
- Décalage et asymétrie retenus : aucun (`--decalage-us 0`). Décalage suggéré
  +0,8 µs en variante 1, −1,2 µs en variante 2 : le signe dépend du pull-up et
  de la capacité de la ligne (le 1 nF ralentit la remontée). Écart max sans
  correction : 1 µs en variante 1, 2 µs en variante 2. Sur la hotte,
  l'asymétrie se relit sur la vraie ligne (phase 5).
- Délai de l'étage à l'analyseur, et `tol_us` proposé (tâche 16b, 05 et
  09/11) : en variante 1, l'étage bascule 1,01 µs après le front descendant de
  la LIGNE et avant le seuil de D0 sur le front montant (−0,23 µs : l'étage
  bascule vers 1,2 V de LIGNE, D0 vers 2,5 V) ; asymétrie 1,24 µs, identique
  sur `uart9600` et `wtc`, à 0,05 µs près sur 1 600 fronts. En variante 2,
  les fronts lents du 1 nF agrandissent ces écarts de seuil : asymétrie de 2,0
  à 2,6 µs selon la capture (3,55 sur une capture faite après une
  déconnexion de l'USB de la sonde), stable à 0,05 µs près dans chaque
  capture ; le décalage suggéré par la sonde suit (−1,2 et −0,6 µs). Cause de
  la variation entre captures non établie (supposé : le 1 nF, ou l'état de la
  LIGNE après une manipulation). Toutes les asymétries restent sous 5 µs.
  `tol_us` : plus grand délai mesuré 2,17 µs + 10 = 12,2 µs, donc on garde
  20 µs, la valeur par défaut. Le diviseur 47k / 68k ne gêne pas la capture :
  4 motifs à 20 / 20, décalages suggérés comme au banc 16.
- Limites constatées : des bits de moins de 100 µs (plus de 10 000 fronts/s)
  restent à vérifier, par l'analyseur (tâche 16b) puis sur la vraie ligne ;
  consommation de la sonde, 25,7 mA par l'USB, sans Wi-Fi, que le bus soit au
  repos ou chargé (Wi-Fi actif : tâche 21) ; lancer un motif à la main demande
  jusqu'à 3 min de marge d'enregistrement (§4).

## 8. Par le Wi-Fi, sur la batterie (critères 4 et 6)

Même montage (§2, variante 1), **toujours sans aucune liaison avec la hotte**
(§2.1) : sonde sur le boîtier détaché (hotte débranchée pendant toute la
séance, fiche XH 4 broches retirée de l'embase, les deux **OL** relevés avant
tout USB, batterie comprise), ou sur la plaque d'essai du banc. La sonde parle
au Mac par le Wi-Fi (UDP, port 5480,
[PROTOCOLE-JSON.md §9](PROTOCOLE-JSON.md#9-transport-réseau--udp-sur-le-wi-fi)).
À partir du §8.2, elle est alimentée par la **batterie USB** de l'étape 5
(spec §12), pas par le Mac : sans hôte qui lit, l'USB ne ralentit jamais la
sonde. Le générateur reste sur l'USB du Mac, console ouverte ; le fil de masse
relie les deux C6. Rien de ce qui suit ne s'écrit dans ce fichier : ni SSID,
ni mot de passe, ni clé, ni adresse IP.

Ordre : Wi-Fi et clé (§8.1), trente minutes sur la batterie (§8.2),
consommation (§8.3), dix minutes de `krona` (§8.4).

### 8.1 Une fois : Wi-Fi et clé

1. **Identifiants Wi-Fi (l'utilisateur, au clavier).** Sonde sur l'USB du Mac. L'utilisateur
   ouvre une console **hors du dépôt**, pour que `log2file` n'enregistre pas le
   mot de passe :
   `cd ~ && ~/.platformio/penv/bin/pio device monitor -p $PORT_SONDE -b 115200`
   (ou, depuis le dépôt, avec `-f direct` en plus : un filtre donné en ligne de
   commande remplace ceux de `platformio.ini`, `log2file` compris).
   Il tape `wifi <ssid> <mdp>`, puis `info` quelques secondes plus tard. Le mot
   de passe se **tape à la main** : collé, il peut porter un caractère invisible
   (espace insécable, apostrophe typographique), et la sonde refuse en donnant
   l'octet et sa position (`wifi : refuse, rien ne change : mot de passe : octet 0xC2 en position 10 ...`).
   Attendu : `wifi : <ssid>, connecte, IP <a.b.c.d>, RSSI <-xx> dBm, mDNS hotte-sonde.local, 0 perte(s) depuis le demarrage`.
   Il ferme la console (Ctrl-C) pour libérer le port.
2. **Clé H1 (l'agent).** `python3 tools/hotte_udp.py cle $PORT_SONDE`.
   Attendu : `cle rangee dans /Users/<nom>/.config/hotte-sonde/cle (empreinte XXXXXXXX)`.
   La clé n'est jamais affichée.
3. **Chemin (l'agent).** `ping -c 3 hotte-sonde.local`, puis
   `python3 tools/hotte_udp.py session hotte-sonde.local --duree 15`.
   Attendu : `session XXXXXXXX ouverte`, `hello/base` avec `'transport': 'udp'`,
   `reponse id=1 fin ok « json 1 »`, un `etat` toutes les 2 s, `reseau/ip` avec
   le RSSI, et à la fin `0 rejetee(s)`.

### 8.2 Trente minutes sur la batterie

La batterie de l'étape 5 doit tenir la sonde en Wi-Fi 30 min sans se couper
(spec §12) : certaines batteries s'éteignent seules sous un faible courant.

1. **Sonde sur la batterie (l'utilisateur).** Le banc à l'emplacement de test (là où
   la sonde sera posée à l'étape 5), toujours sans liaison avec la hotte.
   L'utilisateur débranche la sonde du Mac et la branche sur la batterie : elle
   redémarre et rejoint le Wi-Fi. Après 10 s,
   `python3 tools/hotte_udp.py session hotte-sonde.local --duree 10` (l'agent)
   doit ouvrir la session.
2. **Motif sans fin (l'utilisateur).** `motif krona 0` dans la console du générateur.
3. **Enregistrement (l'agent)**, 31 min :
   `python3 tools/hotte_udp.py enregistre hotte-sonde.local batterie-30min "capture tout" "seuils 1 19000" --duree 1860`.
   À la fin, l'utilisateur tape `stop` dans la console du générateur.
4. **Verdict (l'agent)**, sur le fichier écrit :
   `python3 -c "import json,sys; L=[json.loads(x) for x in open(sys.argv[1])]; B={r['l']['boot'] for r in L if 'boot' in r['l']}; U=[r['l']['up_s'] for r in L if 'up_s' in r['l']]; T=[r['rx_ms'] for r in L]; print('boots', len(B), '; up_s', U[0], 'a', U[-1], '(croissant)' if U == sorted(U) else '(RECUL)', '; plus grand trou de rx_ms', max(b - a for a, b in zip(T, T[1:])) / 1000, 's')" logs/<fichier>.jsonl`.
   Attendu : `boots 1 ; up_s <début> a <fin> (croissant) ; plus grand trou de rx_ms <g> s`.
   La batterie convient si : **un seul boot** dans le fichier, `up_s`
   croissant jusqu'à **1 800 au moins**, et **aucun trou de `rx_ms` de plus
   de 10 s**. Sinon (la sonde a redémarré, ou s'est tue) : une autre batterie,
   et on recommence.
5. Noter le modèle de la batterie, la date et le résultat au §7 (« Batterie
   USB ») et dans [RECONNAISSANCE.md](RECONNAISSANCE.md#installation-et-instruments)
   (« Installation et instruments »).

### 8.3 Consommation, Wi-Fi actif (critère 6)

Sonde sur la batterie, pendant une session Wi-Fi avec le motif `krona`.
L'instrument est noté au §7 (critère 6). Deux méthodes :

- **Testeur USB**, s'il y en a un : entre la batterie et le câble USB de la
  sonde.
- **Sinon, multimètre en série sur VBUS**, depuis la batterie :
  1. batterie débranchée ; **l'USB-C de la sonde reste débranché pendant
     toute la mesure** : jamais deux sources sur sa broche `5V` ;
  2. un câble USB de la batterie, **ouvert** (fils VBUS et GND accessibles) :
     son fil GND sur `TP−` (le `GND` de la sonde) ; multimètre en courant
     continu, **calibre 200 mA**, borne mA sur le fil VBUS, COM sur la broche
     `5V` de la sonde ; sur le boîtier, `J2` reste ouvert ;
  3. brancher la batterie : la sonde démarre, capture active, et rejoint le
     Wi-Fi. Si le courant saute sans cesse, ou si la session tombe, la chute
     de tension dans le calibre est trop forte : passer sur l'entrée 10 A ;
  4. à la fin, débrancher la batterie, retirer le multimètre et le câble
     ouvert, puis rebrancher la batterie sur l'USB-C de la sonde.

Mesure : l'agent lance
`python3 tools/hotte_udp.py session hotte-sonde.local --duree 60`, l'utilisateur tape
`motif krona 400` dans la console du générateur et lit le courant moyen (de
l'ordre de 100 mA, spec §8.7 ; les pointes d'émission ne s'y lisent pas,
§2.4).

### 8.4 Dix minutes de `krona` (critère 4)

**Déplacé le 04/12/2026** : le critère 4 se fait à la cuisine, en ouverture de
l'étape 5 (`RECONNAISSANCE.md`, étape 5), sur le trafic du panneau (une trame
toutes les 500 ms), sonde en place. Le banc ci-dessous reste valable pour un
essai au bureau.

1. **Emplacement (l'utilisateur).** Sonde sur la batterie, à l'emplacement de test ;
   générateur sur l'USB du Mac, console ouverte ; fil de masse en place.
   Attendre 10 s après le branchement de la batterie, puis
   `python3 tools/hotte_udp.py session hotte-sonde.local --duree 10` (l'agent)
   doit ouvrir la session.
2. **Enregistrement (l'agent).**
   `python3 tools/hotte_udp.py enregistre hotte-sonde.local banc-wifi-krona "capture tout" "seuils 1 19000" --duree 660`.
   Dans un second terminal : `tail -f logs/live.log` (un résumé toutes les
   5 s).
3. **Motif (l'utilisateur).** Dès que le terminal affiche
   `reponse id=3 fin ok « seuils 1 19000 »`, l'utilisateur tape `motif krona 4500` dans
   la console du générateur : 4 500 trames de 134 ms, soit 10 min 3 s. Il
   regarde défiler `motif krona trame <index>` jusqu'à
   `motif krona fini : 4500 trames`. L'enregistrement s'arrête seul à 660 s.
4. **Verdicts (l'agent)**, sur le fichier écrit :
   - `python3 tools/json_check.py --jsonl logs/<fichier>.jsonl` : 0 erreur, et
     la ligne `n : ... (... ligne(s) perdue(s), X %)` ; il faut **X < 0,100**.
   - `python3 tools/banc.py logs/<fichier>.jsonl krona --n 4500 --decalage-us <retenu au §7>` :
     `compteurs de la sonde pendant la capture : debord +0, lignes_perdues +0, sautes +0`
     (zéro perte côté sonde) ; `critere 1` vaut 4500 / 4500 si le Wi-Fi n'a
     rien perdu.
   - RSSI pendant la capture :
     `python3 -c "import json,sys; r=[json.loads(l)['l']['wifi']['rssi_dbm'] for l in open(sys.argv[1]) if json.loads(l)['l'].get('bloc')=='ip']; print('RSSI', min(r), 'a', max(r), 'dBm sur', len(r), 'releves')" logs/<fichier>.jsonl`.
5. Noter au §7 (critère 4) : date, emplacement (en mots, sans adresse), RSSI,
   durée, hausses des compteurs, trous de `n`, verdict.

Si le critère échoue : noter le RSSI et `wifi.pertes`, rapprocher la sonde du
point d'accès et recommencer ; sinon, reprendre le risque « Wi-Fi trop
faible » du §13 de la spec (enregistrement local, relu par l'USB).

## 9. Injection et collision (critère 5)

Même montage (§2, variante 1), **toujours sans aucune liaison avec la hotte**
(§2.1) : sonde sur le boîtier détaché (hotte débranchée pendant toute la
séance, fiche XH 4 broches retirée de l'embase, les deux **OL** relevés avant
tout USB), ou sur la plaque d'essai du banc. On y ajoute l'**étage d'injection
de la sonde**
([WIRING.md §6](WIRING.md#6-étage-dinjection-voie-1--gpio7-vers-d_panneau-étape-7-seulement)),
son collecteur sur la LIGNE : sur le boîtier, à la place prévue (WIRING §4) ;
sur la plaque d'essai, à côté de l'étage d'écoute. Il n'est monté que pour ce
paragraphe et se démonte à la fin (§9.6). Tout se câble **les deux câbles USB
débranchés** :

```
  GPIO7 (sonde) ── 4,7k ──┬── base de Q2
                         10k
  TP− (GND sonde) ────────┴── émetteur de Q2
  LIGNE ── 470 Ω ──────────── collecteur de Q2      (GPIO7 haut → LIGNE tirée bas)
```

Contrôles hors tension, au multimètre, **avant tout USB** : GPIO7 de la sonde
n'est relié qu'au 4,7k ; GPIO6 n'est relié qu'au collecteur de Q1 et à son 10k
(**jamais GPIO6 et GPIO7 intervertis**) ; LIGNE vers masse, plus de 10 kΩ ; sur
le boîtier, le **OL** du §2.1 (`TP−` vers `TP+`, câble détaché). Aucun secteur : les deux C6 sont sur
l'USB du Mac.

La sonde parle au Mac soit par `tools/serie_enregistre.py` (mode machine,
fichier `.jsonl`), soit par une console humaine
(`~/.platformio/penv/bin/pio device monitor -p $PORT_SONDE -b 115200`), jamais
les deux à la fois. Résumé des injections d'un ou de plusieurs
enregistrements : chaque événement `injection`, chaque trame capturée de plus
d'une durée, et le plus long palier bas capturé :

```
python3 -c "
import json, os, sys
for f in sys.argv[1:]:
    n = os.path.basename(f)
    ms = [json.loads(l)['l'] for l in open(f)]
    for m in ms:
        if m['t'] == 'injection':
            print(n, 'injection', m['id'], m['resultat'], 'attente', m['attente_us'], 'emises', m['dur_us'], 'relues', m['relu_us'])
        elif m['t'] == 'trame' and len(m['dur_us']) > 1:
            print(n, 'trame', m['niv0'], m['dur_us'])
    bas = [d for m in ms if m['t'] == 'trame' for i, d in enumerate(m['dur_us']) if (i % 2 == 0) == (m['niv0'] == 'bas')]
    print(n, 'bas le plus long :', max(bas) if bas else None, 'us')
" logs/<fichier>.jsonl [...]
```

### 9.1 Au repos, puis refus

Console humaine de la sonde, générateur arrêté (`stop`).

1. `info` : `ecoute GPIO6, injection GPIO7 (tenue basse)`. Au multimètre :
   GPIO7 à 0 V, LIGNE à 5 V environ.
2. `injection` : `injection : etage non monte (GPIO7), desarmee`, puis les
   valeurs (`bas_max_us 3000, total_max_us 200000, ...`).
3. `injecte durees 1000` : `injecte : non montee ('injection monte 1' par l'USB)`.
4. `injection on` : `injection : non montee ('injection monte 1' par l'USB, etage monte)`.
5. `injection monte 1` : `injection : etage declare monte (GPIO7), desarmee`.
6. `injecte durees 1000` : `injecte : non armee ('injection on')`.
7. Si le §7 (« Critère 2 à l'analyseur ») propose un `tol_us` au-dessus de 20 :
   `injection regle tol_us <valeur>` ; les valeurs affichées le montrent.
8. Fermer la console (Ctrl-C).

### 9.2 Injection simple, relue par la voie 1

Générateur arrêté (`stop`) : la LIGNE est au repos haut.

1. `python3 tools/serie_enregistre.py $PORT_SONDE banc-injection "injection on" "injecte durees 1500 750 750 750 750 2250 750" "injecte durees 1000" --duree 6`.
   Attendu : `id=2 injection on : ok (injection armee pour 600 s ('injection off' pour desarmer))`,
   `id=3 injecte durees 1500 750 750 750 750 2250 750 : accepte`,
   `id=4 injecte durees 1000 : refuse (injecte : delai minimal (3000 ms entre deux injections))`.
2. Résumé (commande plus haut) sur le fichier écrit. Attendu :
   - `injection 3 ok attente <a> emises [1500, 750, 750, 750, 750, 2250, 750] relues [...]` :
     7 durées relues, chacune à 20 µs (`tol_us`) au plus de la durée émise ;
   - `trame bas [...]` : la même trame, capturée par la voie 1, 7 durées à
     ±2 µs des émises une fois corrigé le décalage retenu au §7.
3. `python3 tools/json_check.py --jsonl logs/<fichier>.jsonl` : 0 erreur.
4. Recommencer 10 fois (le délai minimal de 3 s est tenu : chaque lancement
   dure plus de 6 s) ; noter les `ok` et le plus grand écart relu − émis.

Si une injection simple donne `collision` : le délai des étages dépasse
`tol_us`. Noter l'écart, puis, par la console, `injection regle tol_us <écart + 10>`,
et recommencer ; la valeur retenue ira dans l'avenant de l'étape 6.

### 9.3 Collision provoquée

La sonde émet `500 20000 500 20000 2500` : deux impulsions basses de 500 µs
séparées de 20 ms, puis, 20 ms plus loin, une impulsion basse de **2 500 µs**,
plus longue que tout ce que la LIGNE porte d'autre. Le générateur tire la ligne
500 µs toutes les 50 ms. La sonde attend 20 ms de silence après une impulsion :
la suivante tombe donc toujours avant la fin du second palier haut. Si
l'émission s'arrête à la collision, le palier bas de 2 500 µs ne passe jamais
sur la LIGNE.

1. Générateur : `impulsions 500 50` (sans fin). Il affiche `impulsion 0`,
   `impulsion 1`...
2. Sonde, dix fois :
   `for i in 1 2 3 4 5 6 7 8 9 10; do python3 tools/serie_enregistre.py $PORT_SONDE banc-collision-$i "seuils 1 30000" "injection on" "injecte durees 500 20000 500 20000 2500" --duree 4; done`.
   Le silence de capture de 30 ms réunit l'injection et l'impulsion qui la
   heurte en une seule réception ; les impulsions suivantes, 49,5 ms plus
   loin, font chacune la leur.
3. Générateur : `stop`.
4. Résumé sur les dix fichiers (`logs/*-banc-collision-*.jsonl`). Attendu pour
   chacun :
   - `injection 4 collision ... relues [...]` (`id` 4 : `injecte` est la
     troisième commande donnée, après `json 1 bail 0` qui prend l'`id` 1) :
     de 1 à 4 durées relues, la dernière finissant au front où la collision a
     été vue (l'impulsion du générateur, ou sa fin si elle a commencé pendant
     un palier bas de la sonde) ;
   - `bas le plus long : <500 à 1 000> us`, **sous 2 000 µs** : l'impulsion de
     2 500 µs n'est jamais partie, **l'émission s'est arrêtée**. Sans arrêt,
     on lirait 2 500.

### 9.4 Bus jamais silencieux

1. Générateur : `motif wtc 0` (sans fin : pauses de 6 ms, jamais 20 ms de
   silence).
2. Sonde : `python3 tools/serie_enregistre.py $PORT_SONDE banc-delai "injection on" "injecte durees 1000" --duree 4`.
3. Résumé. Attendu : `injection 3 delai attente <environ 1000000> emises [1000] relues []` :
   rien n'est émis.
4. Générateur : `stop`.

### 9.5 Désarmement seul

Console humaine de la sonde.

1. `injection regle arme_max_s 30`, puis `injection on` :
   `injection armee pour 30 s ('injection off' pour desarmer)`.
2. Attendre 35 s : `[injection] desarmee seule (30 s ecoulees)` s'affiche.
3. `injecte durees 1000` : `injecte : non armee ('injection on')`.
4. `injection regle arme_max_s 600`.

### 9.6 Fin

1. Console : `injection monte 0` (la sonde retournera sur la hotte sans étage
   d'injection jusqu'à l'étape 7), `seuils 1 5000`, puis `injection` :
   `injection : etage non monte (GPIO7), desarmee`.
2. Au multimètre : GPIO7 à 0 V, LIGNE à 5 V environ.
3. Si le Wi-Fi est en place (tâche 21) :
   `python3 tools/hotte_udp.py session hotte-sonde.local "injection regle tol_us 30" "injection monte 1" --duree 5`.
   Attendu : deux `reponse` `interdite` (USB seulement).
4. **Les deux câbles USB débranchés, démonter l'étage d'injection** : Q2, le
   4,7k, le 10k et les 470 Ω retirés, ou au moins le collecteur de Q2 dessoudé
   de la LIGNE. `injection monte 0` ne suffit pas : le boîtier ne retourne sur
   la hotte que sans étage d'injection (WIRING.md §6 : étape 7 seulement).
5. Contrôle hors tension, au multimètre, calibre le plus élevé : `TP_Dp` vers
   la broche 7 des barrettes (GPIO7 de la sonde ; sur la plaque d'essai, la
   broche GPIO7), dans les deux sens : **plus de 100 kΩ**. Sinon, l'étage
   n'est pas démonté : on finit de le retirer, puis on refait la mesure.
6. Noter les résultats au §7 (critère 5), démontage compris.

Si une collision n'est pas vue (résultat `ok` au §9.3), ou si l'émission ne
s'arrête pas (palier bas de 2 500 µs capturé) : on le note au §7 avec les durées
relues, et la limite part dans l'avenant de l'étape 6 (spec §8.4 : la collision
n'est alors constatée qu'après coup, par relecture).
