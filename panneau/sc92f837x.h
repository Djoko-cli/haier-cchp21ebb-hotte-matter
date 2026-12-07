/* ===========================================================================
 *  SC92F837X (SC92F8371 du panneau, SOP-16) : en-tete SFR minimal, pour SDCC.
 *
 *  Tire de la fiche SinOne SC92F8372/8371/8370, V0.5 (copie locale hors git,
 *  .superpowers/fiches/). Seuls les registres du programme temoin, chacun
 *  avec sa page. Coeur 1T 8051 (fiche, p. 1).
 * =========================================================================== */
#ifndef SC92F837X_H
#define SC92F837X_H

/* Port P0 (table des SFR, p. 17 ; detail, p. 46) */
__sfr __at(0x80) P0;     /* donnees de P0 : P0.0 a P0.5 */
__sbit __at(0x80) P0_0;  /* P0.0 : broche 16 du SOP-16 */
__sfr __at(0x9A) P0CON;  /* P0Cn = 1 : sortie push-pull forte ; 0 : entree haute impedance (defaut) */
__sfr __at(0x9B) P0PH;   /* P0Hn = 1 : tirage haut, en entree seulement */

/* Minuteur 0 (table des SFR, p. 17 ; TMCON, p. 33) */
__sfr __at(0x88) TCON;   /* TF1 TR1 TF0 TR0 - - IE0 - */
__sbit __at(0x8C) TR0;   /* TCON.4 : marche du minuteur 0 */
__sbit __at(0x8D) TF0;   /* TCON.5 : debordement du minuteur 0 */
__sfr __at(0x89) TMOD;   /* T0 : C/T0 (bit 2), M10 M00 (bits 1-0) ; 01 = 16 bits */
__sfr __at(0x8A) TL0;
__sfr __at(0x8C) TH0;
__sfr __at(0x8E) TMCON;  /* T0FD (bit 0) : 0 = fSYS/12 (defaut), 1 = fSYS */

/* Chien de garde (table des SFR, p. 17 ; detail, p. 20) */
__sfr __at(0xCF) WDTCON; /* CLRWDT (bit 4, ecrire 1 pour l'effacer) ; WDTCKS[2:0] : debordement */
#define WDTCON_CLRWDT 0x10

#endif
