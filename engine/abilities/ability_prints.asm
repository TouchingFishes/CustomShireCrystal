; Gets our ability for the stats screen
CalcAbility_StatsScreen:
	; Preserve HL and BC
	push hl
	push bc

	; Target the shown mon (party, box or link partner's).
	ld a, [wTempMonSpecies]
	ld c, a
	ld hl, wTempMonPersonality
	call GetAbility
	pop bc
	pop hl
	ret

; Prints the ability for our stats screen
; Blended mix of code from Delta, MAE, and PC
PrintAbility:
	ld de, .AbilityString1
	hlcoord 0, 8
	rst PlaceString
	call CalcAbility_StatsScreen
	ld hl, AbilityNames
	call GetNthString
	ld d, h
	ld e, l
	hlcoord 4, 9
	rst PlaceString
	call CalcAbility_StatsScreen
	hlcoord 0, 10
	xcall PlaceAbilityDescription
	ret

.AbilityString1:
	db "Ability:@"

CopyAbilityName:
; Copy the name of ability b to de (at most ABILITY_NAME_LENGTH bytes), for
; the ability banner. It lives here, in the bank of AbilityNames.
	ld a, b
	ld hl, AbilityNames
	call GetNthString
	ld c, ABILITY_NAME_LENGTH - 1
.loop
	ld a, [hli]
	cp '@'
	jr z, .done
	ld [de], a
	inc de
	dec c
	jr nz, .loop
.done
	ld a, '@'
	ld [de], a
	ret

INCLUDE "data/abilities/names.asm"
