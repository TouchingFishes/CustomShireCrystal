BattleCommand_CheckFutureSight:
	ld hl, wPlayerFutureSightCount
	ld de, wPlayerFutureSightDamage
	ldh a, [hBattleTurn]
	and a
	jr z, .ok
	ld hl, wEnemyFutureSightCount
	ld de, wEnemyFutureSightDamage
.ok

	ld a, [hl]
	and a
	ret z
	dec a
	ret nz

	ld [hl], 0
	ld a, [de]
	inc de
	ld [wCurDamage], a
	ld a, [de]
	ld [wCurDamage + 1], a
	ld b, futuresight_command
	jmp SkipToBattleCommand

BattleCommand_FutureSight:
	call CheckUserIsCharging
	jr nz, .AlreadyChargingFutureSight
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld b, a
	ld a, BATTLE_VARS_LAST_COUNTER_MOVE
	call GetBattleVarAddr
	ld [hl], b
	ld a, BATTLE_VARS_LAST_MOVE
	call GetBattleVarAddr
	ld [hl], b
.AlreadyChargingFutureSight:
	ld hl, wPlayerFutureSightCount
	ldh a, [hBattleTurn]
	and a
	jr z, .GotFutureSightCount
	ld hl, wEnemyFutureSightCount
.GotFutureSightCount:
	ld a, [hl]
	and a
	jr nz, .failed
	ld [hl], 4
	; Doom Desire uses this effect too, with its own messages
	ld hl, wPlayerDoomDesire
	call GetUserPairAddr
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	ld bc, DOOM_DESIRE
	call CompareMove
	ld a, 1
	jr z, .got_move
	dec a
.got_move
	ld [hl], a
	call BattleCommand_LowerSub
	ld hl, wPlayerDoomDesire
	call GetUserPairAddr
	ld a, [hl]
	and a
	ld hl, ForesawAttackText
	jr z, .got_text
	ld hl, ChoseDoomDesireText
.got_text
	call DelayedMoveText
	call BattleCommand_RaiseSub
	ld de, wPlayerFutureSightDamage
	ldh a, [hBattleTurn]
	and a
	jr z, .StoreDamage
	ld de, wEnemyFutureSightDamage
.StoreDamage:
	ld hl, wCurDamage
	ld a, [hl]
	ld [de], a
	xor a
	ld [hli], a
	inc de
	ld a, [hl]
	ld [de], a
	ld [hl], 0
	jmp EndMoveEffect

.failed
	call ResetDamage
	call BattleEffect_ButItFailed
	jmp EndMoveEffect
