# Programme du panneau (SC92F8371, coeur 1T 8051), compile par SDCC sur le Mac :
#   make -C panneau   ->   panneau/temoin.hex (Intel HEX, pour SOC PRO51)
# Memoire de la puce (fiche, p. 1) : 8 Ko de flash, 384 octets de SRAM
# (256 de RAM interne, 128 de RAM externe).
# Verifie le 07/12/2026 avec SDCC 4.6.0 (Homebrew) : 226 octets de code sur
# 8 192 (temoin.mem).
SDCC ?= sdcc
PACKIHX ?= packihx
CFLAGS = -mmcs51 --model-small --std-c11 --code-size 8192 --iram-size 256 --xram-size 128

all: temoin.hex

temoin.hex: temoin.ihx
	$(PACKIHX) temoin.ihx > temoin.hex

temoin.ihx: temoin.c sc92f837x.h
	$(SDCC) $(CFLAGS) -o temoin.ihx temoin.c

.PHONY: all
