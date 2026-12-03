// Coque de l'adaptateur (projet hotte Haier) : bac a rebord + couvercle clipse, en PETG.
// Conception : choix B du 03/12/2026 (FABRICATION.md 8.5), sur le modele du plateau du boitier.
//
// Reperes : la carte vue cote composants, coin A18 en haut a gauche. Origine au coin bas-gauche
// du dessous de la carte ; x vers la droite (lettres A -> H), y vers le haut (rangee 12 -> 18),
// z vers le haut (z = 0 : dessous de la carte, Kapton compris).
//
// Exports (sortie dans cao/sortie/, ignore par git) :
//   openscad -D 'piece="essai"'     -o cao/sortie/coque-essai.stl     cao/coque-adaptateur.scad
//   openscad -D 'piece="bac"'       -o cao/sortie/coque-bac.stl       cao/coque-adaptateur.scad
//   openscad -D 'piece="couvercle"' -o cao/sortie/coque-couvercle.stl cao/coque-adaptateur.scad

piece = "ensemble";     // "essai", "bac", "couvercle" ou "ensemble" (vue de controle)
$fn = 32;

// --- carte (mesuree le 03/12 au pied a coulisse) ---
L = 26.6;               // longueur, bord gauche (pastilles longues) -> bord coupe (colonne I)
H = 22.0;               // largeur, bord haut (rangee 18) -> bord coupe (rangee 11)
e = 1.7;                // epaisseur, Kapton compris (supposee : 1,6 + Kapton)
h_xh = 10.0;            // dessous de la carte -> sommet de XH3 (mesure)
h_cav = 12.4;           // dessous de la carte -> sommet du cavalier de J1 (mesure)
relief = 1.5;           // saillie des soudures sous la carte, Kapton compris (supposee)

// --- positions, depuis le bord gauche (x) et le bord haut (v), grille 2,54 mm (calculees) ---
// Colonne A a L - 8 x 2,54 du bord gauche (coupe au centre de la colonne I) ; rangee 18 a
// H - 7 x 2,54 du bord haut (coupe au centre de la rangee 11). A verifier avec la plaque d'essai.
pas = 2.54;
xA = L - 8 * pas;       // environ 6,28
v18 = H - 7 * pas;      // environ 4,22
function X(col) = xA + col * pas;           // col : 0 = A ... 7 = H
function Y(rang) = H - (v18 + (18 - rang) * pas);
j1_c = [X(3), (Y(16) + Y(15)) / 2];         // J1 en D16-D15
xh_c = [X(6), Y(16)];                       // XH3 en G17-G16-G15 (centre sur G16)
j1_t = [2.55 + 1.0, 5.14 + 1.0];   // fenetre J1 : cavalier mesure 2,55 x 5,14 (03/12), 0,5 mm de jeu par cote
xh_t = [8.5 - 2.15 + 1.0, 11.5 - 1.5 + 1.0];  // XH3 : corps 6,35 x 10,0 deduit de l'essai du 03/12, 0,5 mm de jeu par cote

// --- bac ---
jeu = 0.4;              // jeu entre la carte et la paroi (valeur du plateau)
paroi = 1.6;
fond = 1.2;
vide = relief + 0.5;    // hauteur libre sous la carte
rebord = 1.0;           // largeur du rebord qui porte la carte
bac_haut = e + 1.0;     // la paroi depasse le dessus de la carte de 1 mm
fil_bas = e;            // paroi gauche arretee au ras du dessus de la carte (sortie des 7 fils)

// --- couvercle ---
jeu_c = 0.3;            // jeu entre la jupe du couvercle et l'exterieur du bac
jupe = 1.2;             // epaisseur de la jupe (elle plie au clip)
toit = 1.2;
h_int = h_xh + 0.4;     // dessous de la carte -> dessous du toit
jupe_bas = -1.0;        // la jupe descend jusqu'a z = -1 (recouvre la paroi du bac)
fil_h = 4.0;            // hauteur de l'encoche des fils au-dessus de la carte
fil_y = [1.0, H - 1.0]; // encoche des fils, cote gauche

// --- clips (milieu des deux grands cotes, en y = 0 et y = H) ---
clip_l = 6.0;           // largeur de la languette
fente = 0.8;
fente_h = 5.0;          // hauteur des fentes depuis le bas de la jupe
bosse = 0.5;            // saillie de la bosse sur le bac
bosse_z = 0.6;          // hauteur du centre de la bosse
bosse_h = 1.2;

