PlaceAbilityDescription:
; Place the description of ability a at hl, for the stats screen (PrintAbility).
; The descriptions have their own section to leave room for the battle
; abilities.
	push hl
	ld l, a
	ld h, 0
	add hl, hl
	ld de, AbilityDescriptions
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	pop hl
	jmp PlaceString

INCLUDE "data/abilities/descriptions.asm"
