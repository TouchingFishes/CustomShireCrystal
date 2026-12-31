; Evolutions and attacks are grouped together since they're both checked at level-up.

SECTION "Evolutions and Attacks Pointers", ROMX

; Evos+attacks data structure (see the evolve macro in macros/evolve.asm):
; - Evolution methods:
;    * evolve EVOLVE_LEVEL, level, species
;    * evolve EVOLVE_ITEM, used item, species
;    * evolve EVOLVE_TRADE, held item (or -1 for none), species
;    * evolve EVOLVE_HAPPINESS, species
;    * evolve EVOLVE_HAPPINESS_TIME, TR_* constant (MORNDAY, EVENITE), species
;    * evolve EVOLVE_STAT, ATK_*_DEF constant (LT, GT, EQ), level, species
;    * evolve EVOLVE_PV, level, species 1, species 2
; - db 0 ; no more evolutions
; - Learnset (in increasing level order):
;    * dbw level, move
; - db 0 ; no more level-up moves

EvosAttacksPointers::
	indirect_table 2, 1
	indirect_entries JOHTO_POKEMON - 1, EvosAttacksPointers1
	indirect_entries HOENN_POKEMON - 1, EvosAttacksPointers2
	indirect_entries NUM_POKEMON, EvosAttacksPointers3
	indirect_table_end

INCLUDE "data/pokemon/evos_attacks_kanto.asm"
INCLUDE "data/pokemon/evos_attacks_johto.asm"
INCLUDE "data/pokemon/evos_attacks_hoenn.asm"