xi0 = -jeu; xi1 = L + jeu; yi0 = -jeu; yi1 = H + jeu;           // interieur du bac
xo0 = xi0 - paroi; xo1 = xi1 + paroi; yo0 = yi0 - paroi; yo1 = yi1 + paroi;   // exterieur du bac
cx0 = xo0 - jeu_c - jupe; cx1 = xo1 + jeu_c + jupe; cy0 = yo0 - jeu_c - jupe; cy1 = yo1 + jeu_c + jupe;

module boite(a, b) { translate(a) cube([b[0] - a[0], b[1] - a[1], b[2] - a[2]]); }

module bac() {
  difference() {
    boite([xo0, yo0, -vide - fond], [xo1, yo1, bac_haut]);
    boite([xi0, yi0, -vide], [xi1, yi1, bac_haut + 1]);                 // logement
    boite([xo0 - 1, yi0, fil_bas], [xi0 + 0.01, yi1, bac_haut + 1]);   // paroi gauche basse
  }
  difference() {                                                       // rebord sous la carte
    boite([xi0, yi0, -vide], [xi1, yi1, 0]);
    boite([xi0 + rebord, yi0 + rebord, -vide - 1], [xi1 - rebord, yi1 - rebord, 1]);
  }
  for (s = [0, 1]) {                                                   // bosses des clips
    y = s == 0 ? yo0 - bosse : yo1;
    translate([L / 2 - clip_l / 2 + 0.5, y, bosse_z - bosse_h / 2])
      cube([clip_l - 1, bosse, bosse_h]);
  }
}

module couvercle() {
  difference() {
    boite([cx0, cy0, jupe_bas], [cx1, cy1, h_int + toit]);
    boite([xo0 - jeu_c, yo0 - jeu_c, jupe_bas - 1], [xo1 + jeu_c, yo1 + jeu_c, h_int]);  // dedans
    translate([j1_c[0] - j1_t[0] / 2, j1_c[1] - j1_t[1] / 2, h_int - 1]) cube([j1_t[0], j1_t[1], toit + 2]);
    translate([xh_c[0] - xh_t[0] / 2, xh_c[1] - xh_t[1] / 2, h_int - 1]) cube([xh_t[0], xh_t[1], toit + 2]);
    boite([cx0 - 1, fil_y[0], jupe_bas - 1], [xo0, fil_y[1], e + fil_h]);   // encoche des fils
    for (s = [0, 1]) {
      y0 = s == 0 ? cy0 - 1 : yo1 + jeu_c - 0.01;
      y1 = s == 0 ? yo0 - jeu_c + 0.01 : cy1 + 1;
      for (dx = [-clip_l / 2 - fente, clip_l / 2])                       // fentes de la languette
        boite([L / 2 + dx, y0, jupe_bas - 1], [L / 2 + dx + fente, y1, jupe_bas + fente_h]);
      boite([L / 2 - clip_l / 2 + 0.3, y0, bosse_z - bosse_h / 2 - 0.15],    // trou de la bosse
            [L / 2 + clip_l / 2 - 0.3, y1, bosse_z + bosse_h / 2 + 0.15]);
    }
  }
}

module essai() {                                   // plaque fine : contour de la carte et fenetres
  difference() {
    boite([0, 0, 0], [L, H, 1.0]);
    translate([j1_c[0] - j1_t[0] / 2, j1_c[1] - j1_t[1] / 2, -1]) cube([j1_t[0], j1_t[1], 3]);
    translate([xh_c[0] - xh_t[0] / 2, xh_c[1] - xh_t[1] / 2, -1]) cube([xh_t[0], xh_t[1], 3]);
    translate([0, H, 0.5]) rotate([0, 0, 45]) cube([3, 3, 3], center = true);  // coin A18 marque
  }
}

if (piece == "essai") essai();
else if (piece == "bac") bac();
else if (piece == "couvercle") translate([0, 0, h_int + toit]) rotate([180, 0, 0]) translate([0, -H, 0]) couvercle();
else { bac(); color("green", 0.5) cube([L, H, e]); color("gray", 0.4) translate([0, 0, 6]) couvercle(); }
