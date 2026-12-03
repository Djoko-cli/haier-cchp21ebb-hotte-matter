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
jupe = 1.6;             // epaisseur de la jupe (4 lignes de 0,4 ; elle plie au clip)
toit = 1.2;
h_int = h_xh + 0.4;     // dessous de la carte -> dessous du toit
jupe_bas = -vide - fond; // la jupe descend jusqu'au bas du bac (affleurante)
fil_h = h_int - e;      // encoche des fils jusqu'au toit : cote gauche ouvert (03/12 : 4 mm
                        // pincaient les 7 fils croises, le couvercle ne descendait pas)
fil_y = [-jeu, H + jeu]; // encoche des fils, cote gauche, sur toute la largeur interieure
// Poteaux sous le toit (03/12 : la carte basculait sur son rebord) : ils appuient sur le dessus
// de la carte, couvercle ferme, a des endroits libres (pastilles inutilisees, marge du bord haut).
poteau_d = 2.4;
// Jamais sur une pastille de pont (rangees 18, 16, 14, 12 : l'etain peut remonter cote composants) :
// deux dans la marge du bord haut, deux sur la rangee 13 (libre), loin de XH3 et de la fenetre de J1.
// 03/12 : etain remonte cote composants en F18, F16, F12, G12, G13 ; le poteau de H13 est
// decale vers le bord (x = 25,0) pour garder plus de 1 mm de G13.
poteaux = [[16.0, H - 1.8], [X(7) + 0.4, H - 1.8], [X(4), Y(13)], [25.0, Y(13)]];

// --- clips (milieu des deux grands cotes, en y = 0 et y = H) ---
// 03/12 : premier essai mal imprime (bosse et trou de 0,5 a 0,8 mm, bande de 0,85 mm sous le
// trou). Refait sans trou : un bourrelet sur le bac, une levre en bas de la languette du
// couvercle, tous deux en triangle a 45 degres (imprimables sans support, 6 couches de 0,2).
clip_l = 8.0;           // largeur de la languette
fente = 1.0;            // fentes de part et d'autre (2,5 largeurs de buse)
fente_h = 4.5;          // hauteur des fentes depuis le bas de la jupe
saillie = 0.45;         // saillie du bourrelet et de la levre (flexion a l'emboitement : 0,6 mm)
prof_h = 1.2;           // hauteur du triangle (bourrelet et levre)
levre_z0 = jupe_bas;    // levre : du bas de la jupe ...
bourrelet_z0 = jupe_bas + prof_h;   // ... le bourrelet juste au-dessus : la levre passe dessous

xi0 = -jeu; xi1 = L + jeu; yi0 = -jeu; yi1 = H + jeu;           // interieur du bac
xo0 = xi0 - paroi; xo1 = xi1 + paroi; yo0 = yi0 - paroi; yo1 = yi1 + paroi;   // exterieur du bac
cx0 = xo0 - jeu_c - jupe; cx1 = xo1 + jeu_c + jupe; cy0 = yo0 - jeu_c - jupe; cy1 = yo1 + jeu_c + jupe;

module boite(a, b) { translate(a) cube([b[0] - a[0], b[1] - a[1], b[2] - a[2]]); }

// Triangle a 45 degres, de x0 a x1, pose sur la face y = y0, saillant dans le sens dir (+1 ou -1),
// de z0 a z0 + prof_h (pointe au milieu).
module prisme(x0, x1, y0, dir, z0)
  multmatrix([[0, 0, 1, x0], [1, 0, 0, y0], [0, 1, 0, z0]])
    linear_extrude(x1 - x0)
      polygon([[0, 0], [dir * saillie, prof_h / 2], [0, prof_h]]);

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
  for (s = [0, 1])                                                     // bourrelets des clips
    prisme(L / 2 - clip_l / 2 + 0.5, L / 2 + clip_l / 2 - 0.5, s == 0 ? yo0 : yo1, s == 0 ? -1 : 1,
           bourrelet_z0);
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
    }
  }
  for (s = [0, 1])                                                     // levres des languettes
    prisme(L / 2 - clip_l / 2, L / 2 + clip_l / 2, s == 0 ? yo0 - jeu_c : yo1 + jeu_c,
           s == 0 ? 1 : -1, levre_z0);
  for (pt = poteaux)                                                   // poteaux : tiennent la carte a plat
    translate([pt[0], pt[1], e]) cylinder(d = poteau_d, h = h_int - e + 0.01);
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
