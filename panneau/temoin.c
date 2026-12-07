/* ===========================================================================
 *  Temoin de la chaine SDCC -> SOC PRO51 -> SC-Link (phase 7a, tache 5 ;
 *  essai 4) : une LED sur P0.0 (broche 16) bascule toutes les 500 ms, 1 Hz.
 *
 *  Horloge systeme 12 MHz (option ecrite au flashage, tache 6). Attente
 *  mesuree par le minuteur 0, pas par une boucle (sa duree dependrait du code
 *  produit) : fSYS/12 = 1 MHz (TMCON.T0FD = 0), mode 16 bits, recharge
 *  65 536 - 50 000, un debordement toutes les 50 ms, dix par demi-periode.
 *  Le chien de garde est efface a chaque debordement (sans effet s'il est
 *  coupe dans les options).
 * =========================================================================== */
#include "sc92f837x.h"

#define RECHARGE (65536u - 50000u) /* 50 ms a 1 MHz */

static void attendre50ms(void) {
  TR0 = 0;
  TH0 = RECHARGE >> 8;
  TL0 = RECHARGE & 0xFF;
  TF0 = 0;
  TR0 = 1;
  while (!TF0) {
  }
  TR0 = 0;
  WDTCON |= WDTCON_CLRWDT;
}

void main(void) {
  unsigned char i;
  P0_0 = 0;
  P0CON |= 0x01;               /* P0.0 en sortie push-pull */
  TMCON &= (unsigned char)~0x01; /* minuteur 0 a fSYS/12 */
  TMOD = (TMOD & 0xF0) | 0x01; /* minuteur 0 : 16 bits */
  for (;;) {
    for (i = 0; i < 10; i++) attendre50ms();
    P0_0 = !P0_0;
  }
}
