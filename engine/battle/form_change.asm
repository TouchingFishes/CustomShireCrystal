; Form-change abilities (Disguise and Zen Mode in
; engine/abilities/battle_abilities.asm) turn a battler into another species
; until it leaves the field. The battle species (wBattleMonSpecies,
; wEnemyMonSpecies) is the current form: it gives the sprite, the types and the
; stats. The party species (wTempBattleMonSpecies, wTempEnemyMonSpecies) never
; changes, so catching the mon, the Pokédex and the HUD keep using it.

ChangeUserForm::
; The user becomes species a (see SetUserFormSpecies) and is redrawn in its new
; form. The caller recalculates the battle stats.
	call SetUserFormSpecies
	; with a substitute up, the new form shows when the substitute breaks
	ld a, BATTLE_VARS_SUBSTATUS4
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, .palettes
	; a mon hidden by Fly or Dig stays hidden: this only loads the new pic
	xcall BattleCommand_LowerSubNoAnim
.palettes
	xcall FinishBattleAnim
	ret

SetUserFormSpecies::
; The user becomes species a. Its types, and its stats before stat changes
; (wPlayerStats or wEnemyStats), become those of species a at its level with
; its own IVs and EVs. HP and max HP stay. Keeps wCurSpecies, wCurPartyLevel
; and the base data.
	ld c, a
	ld a, [wCurSpecies]
	push af
	ld a, [wCurPartyLevel]
	push af
	ldh a, [hBattleTurn]
	and a
	ld a, c
	jr nz, .enemy
	ld [wBattleMonSpecies], a
	ld a, [wBattleMonLevel]
	ld hl, wBattleMonType1
	jr .got_battler

.enemy
	ld [wEnemyMonSpecies], a
	ld a, [wEnemyMonLevel]
	ld hl, wEnemyMonType1
.got_battler
	ld [wCurPartyLevel], a
	ld a, c
	ld [wCurSpecies], a
	call GetBaseData ; preserves hl
	ld a, [wBaseType1]
	ld [hli], a
	ld a, [wBaseType2]
	ld [hl], a
	; the stats go on the stack: a move script may be running, and it is
	; stored in wBattleScriptBuffer
	add sp, -NUM_STATS * 2
	ld hl, sp + 0
	ld d, h
	ld e, l
	call .GetEVs
	predef CalcMonStats
	ld de, wPlayerStats
	ldh a, [hBattleTurn]
	and a
	jr z, .got_stats
	ld de, wEnemyStats
.got_stats
	ld hl, sp + 2 ; skip max HP
	ld bc, NUM_BATTLE_STATS * 2
	rst CopyBytes
	add sp, NUM_STATS * 2
	pop af
	ld [wCurPartyLevel], a
	pop af
	ld [wCurSpecies], a
	and a
	ret z
	jmp GetBaseData

.GetEVs:
; hl = the user's EVs - 1 (its IVs follow them), b = whether to use the EVs.
; Like switching in: only the player's mons and link or Battle Tower foes have
; EVs.
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy_evs
	ld a, [wCurBattleMon]
	ld hl, wPartyMon1EVs - 1
	jr .party_evs

.enemy_evs
	ld a, [wLinkMode]
	and a
	jr nz, .ot_party_evs
	ld a, [wInBattleTowerBattle]
	bit IN_BATTLE_TOWER_BATTLE_F, a
	jr nz, .ot_party_evs
	ld hl, wEnemyMonIVs - (MON_IVS - MON_EVS + 1)
	ld b, FALSE
	ret

.ot_party_evs
	ld a, [wCurOTMon]
	ld hl, wOTPartyMon1EVs - 1
.party_evs
	call GetPartyLocation
	ld b, TRUE
	ret

BattleMonEntersInForm::
; A mon whose disguise was busted comes back busted (end of InitBattleMon).
	ld a, [wCurBattleMon]
	ld hl, wPlayerDisguiseBusted
	call .CheckPartySlotBit
	ret z
	xor a ; player
	jr BattlerEntersBusted

.CheckPartySlotBit:
; nz if [hl] has the bit of party slot a
	ld c, a
	ld a, [hl]
	inc c
.loop
	rrca
	dec c
	jr nz, .loop
	sbc a
	ret

EnemyMonEntersInForm::
; A foe whose disguise was busted comes back busted (after LoadEnemyMon in
; LoadEnemyMonToSwitchTo).
	ld a, [wCurOTMon]
	ld hl, wEnemyDisguiseBusted
	call BattleMonEntersInForm.CheckPartySlotBit
	ret z
	ld a, 1 ; enemy
	; fallthrough

BattlerEntersBusted:
; a = the battler's hBattleTurn
	ldh [hBattleTurn], a
	ld hl, DISGUISE_BUSTED_SPECIES
	call GetPokemonIDFromIndex
	call SetUserFormSpecies
	ld hl, wPlayerStats
	ld de, wBattleMonAttack
	ldh a, [hBattleTurn]
	and a
	jr z, .got_stats
	ld hl, wEnemyStats
	ld de, wEnemyMonAttack
.got_stats
	ld bc, NUM_BATTLE_STATS * 2
	rst CopyBytes
	; paralysis and burn lower the new stats again
	ldh a, [hBattleTurn]
	xor 1 ; ApplyStatusEffectOnStats takes the opponent's turn
	xcall ApplyStatusEffectOnStats
	ret

ReapplyPlayerFormStats::
; After the battle mon levels up, give it the stats of its form at its new
; level (the caller recalculates the battle stats). Not for a transformed mon.
	ld a, [wTempBattleMonSpecies]
	ld c, a
	ld a, [wBattleMonSpecies]
	cp c
	ret z
	ld c, a
	ldh a, [hBattleTurn]
	push af
	xor a
	ldh [hBattleTurn], a
	ld a, c
	call SetUserFormSpecies
	pop af
	ldh [hBattleTurn], a
	ret

GetBattleMonPaletteSpecies::
; a = the species whose colors the player's battle mon shows (0 for the player's
; trainer sprite): its form, unless it is transformed. Preserves bc.
	ld a, [wPlayerSubStatus5]
	ld hl, wTempBattleMonSpecies
	ld de, wBattleMonSpecies
	jr GetBattlerPaletteSpecies

GetEnemyMonPaletteSpecies::
; a = the species whose colors the enemy mon shows (0 for the trainer's sprite):
; its form, unless it is transformed. Preserves bc.
	ld a, [wEnemySubStatus5]
	ld hl, wTempEnemyMonSpecies
	ld de, wEnemyMonSpecies
	; fallthrough

GetBattlerPaletteSpecies:
; a = SUBSTATUS5, hl = the party species, de = the battle species
	bit SUBSTATUS_TRANSFORMED, a
	ld a, [hl]
	ret nz
	and a
	ret z
	ld a, [de]
	ret
