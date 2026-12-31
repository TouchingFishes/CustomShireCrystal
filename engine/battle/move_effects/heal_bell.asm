BattleCommand_HealBell:
; pokefirered's Cmd_healpartystatus: Heal Bell doesn't cure mons whose ability
; is Soundproof, but Aromatherapy cures everyone.
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	ld bc, HEAL_BELL
	call CompareMove
	ld e, FALSE ; Aromatherapy
	jr nz, .got_move
	inc e ; Heal Bell
.got_move
	ld a, e
	and a
	jr z, .cure_user
	ld a, BATTLE_VARS_ABILITY
	call GetBattleVar
	cp SOUNDPROOF
	jr z, .party
.cure_user
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	res SUBSTATUS_NIGHTMARE, [hl]
	ld a, BATTLE_VARS_SUBSTATUS5
	call GetBattleVarAddr
	res SUBSTATUS_TOXIC, [hl]
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld [hl], 0

.party
	ld hl, wPartyMon1
	ld a, [wPartyCount]
	ld d, a
	ld a, [wCurBattleMon]
	ld b, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_party
	; a wild mon has no party
	ld a, [wBattleMode]
	dec a
	jr z, .done
	ld hl, wOTPartyMon1
	ld a, [wOTPartyCount]
	ld d, a
	ld a, [wCurOTMon]
	ld b, a
.got_party
	ld c, 0
.loop
	ld a, c
	cp d
	jr z, .done
	push hl
	push de
	push bc
	call .CurePartyMon
	pop bc
	pop de
	pop hl
	push bc
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	pop bc
	inc c
	jr .loop

.done
	ld hl, BellChimedText
	ld a, e
	and a
	jr nz, .got_text
	ld hl, SoothingAromaText
.got_text
	push de
	call AnimateCurrentMoveText
	pop de
	ld a, e
	and a
	jr z, .recalc_stats
	farcall HealBellSoundproofText
.recalc_stats
	ldh a, [hBattleTurn]
	and a
	jmp z, CalcPlayerStats
	jmp CalcEnemyStats

.CurePartyMon:
; hl = the party mon in slot c, b = the slot of the mon on the field,
; e = TRUE for Heal Bell
	ld a, e
	and a
	jr z, .cure
	ld a, c
	cp b
	jr nz, .party_ability
	; the mon on the field may have traced or swapped its ability
	ld a, BATTLE_VARS_ABILITY
	call GetBattleVar
	jr .got_ability

.party_ability
	push hl
	ld c, [hl] ; MON_SPECIES
	ld de, MON_PERSONALITY
	add hl, de
	call GetAbility
	pop hl
.got_ability
	cp SOUNDPROOF
	ret z
.cure
	ld de, MON_STATUS
	add hl, de
	ld [hl], 0
	ret
