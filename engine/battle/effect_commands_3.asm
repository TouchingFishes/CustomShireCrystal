; Battle commands for Gen 3 move effects (logic from pokefirered's battle scripts).
; This section shares its bank with "Abilities" (see layout.link), so it calls the
; ability helpers directly. Its messages live in data/text/gen3_move_text.asm and
; are printed with StdAbilityTextbox.

BattleCommand_CertainFlinch:
; Fake Out: the target always flinches, unless Inner Focus says otherwise
; (pokefirered's MOVE_EFFECT_FLINCH | MOVE_EFFECT_CERTAIN)
	ld a, [wAttackMissed]
	and a
	ret nz
	call CheckOpponentFainted
	ret z
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	ret nz
	call CheckCertainFlinchAbility
	ret c
	ld a, BATTLE_VARS_SUBSTATUS3_OPP
	call GetBattleVarAddr
	set SUBSTATUS_FLINCHED, [hl]
	farjp EndRechargeOpp

BattleCommand_WillOWisp:
; pokefirered's BattleScript_EffectWillOWisp
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, .failed
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	bit BRN, a
	jr nz, .already_burned
	ld c, FIRE
	call CheckOpponentType
	jr z, .doesnt_affect
	ld b, 1 << BRN
	call CheckStatusMoveAbility ; Water Veil
	ret c
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and a
	jr nz, .failed
	ld a, [wAttackMissed]
	and a
	jr nz, .missed
	farcall GetOpponentItem
	ld a, b
	cp HELD_PREVENT_BURN
	jr z, .protected_by_item
	farcall AnimateCurrentMove
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVarAddr
	set BRN, [hl]
	call UpdateOpponentInParty
	farcall ApplyBrnEffectOnAttack
	call RefreshBattleHuds
	ld hl, WasBurnedText
	call StdBattleTextbox
	call SynchronizeAbility
	farjp UseHeldStatusHealingItem

.already_burned
	farcall AnimateFailedMove
	ld hl, Gen3Text_AlreadyHasBurn
	jmp StdAbilityTextbox

.doesnt_affect
	ld hl, DoesntAffectText
	farjp AnimateFailedMoveText

.protected_by_item
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, ProtectedByText
	farjp AnimateFailedMoveText

.missed
	farjp BattleEffect_DidntAffectProtect

.failed
	farjp BattleEffect_ButItFailed

; Moves that change two stats (pokefirered's BattleScript_EffectBulkUp, etc.)

BattleCommand_BulkUp:
	lb bc, ATTACK, DEFENSE
	jr RaiseTwoUserStats

BattleCommand_CalmMind:
	lb bc, SP_ATTACK, SP_DEFENSE
	jr RaiseTwoUserStats

BattleCommand_DragonDance:
	lb bc, ATTACK, SPEED
	jr RaiseTwoUserStats

BattleCommand_CosmicPower:
	lb bc, DEFENSE, SP_DEFENSE
	; fallthrough

RaiseTwoUserStats:
; Raise the user's stats b and c by one stage each. Fails only if neither can go up.
	push bc
	ld a, b
	call GetUserStatLevel
	cp MAX_STAT_LEVEL
	jr c, .can_raise
	ld a, c
	call GetUserStatLevel
	cp MAX_STAT_LEVEL
	jr c, .can_raise
	pop bc
	farjp BattleEffect_ButItFailed

.can_raise
	farcall BattleCommand_StatUpAnim
	pop bc
	push bc
	call RaiseUserStatWithMessage
	pop bc
	ld b, c
	; fallthrough

RaiseUserStatWithMessage:
; b = the stat; prints whether it rose
	xor a
	ld [wAttackMissed], a
	ld [wFailedMessage], a
	ld [wEffectFailed], a
	farcall BattleCommand_StatUp
	farcall BattleCommand_StatUpMessage
	farjp BattleCommand_StatUpFailText

GetUserStatLevel:
; a = the user's level of stat a (ATTACK, ..., EVASION)
	push hl
	push bc
	ld hl, wPlayerStatLevels
	ld c, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_levels
	ld hl, wEnemyStatLevels
.got_levels
	ld b, 0
	add hl, bc
	ld a, [hl]
	pop bc
	pop hl
	ret

BattleCommand_Tickle:
; Lowers the target's Attack and Defense by one stage each
; (pokefirered's BattleScript_EffectTickle)
	ld a, [wAttackMissed]
	and a
	jr z, .hit
	; StatDown says why it failed
	farcall BattleCommand_AttackDown
	farcall BattleCommand_StatDownMessage
	farjp BattleCommand_StatDownFailText

.hit
	call SwitchTurn
	ld a, ATTACK
	call GetUserStatLevel
	ld b, a
	ld a, DEFENSE
	call GetUserStatLevel
	ld c, a
	call SwitchTurn
	ld a, b
	dec a
	jr nz, .can_lower
	ld a, c
	dec a
	jr nz, .can_lower
	farcall AnimateFailedMove
	ld hl, Gen3Text_StatsWontGoLower
	jmp StdAbilityTextbox

.can_lower
	farcall BattleCommand_StatDownAnim
	farcall BattleCommand_AttackDown
	call TargetStatDownText
	; Hyper Cutter only protects Attack
	call TargetStatDropsBlocked
	ret nz
	xor a
	ld [wAttackMissed], a
	ld [wFailedMessage], a
	farcall BattleCommand_DefenseDown
	; fallthrough

TargetStatDownText:
; StatDownMessage and StatDownFailText, except that pokefirered's moves that
; lower two stats don't say when one of them won't go lower
	farcall BattleCommand_StatDownMessage
	ld a, [wFailedMessage]
	cp 3
	ret z
	farjp BattleCommand_StatDownFailText

TargetStatDropsBlocked:
; nz if the target's first stat drop failed for a reason that protects all its
; stats: Mist, a substitute, Clear Body or White Smoke. That was said once
; already (pokefirered's statLowered flag), so the second drop is skipped.
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	and 1 << SUBSTATUS_MIST | 1 << SUBSTATUS_SUBSTITUTE
	ret nz
	call GetOpponentAbility
	cp CLEAR_BODY
	jr z, .blocked
	cp WHITE_SMOKE
	jr z, .blocked
	xor a
	ret

.blocked
	or 1
	ret

; Moves that lower the user's own stats after hitting (pokefirered's
; MOVE_EFFECT_ATK_DEF_DOWN and MOVE_EFFECT_SP_ATK_TWO_DOWN with MOVE_EFFECT_AFFECTS_USER).
; These still happen if the target faints, and Clear Body doesn't stop them.

BattleCommand_Superpower:
	ld a, [wAttackMissed]
	and a
	ret nz
	ld b, ATTACK
	call LowerUserStat
	ld b, DEFENSE
	jr LowerUserStat

BattleCommand_Overheat:
	ld a, [wAttackMissed]
	and a
	ret nz
	ld b, $10 | SP_ATTACK
	jr LowerUserStat

BattleCommand_HammerArm:
	ld a, [wAttackMissed]
	and a
	ret nz
	ld b, SPEED
	; fallthrough

LowerUserStat:
; Lower the user's stat b by one stage (two with $10 set) and say so
	ld a, b
	and $f
	ld c, a
	push bc
	ld hl, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_levels
	ld hl, wEnemyStatLevels
.got_levels
	ld b, 0
	add hl, bc
	pop bc
	ld a, [hl]
	dec a
	jr z, .cant_lower
	bit 4, b
	jr z, .got_level
	dec a
	jr nz, .got_level
	inc a ; the lowest level is 1
.got_level
	ld [hl], a
	push bc
	call RecalcUserStats
	pop bc
	call BufferStatName
	ld hl, Gen3Text_UserStatFell
	bit 4, b
	jr z, .print
	ld hl, Gen3Text_UserStatSharplyFell
.print
	jmp StdAbilityTextbox

.cant_lower
	call BufferStatName
	ld hl, Gen3Text_UserStatWontGoLower
	jmp StdAbilityTextbox

BufferStatName:
; Copy the name of stat c (ATTACK, ..., EVASION) to wStringBuffer2.
	push bc
	ld b, c
	inc b
	farcall GetStatName
	pop bc
	ret

; Power and damage modifiers. Commands before damagestats change the move's
; power or type in its move struct (reloaded for every move), so the damage
; abilities still apply. Commands after damagevariation double the damage
; (pokefirered's sDMG_MULTIPLIER).

BattleCommand_Facade:
; pokefirered's BattleScript_EffectFacade: double damage while poisoned, burned
; or paralyzed (the burn still halves Attack)
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and 1 << PSN | 1 << BRN | 1 << PAR
	ret z
	jr Gen3DoubleDamage

BattleCommand_SmellingSalt:
; pokefirered's BattleScript_EffectSmellingsalt: double damage to a paralyzed target
	call SmellingSaltTargetParalyzed
	ret z
	jr Gen3DoubleDamage

BattleCommand_Revenge:
; pokefirered's Cmd_doubledamagedealtifdamaged (Revenge, Avalanche)
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	bit TURNSTATUS_DAMAGED, [hl]
	ret z
	jr Gen3DoubleDamage

BattleCommand_Hex:
; Hex does double damage to a target with a status problem
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and a
	ret z
	jr Gen3DoubleDamage

BattleCommand_DoubleUnderwaterDamage:
; pokefirered's BattleScript_EffectHit and BattleScript_EffectTrap: Surf and
; Whirlpool (only their own scripts run this) do double damage to a target that
; is underwater (Dive)
	ld a, BATTLE_VARS_SUBSTATUS2_OPP
	call GetBattleVar
	bit SUBSTATUS_UNDERWATER, a
	ret z
	; fallthrough

Gen3DoubleDamage:
	ld hl, wCurDamage + 1
	sla [hl]
	dec hl
	rl [hl]
	ret nc
	ld a, $ff
	ld [hli], a
	ld [hl], a
	ret

SmellingSaltTargetParalyzed:
; nz if the target is paralyzed and not behind a substitute
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	cpl
	and 1 << SUBSTATUS_SUBSTITUTE
	ret z
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and 1 << PAR
	ret

BattleCommand_CureTargetParalysis:
; pokefirered's MOVE_EFFECT_REMOVE_PARALYSIS: Smelling Salt cures the target
	ld a, [wAttackMissed]
	and a
	ret nz
	call CheckOpponentFainted
	ret z
	call SmellingSaltTargetParalyzed
	ret z
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVarAddr
	res PAR, [hl]
	call UpdateOpponentInParty
	call RecalcOpponentStats ; undo the paralysis Speed drop
	call RefreshBattleHuds
	ld hl, Gen3Text_HealedParalysis
	jmp StdAbilityTextbox

BattleCommand_Eruption:
; pokefirered's Cmd_scaledamagebyhealthratio: power = power * HP / max HP, at least 1
	ld hl, wBattleMonHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld hl, wEnemyMonHP
.got_hp
	xor a
	ldh [hMultiplicand + 0], a
	ld a, [hli]
	ldh [hMultiplicand + 1], a
	ld a, [hli]
	ldh [hMultiplicand + 2], a
	ld a, [hli]
	ld d, a
	ld e, [hl] ; de = max HP
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVar
	ldh [hMultiplier], a
	call Multiply
	ldh a, [hProduct + 1]
	ld c, a
	ldh a, [hProduct + 2]
	ld h, a
	ldh a, [hProduct + 3]
	ld l, a
	call DivideCHLByDE
	ld a, b
	and a
	jr nz, SetUserMovePower
	inc a
	; fallthrough

SetUserMovePower:
; Set the power of the user's move to a.
	push af
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	pop af
	ld [hl], a
	ret

DivideCHLByDE:
; b = min(255, c:hl / de). de must not be 0.
	ld b, 0
.loop
	ld a, l
	sub e
	ld l, a
	ld a, h
	sbc d
	ld h, a
	jr nc, .no_borrow
	ld a, c
	and a
	ret z ; c:hl went below 0
	dec c
.no_borrow
	inc b
	jr nz, .loop
	dec b
	ret

BattleCommand_GyroBall:
; Gyro Ball: power = 25 * the target's Speed / the user's Speed + 1, at most 150
	ld hl, wEnemyMonSpeed
	ld de, wBattleMonSpeed
	ldh a, [hBattleTurn]
	and a
	jr z, .got_speeds
	ld hl, wBattleMonSpeed
	ld de, wEnemyMonSpeed
.got_speeds
	ld a, [hli]
	ld l, [hl]
	ld h, a
	ld a, [de]
	inc de
	ld b, a
	ld a, [de]
	ld e, a
	ld d, b ; de = the user's Speed
	or d
	jr nz, .got_user_speed
	inc e ; a Speed of 0 counts as 1
.got_user_speed
	; hl = 25 * the target's Speed
	ld b, h
	ld c, l
	add hl, hl
	add hl, hl
	add hl, hl
	push hl
	add hl, hl
	add hl, bc
	pop bc
	add hl, bc
	ld c, 0
	call DivideCHLByDE
	ld a, b
	cp 150
	jr c, .got_power
	ld a, 149
.got_power
	inc a
	jr SetUserMovePower

BattleCommand_HeavySlam:
; Heavy Slam: power 40, 60, 80, 100 or 120 when the user weighs less than 2,
; at least 2, 3, 4 or 5 times as much as the target
	ld hl, wEnemyMonSpecies
	ld de, wBattleMonSpecies
	ldh a, [hBattleTurn]
	and a
	jr z, .got_species
	ld hl, wBattleMonSpecies
	ld de, wEnemyMonSpecies
.got_species
	push de
	ld a, [hl]
	call GetPokemonIndexFromID
	farcall GetSpeciesWeight
	pop de
	push hl
	ld a, [de]
	call GetPokemonIndexFromID
	farcall GetSpeciesWeight
	ld d, h
	ld e, l ; de = the user's weight
	pop bc ; bc = the target's weight
	ld h, b
	ld l, c
	ld a, 40
.loop
	push af
	add hl, bc
	jr c, .got_power
	ld a, e
	sub l
	ld a, d
	sbc h
	jr c, .got_power
	pop af
	add 20
	cp 120
	jr c, .loop
	jmp SetUserMovePower

.got_power
	pop af
	jmp SetUserMovePower

BattleCommand_WeatherBall:
; pokefirered's Cmd_setweatherballtype: in weather, Weather Ball takes the
; weather's type and its power doubles
	call GetActiveWeather
	and a
	ret z
	cp WEATHER_HAIL + 1
	ret nc
	ld e, a
	ld d, 0
	ld hl, .WeatherTypes - 1
	add hl, de
	ld b, [hl]
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVarAddr
	ld [hl], b
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	sla [hl]
	ret nc
	ld [hl], $ff
	ret

.WeatherTypes:
	db WATER ; WEATHER_RAIN
	db FIRE  ; WEATHER_SUN
	db ROCK  ; WEATHER_SANDSTORM
	db ICE   ; WEATHER_HAIL

; Stockpile, Spit Up and Swallow (pokefirered's Cmd_stockpile,
; Cmd_stockpiletobasedamage and Cmd_stockpiletohpheal)

BattleCommand_Stockpile:
	ld hl, wPlayerStockpileCount
	call GetUserPairAddr
	ld a, [hl]
	cp 3
	jr nc, .cant_stockpile
	inc a
	ld [hl], a
	ld [wStringBuffer2], a
	farcall AnimateCurrentMove
	ld hl, Gen3Text_Stockpiled
	call StdAbilityTextbox
	; Gen 4: Defense and Sp. Def also rise by one stage each
	ld a, DEFENSE
	call GetUserStatLevel
	cp MAX_STAT_LEVEL
	jr c, .stat_up_anim
	ld a, SP_DEFENSE
	call GetUserStatLevel
	cp MAX_STAT_LEVEL
	jr nc, .raise_stats
.stat_up_anim
	farcall BattleCommand_StatUpAnim
.raise_stats
	ld b, DEFENSE
	call .RaiseStat
	ld b, SP_DEFENSE
	; fallthrough

.RaiseStat:
; Raise stat b and remember the stage if it really rose, so that Spit Up and
; Swallow only take back what Stockpile gave (as from Gen 5 on)
	ld a, b
	call GetUserStatLevel
	ld c, a
	push bc
	call RaiseUserStatWithMessage
	pop bc
	ld a, b
	call GetUserStatLevel
	cp c
	ret z
	ld hl, wPlayerStockpileGains
	call GetUserPairAddr
	ld a, b
	cp DEFENSE
	ld a, $01 ; Defense: low nibble
	jr z, .add_gain
	ld a, $10 ; Sp. Def: high nibble
.add_gain
	add [hl]
	ld [hl], a
	ret

.cant_stockpile
	farcall AnimateFailedMove
	ld hl, Gen3Text_CantStockpile
	jmp StdAbilityTextbox

UseUpStockpile:
; hl = the user's stockpile count. It goes back to 0, and after the move
; StockpileWoreOff takes back the stat stages. Preserves af and hl.
	push af
	push hl
	ld [hl], 0
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	set TURNSTATUS_STOCKPILE_USED, [hl]
	pop hl
	pop af
	ret

StockpileWoreOff:
; After the move (DoTurn): Gen 4's Spit Up and Swallow lower Defense and Sp. Def
; by the stages Stockpile raised. Both mons, since Snatch can take Swallow.
	call .User
	call SwitchTurn
	call .User
	jmp SwitchTurn

.User:
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	bit TURNSTATUS_STOCKPILE_USED, [hl]
	ret z
	res TURNSTATUS_STOCKPILE_USED, [hl]
	ld hl, wPlayerStockpileGains
	call GetUserPairAddr
	ld a, [hl]
	ld [hl], 0
	ld e, a
	call CheckUserFainted
	ret z
	ld a, e
	and $f
	ld b, DEFENSE
	push de
	call LowerUserStatBy
	pop de
	ld a, e
	swap a
	and $f
	ld b, SP_DEFENSE
	; fallthrough

LowerUserStatBy:
; Lower the user's stat b by a stages (but not below the lowest level), and say so
	and a
	ret z
	ld d, a
	ld c, b
	ld b, 0
	ld hl, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_levels
	ld hl, wEnemyStatLevels
.got_levels
	add hl, bc
	ld a, [hl]
	cp 2
	jr c, .cant_lower
	sub d
	jr z, .lowest
	jr nc, .got_level
.lowest
	ld a, 1
.got_level
	ld [hl], a
	push bc
	push de
	call RecalcUserStats
	pop de
	pop bc
	call BufferStatName
	ld hl, Gen3Text_UserStatFell
	dec d
	jr z, .print
	ld hl, Gen3Text_UserStatSharplyFell
.print
	jmp StdAbilityTextbox

.cant_lower
	call BufferStatName
	ld hl, Gen3Text_UserStatWontGoLower
	jmp StdAbilityTextbox

BattleCommand_SpitUp:
; The damage, with no critical hit or random factor, times the stockpile count.
; Comes after checkhit: a miss keeps the stockpile, but Protect uses it up.
	ld hl, wPlayerStockpileCount
	call GetUserPairAddr
	ld a, [wAttackMissed]
	and a
	jr z, .hit
	ld a, BATTLE_VARS_SUBSTATUS1_OPP
	call GetBattleVar
	bit SUBSTATUS_PROTECT, a
	ret z
	jmp UseUpStockpile

.hit
	ld a, [hl]
	and a
	jr z, .failed
	call UseUpStockpile
	push af
	xor a
	ld [wCriticalHit], a
	farcall BattleCommand_DamageStats
	farcall BattleCommand_DamageCalc
	pop bc ; b = the stockpile count
	ld hl, wCurDamage
	ld a, [hli]
	ld e, [hl]
	ld d, a
	ld h, d
	ld l, e
.loop
	dec b
	jr z, .done
	add hl, de
	jr .loop

.done
	ld a, h
	ld [wCurDamage], a
	ld a, l
	ld [wCurDamage + 1], a
	ret

.failed
	ld hl, Gen3Text_FailedToSpitUp
	call StdAbilityTextbox
	farjp EndMoveEffect

BattleCommand_Swallow:
; Heal 1/4, 1/2 or all of max HP for a stockpile count of 1, 2 or 3
	ld hl, wPlayerStockpileCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	jr z, .failed
	call UseUpStockpile
	push af
	ld de, wBattleMonHP
	ld hl, wBattleMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld de, wEnemyMonHP
	ld hl, wEnemyMonMaxHP
.got_hp
	ld c, 2
	call CompareBytes
	jr z, .hp_full
	pop af
	cp 2
	jr c, .quarter
	jr z, .half
	farcall GetMaxHP
	jr .heal

.quarter
	farcall GetQuarterMaxHP
	jr .heal

.half
	farcall GetHalfMaxHP
.heal
	farcall AnimateCurrentMove
	call SwitchTurn
	farcall RestoreHP
	call SwitchTurn
	call UpdateUserInParty
	call RefreshBattleHuds
	ld hl, RegainedHealthText
	jmp StdBattleTextbox

.hp_full
	pop af
	farcall AnimateFailedMove
	ld hl, HPIsFullText
	jmp StdBattleTextbox

.failed
	farcall AnimateFailedMove
	ld hl, Gen3Text_FailedToSwallow
	jmp StdAbilityTextbox

BattleCommand_Endeavor:
; pokefirered's Cmd_setdamagetohealthdifference: the damage is the target's HP
; minus the user's HP; fails unless the target has more HP
	ld hl, wBattleMonHP + 1
	ld de, wEnemyMonHP + 1
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld hl, wEnemyMonHP + 1
	ld de, wBattleMonHP + 1
.got_hp
	ld a, [de]
	sub [hl]
	ld c, a
	dec de
	dec hl
	ld a, [de]
	sbc [hl]
	jr c, .failed
	ld b, a
	or c
	jr z, .failed
	ld hl, wCurDamage
	ld a, b
	ld [hli], a
	ld [hl], c
	ret

.failed
	farcall BattleEffect_ButItFailed
	farjp EndMoveEffect

BattleCommand_Memento:
; pokefirered's BattleScript_EffectMemento: the user faints to sharply lower
; the target's Attack and Sp. Atk
	ld a, BATTLE_VARS_SUBSTATUS1_OPP
	call GetBattleVar
	bit SUBSTATUS_PROTECT, a
	jr nz, .protected
	; fails if neither stat can go lower
	call GetOpponentStatLevels
	ld a, [hl]
	dec a
	jr nz, .can_lower
	ld bc, SP_ATTACK
	add hl, bc
	ld a, [hl]
	dec a
	jr nz, .can_lower
	farjp BattleEffect_ButItFailed

.protected
	call UserHPToZero
	ld hl, ProtectingItselfText
	jmp StdBattleTextbox

.can_lower
	call UserHPToZero
	farcall AnimateCurrentMove
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, .no_effect
	xor a
	ld [wAttackMissed], a
	ld [wFailedMessage], a
	farcall BattleCommand_AttackDown2
	call TargetStatDownText
	; Hyper Cutter only protects Attack
	call TargetStatDropsBlocked
	ret nz
	xor a
	ld [wAttackMissed], a
	ld [wFailedMessage], a
	farcall BattleCommand_SpecialAttackDown2
	jmp TargetStatDownText

.no_effect
	ld hl, Gen3Text_ButNoEffect
	jmp StdAbilityTextbox

UserHPToZero:
; pokefirered's setatkhptozero (the user faints after the move, like Selfdestruct)
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	xor a
	ld [hli], a
	inc hl
	ld [hli], a
	ld [hl], a
	call UpdateUserInParty
	jmp RefreshBattleHuds

BattleCommand_KnockOff:
; pokefirered's MOVE_EFFECT_KNOCK_OFF: the target loses its item for the rest
; of the battle (it's back afterwards). For Poltergeist it's an added effect:
; only when effectchance succeeds, and Shield Dust stops it.
	ld a, [wAttackMissed]
	and a
	ret nz
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_KNOCK_OFF_HIT
	jr nz, .knock_off
	ld a, [wEffectFailed]
	and a
	ret nz
	ld b, SHIELD_DUST
	call CheckAddedEffectAbilityB
	ret c
.knock_off
	call CheckOpponentFainted
	ret z
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	ret nz
	call CheckStickyHold
	ret c
	ld hl, wEnemyMonItem
	ld de, wEnemyKnockedOff
	ld a, [wCurOTMon]
	ld c, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_target
	ld hl, wBattleMonItem
	ld de, wPlayerKnockedOff
	ld a, [wCurBattleMon]
	ld c, a
.got_target
	ld a, [hl]
	and a
	ret z
	ld [hl], 0
	ld [wNamedObjectIndex], a
	; remember that this party slot's item is gone
	ld a, 1
	inc c
.loop
	dec c
	jr z, .got_bit
	add a
	jr .loop

.got_bit
	ld h, d
	ld l, e
	or [hl]
	ld [hl], a
	call GetItemName
	ld hl, Gen3Text_KnockedOff
	jmp StdAbilityTextbox

CheckUserKnockedOff:
; nz if the user's item was knocked off this battle (then it can't steal one)
	ld hl, wPlayerKnockedOff
	ld a, [wCurBattleMon]
	ld c, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_user
	ld hl, wEnemyKnockedOff
	ld a, [wCurOTMon]
	ld c, a
.got_user
	ld a, [hl]
	inc c
.loop
	rrca
	dec c
	jr nz, .loop
	sbc a
	ret

BattleCommand_BrickBreak:
; pokefirered's Cmd_removelightscreenreflect: if it hits, Brick Break removes
; the target's Reflect and Light Screen before the damage is calculated
	ld a, [wAttackMissed]
	and a
	ret nz
	ld hl, wEnemyScreens
	ld de, wEnemyLightScreenCount
	ldh a, [hBattleTurn]
	and a
	jr z, .got_screens
	ld hl, wPlayerScreens
	ld de, wPlayerLightScreenCount
.got_screens
	ld a, [hl]
	and 1 << SCREENS_LIGHT_SCREEN | 1 << SCREENS_REFLECT
	ret z
	ld a, [hl]
	and ~(1 << SCREENS_LIGHT_SCREEN | 1 << SCREENS_REFLECT)
	ld [hl], a
	xor a
	ld [de], a
	assert wEnemyReflectCount == wEnemyLightScreenCount + 1
	assert wPlayerReflectCount == wPlayerLightScreenCount + 1
	inc de
	ld [de], a
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	set TURNSTATUS_BROKE_SCREENS, [hl]
	ret

BattleCommand_WallShattered:
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	bit TURNSTATUS_BROKE_SCREENS, [hl]
	ret z
	ld hl, Gen3Text_WallShattered
	jmp StdAbilityTextbox

FocusPunchSetUp:
; pokefirered's CheckFocusPunch_ClearVarsBeforeTurnStarts: before anyone moves,
; a mon about to use Focus Punch tightens its focus (the player's mon first).
	ld a, [wBattlePlayerAction]
	and a ; BATTLEPLAYERACTION_USEMOVE?
	jr nz, .enemy
	xor a
	ldh [hBattleTurn], a
	ld a, [wCurPlayerMove]
	call .TryFocus
.enemy
	ld a, [wLinkMode]
	and a
	jr z, .enemy_move
	ld a, [wBattleAction]
	cp BATTLEACTION_SWITCH1
	ret nc
.enemy_move
	ld a, 1
	ldh [hBattleTurn], a
	ld a, [wCurEnemyMove]
	; fallthrough

.TryFocus:
	call GetMoveIndexFromID
	cphl16 FOCUS_PUNCH
	ret nz
	; not while asleep or about to loaf around (Truant)
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and SLP_MASK
	ret nz
	call GetUserAbility
	cp TRUANT
	jr nz, .focus
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_TRUANT, [hl]
	ret nz
.focus
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	set TURNSTATUS_FOCUS_PUNCH, [hl]
	ld hl, Gen3Text_TighteningFocus
	jmp StdAbilityTextbox

BattleCommand_FocusPunch:
; pokefirered's BattleScript_EffectFocusPunch: if the foe's move damaged the
; user this turn, it loses its focus (and the PP) and can't move
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	bit TURNSTATUS_DAMAGED, [hl]
	ret z
	farcall BattleCommand_DoTurn
	ld hl, Gen3Text_LostFocus
	call StdAbilityTextbox
	farjp EndMoveEffect

CheckUserFullHP:
; z if the user's HP is full
	ld de, wBattleMonHP
	ld hl, wBattleMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld de, wEnemyMonHP
	ld hl, wEnemyMonMaxHP
.got_hp
	ld c, 2
	jmp CompareBytes

HealUserBC:
; Heal the user by bc HP and say so (pokefirered's healthbarupdate,
; datahpupdate and STRINGID_PKMNREGAINEDHEALTH).
	call SwitchTurn
	farcall RestoreHP
	call SwitchTurn
	call UpdateUserInParty
	call RefreshBattleHuds
	ld hl, RegainedHealthText
	jmp StdBattleTextbox

; Status and field moves

BattleCommand_Yawn:
; pokefirered's BattleScript_EffectYawn: the target falls asleep at the end of
; the next turn
	call GetOpponentAbility
	cp VITAL_SPIRIT
	jr z, .ability
	cp INSOMNIA
	jr z, .ability
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, .failed
	ld hl, wEnemyScreens
	ldh a, [hBattleTurn]
	and a
	jr z, .got_screens
	ld hl, wPlayerScreens
.got_screens
	bit SCREENS_SAFEGUARD, [hl]
	jr nz, .safeguard
	ld a, [wAttackMissed]
	and a
	jr nz, .failed
	call SwitchTurn
	call UproarKeepsUserAwake
	push af
	call SwitchTurn
	pop af
	jr c, .failed
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and a
	jr nz, .failed
	ld hl, wPlayerYawnCount
	call GetOpponentPairAddr
	ld a, [hl]
	and a
	jr nz, .failed
	ld [hl], 2
	farcall AnimateCurrentMove
	ld hl, Gen3Text_GrewDrowsy
	jmp StdAbilityTextbox

.ability
	ld hl, AbilityText_MadeItIneffective
	jmp OpponentAbilityTextbox

.safeguard
	farcall AnimateFailedMove
	ld hl, SafeguardProtectText
	jmp StdBattleTextbox

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_Taunt:
; pokefirered's Cmd_settaunt: until the end of the next turn, the target can
; only use moves that have power
	ld a, [wAttackMissed]
	and a
	jr nz, .missed
	ld hl, wPlayerTauntCount
	call GetOpponentPairAddr
	ld a, [hl]
	and a
	jr nz, .failed
	ld [hl], 2
	farcall AnimateCurrentMove
	ld hl, Gen3Text_FellForTaunt
	jmp StdAbilityTextbox

.missed
	farjp BattleEffect_DidntAffectProtect

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_Uproar:
; pokefirered's MOVE_EFFECT_UPROAR: the user makes an uproar for 2-5 turns, and
; no one can fall asleep meanwhile (see UproarEndTurn)
	ld a, [wAttackMissed]
	and a
	ret nz
	ld hl, wPlayerUproarCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	ret nz
	call BattleRandom
	and %11
	add 2
	ld [hl], a
	; SUBSTATUS_RAMPAGE locks the user into its move without using up PP
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVarAddr
	set SUBSTATUS_RAMPAGE, [hl]
	ld hl, Gen3Text_CausedUproar
	jmp StdAbilityTextbox

UproarKeepsUserAwake:
; pokefirered's UproarWakeUpCheck: carry if an uproar keeps the user awake
; (Soundproof shuts it out)
	call GetUserAbility
	cp SOUNDPROOF
	jr z, .no
	ld a, [wPlayerUproarCount]
	ld b, a
	ld a, [wEnemyUproarCount]
	or b
	jr z, .no
	scf
	ret

.no
	and a
	ret

CheckUproarPreventsSleep:
; Sleep moves: pokefirered's jumpifcantmakeasleep. Returns carry after saying
; that the uproar keeps the target awake.
	call SwitchTurn
	call UproarKeepsUserAwake
	push af
	call SwitchTurn
	pop af
	ret nc
	farcall AnimateFailedMove
	ld hl, Gen3Text_CantSleepInUproar
	call StdAbilityTextbox
	scf
	ret

CheckRestBlocked:
; Rest: pokefirered's jumpifcantmakeasleep. Returns carry after saying why the
; user can't fall asleep.
	call UproarKeepsUserAwake
	ld hl, Gen3Text_CantSleepInUproar
	jr c, .blocked
	ld b, SLP_MASK
	call UserAbilityPreventsStatus
	ret z
	ld hl, AbilityText_StayedAwake
	call SwitchTurn
	farcall AnimateFailedMove
	call OpponentAbilityTextbox
	call SwitchTurn
	scf
	ret

.blocked
	; the text is about <TARGET>
	call SwitchTurn
	push hl
	farcall AnimateFailedMove
	pop hl
	call StdAbilityTextbox
	call SwitchTurn
	scf
	ret

BattleCommand_Ingrain:
; pokefirered's Cmd_trysetroots: the user heals 1/16 of its max HP at the end
; of each turn, but can't switch out, flee or be forced out
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_INGRAIN, [hl]
	jr nz, .failed
	set GEN3STATUS_INGRAIN, [hl]
	farcall AnimateCurrentMove
	ld hl, Gen3Text_PlantedRoots
	jmp StdAbilityTextbox

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_Wish:
; pokefirered's Cmd_trywish: at the end of the next turn, the mon on the
; user's side heals half of its max HP
	ld hl, wPlayerWishCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	jr nz, .failed
	ld [hl], 2
	ld a, [wCurBattleMon]
	ld b, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_mon
	ld a, [wCurOTMon]
	ld b, a
.got_mon
	ld hl, wPlayerWishMon
	call GetUserPairAddr
	ld [hl], b
	farjp AnimateCurrentMove

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_Imprison:
; pokefirered's Cmd_tryimprison: the foe can't use any move the user knows.
; Fails if the user doesn't know any of the foe's moves.
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_IMPRISON, [hl]
	jr nz, .failed
	push hl
	ld hl, wBattleMonMoves
	ld de, wEnemyMonMoves
	ldh a, [hBattleTurn]
	and a
	jr z, .got_moves
	ld hl, wEnemyMonMoves
	ld de, wBattleMonMoves
.got_moves
	ld b, NUM_MOVES
.user_loop
	ld a, [hli]
	and a
	jr z, .next_user_move
	push de
	push bc
	ld c, a
	ld b, NUM_MOVES
.foe_loop
	ld a, [de]
	inc de
	cp c
	jr z, .shared
	dec b
	jr nz, .foe_loop
	pop bc
	pop de
.next_user_move
	dec b
	jr nz, .user_loop
	pop hl
.failed
	farjp BattleEffect_ButItFailed

.shared
	pop bc
	pop de
	pop hl
	set GEN3STATUS_IMPRISON, [hl]
	farcall AnimateCurrentMove
	ld hl, Gen3Text_SealedMoves
	jmp StdAbilityTextbox

BattleCommand_Grudge:
; pokefirered's Cmd_trysetgrudge: if the foe's move makes the user faint before
; the user moves again, that move loses all its PP (see GrudgeTakesPP)
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_GRUDGE, [hl]
	jr nz, .failed
	set GEN3STATUS_GRUDGE, [hl]
	farcall AnimateCurrentMove
	ld hl, Gen3Text_WantsGrudge
	jmp StdAbilityTextbox

.failed
	farjp BattleEffect_ButItFailed

GrudgeTakesPP:
; pokefirered's Cmd_tryfaintmon: the opponent fainted from the user's move.
; If the opponent used Grudge, the move loses all its PP.
	ld hl, wPlayerGen3Status
	call GetOpponentPairAddr
	bit GEN3STATUS_GRUDGE, [hl]
	ret z
	call CheckUserFainted
	ret z
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	ret z
	ld hl, wBattleMonPP
	ld a, [wCurMoveNum]
	ld c, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_pp
	ld hl, wEnemyMonPP
	ld a, [wCurEnemyMoveNum]
	ld c, a
.got_pp
	ld b, 0
	add hl, bc
	ld a, [hl]
	and PP_UP_MASK
	ld [hl], a
	call .PartyPP
	call BufferUserMoveName
	ld hl, Gen3Text_LostPPGrudge
	jmp StdAbilityTextbox

.PartyPP:
; c = the move slot. The party mon loses the PP too, unless it's transformed.
	ld a, BATTLE_VARS_SUBSTATUS5
	call GetBattleVar
	bit SUBSTATUS_TRANSFORMED, a
	ret nz
	ldh a, [hBattleTurn]
	and a
	ld hl, wPartyMon1PP
	ld a, [wCurBattleMon]
	jr z, .got_mon
	ld a, [wBattleMode]
	dec a
	ret z
	ld hl, wOTPartyMon1PP
	ld a, [wCurOTMon]
.got_mon
	push bc
	call GetPartyLocation
	pop bc
	add hl, bc
	ld a, [hl]
	and PP_UP_MASK
	ld [hl], a
	ret

BattleCommand_Refresh:
; pokefirered's Cmd_cureifburnedparalysedorpoisoned
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld a, [hl]
	and 1 << PSN | 1 << BRN | 1 << PAR
	jr z, .failed
	ld [hl], 0
	ld a, BATTLE_VARS_SUBSTATUS5
	call GetBattleVarAddr
	res SUBSTATUS_TOXIC, [hl]
	call RecalcUserStats
	call UpdateUserInParty
	farcall AnimateCurrentMove
	call RefreshBattleHuds
	ld hl, Gen3Text_StatusReturnedToNormal
	jmp StdAbilityTextbox

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_RolePlay:
; pokefirered's Cmd_trycopyability: the user copies the foe's ability, unless
; it's Wonder Guard. Like later games, a form-change ability can't be copied or
; replaced.
	farcall CheckHiddenOpponent
	jr nz, .failed
	call GetUserAbility
	call CheckFormChangeAbility
	jr z, .failed
	call GetOpponentAbility
	and a
	jr z, .failed
	call CheckUncopyableAbility
	jr z, .failed
	ld b, a
	ld a, BATTLE_VARS_ABILITY
	call GetBattleVarAddr
	ld [hl], b
	farcall AnimateCurrentMove
	ld hl, Gen3Text_CopiedAbility
	jmp OpponentAbilityNameTextbox

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_SkillSwap:
; pokefirered's Cmd_tryswapabilities: fails if either ability is Wonder Guard
; (or, like later games, changes its holder's form), or if neither mon has one
	farcall CheckHiddenOpponent
	jr nz, .failed
	ld a, BATTLE_VARS_ABILITY
	call GetBattleVarAddr
	ld d, h
	ld e, l
	ld a, BATTLE_VARS_ABILITY_OPP
	call GetBattleVarAddr
	ld a, [de]
	ld b, a
	ld c, [hl]
	call CheckUncopyableAbility
	jr z, .failed
	ld a, c
	call CheckUncopyableAbility
	jr z, .failed
	or b
	jr z, .failed
	ld [hl], b
	ld a, c
	ld [de], a
	farcall AnimateCurrentMove
	ld hl, Gen3Text_SwappedAbilities
	jmp StdAbilityTextbox

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_MagicCoat:
; pokefirered's Cmd_trysetmagiccoat: fails if the user moves last
	ld b, 1 << TURNSTATUS_MAGIC_COAT
	ld hl, Gen3Text_ShroudedInMagicCoat
	jr SetTakeOverStatus

BattleCommand_Snatch:
; pokefirered's Cmd_trysetsnatch: fails if the user moves last
	ld b, 1 << TURNSTATUS_SNATCH
	ld hl, Gen3Text_WaitsForMove
	; fallthrough

SetTakeOverStatus:
; Set the user's TURNSTATUS_* bits b, then print text hl.
	farcall CheckOpponentWentFirst
	jr nz, .failed
	push hl
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	ld a, b
	or [hl]
	ld [hl], a
	farcall AnimateCurrentMove
	pop hl
	jmp StdAbilityTextbox

.failed
	farjp BattleEffect_ButItFailed

BattleCommand_SecondEffectChance:
; secondeffectchance
; Roll the move's chance again for its second added effect (Blaze Kick, Muddy
; Water). If the hit landed on a substitute, neither effect happens. A failed
; first stat drop leaves wAttackMissed and wFailedMessage set; a real miss
; already ended the move at failuretext, so they're cleared here.
	ld a, [wEffectFailed]
	cp 2
	ret z
	xor a
	ld [wEffectFailed], a
	ld [wAttackMissed], a
	ld [wFailedMessage], a
	farjp EffectChanceRoll

Gen3UsedMoveText:
; BattleCommand_UsedMoveText. A move taken over by Snatch or Magic Coat isn't
; announced again.
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	bit TURNSTATUS_TAKING_OVER, [hl]
	ret nz
	farcall DisplayUsedMoveText
	; fallthrough

CheckSnatchAndMagicCoat:
; pokefirered's Cmd_attackcanceler: once the user's move is announced, a foe
; that used Snatch steals it if Snatch affects it, and a foe shrouded in Magic
; Coat bounces it back if Magic Coat affects it.
	ld hl, wPlayerTurnStatus
	call GetOpponentPairAddr
	ld a, [hl]
	and 1 << TURNSTATUS_SNATCH | 1 << TURNSTATUS_MAGIC_COAT
	ret z
	push hl
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	pop hl
	ld b, a
	bit TURNSTATUS_SNATCH, [hl]
	jr z, .magic_coat
	bit MOVEFLAG_SNATCH_F, b
	jr z, .magic_coat
	res TURNSTATUS_SNATCH, [hl]
	ld de, Gen3Text_SnatchedMove
	jr .take_over

.magic_coat
	bit TURNSTATUS_MAGIC_COAT, [hl]
	ret z
	bit MOVEFLAG_MAGIC_COAT_F, b
	ret z
	res TURNSTATUS_MAGIC_COAT, [hl]
	ld de, Gen3Text_MoveBounced
.take_over
	push de
	; the user still uses up the PP
	farcall BattleCommand_DoTurn
	call BufferUserMoveName
	pop hl
	call StdAbilityTextbox
	; the foe uses the move instead, with its own move struct
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	push af
	call SwitchTurn
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	set TURNSTATUS_TAKING_OVER, [hl]
	ld hl, wPlayerCharging
	call GetUserPairAddr
	ld a, [hl]
	pop bc ; b = the move
	push hl
	push af ; the foe's wPlayerCharging or wEnemyCharging
	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	ld a, [hl]
	ld [hl], b
	push af ; the foe's own move
	farcall UpdateMoveData
	farcall BattleCommand_LowerSub
	farcall ResetTurn
	; put the foe's move back
	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	pop af
	ld [hl], a
	farcall UpdateMoveData
	pop af
	pop hl
	ld [hl], a
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	res TURNSTATUS_TAKING_OVER, [hl]
	jmp SwitchTurn

; End of turn (pokefirered's ENDTURN_WISH, ENDTURN_INGRAIN, ENDTURN_UPROAR,
; ENDTURN_TAUNT and ENDTURN_YAWN), the player's side first

HandleWishAndIngrain:
	ld hl, WishEndTurn
	call RunForBothBattlers
	ld hl, IngrainEndTurn
	jr RunForBothBattlers

HandleUproarTauntYawn:
	ld hl, UproarTauntYawnEndTurn
	; fallthrough

RunForBothBattlers:
; Call hl for the player's mon, then the enemy's. In a link battle the Game Boy
; with the external clock goes the other way around, so both sides use the same
; order (and the same random numbers) like HandleEndTurnAbilities.
	ldh a, [hSerialConnectionStatus]
	cp USING_EXTERNAL_CLOCK
	jr z, .enemy_first
	push hl
	call SetPlayerTurn
	call _hl_
	pop hl
	call SetEnemyTurn
	jp hl

.enemy_first
	push hl
	call SetEnemyTurn
	call _hl_
	pop hl
	call SetPlayerTurn
	jp hl

IngrainEndTurn:
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_INGRAIN, [hl]
	ret z
	call CheckUserFainted
	ret z
	call CheckUserFullHP
	ret z
	farcall GetSixteenthMaxHP
	call BigRootBoostBC
	call SwitchTurn
	farcall RestoreHP
	call SwitchTurn
	call UpdateUserInParty
	call RefreshBattleHuds
	ld hl, Gen3Text_AbsorbedNutrients
	jmp StdAbilityTextbox

WishEndTurn:
	ld hl, wPlayerWishCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ret nz
	call CheckUserFainted
	ret z
	ld hl, wPlayerWishMon
	call GetUserPairAddr
	ld a, [hl]
	call GetUserPartyMonName
	ld hl, Gen3Text_WishCameTrue
	call StdAbilityTextbox
	call CheckUserFullHP
	jr z, .hp_full
	farcall GetHalfMaxHP
	jmp HealUserBC

.hp_full
	ld hl, HPIsFullText
	jmp StdBattleTextbox

GetUserPartyMonName:
; Copy the nickname of the user's party mon a to wStringBuffer1.
	ld hl, wPartyMonNicknames
	ld b, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_names
	ld hl, wEnemyMonNickname
	ld a, [wBattleMode]
	dec a
	jr z, .copy
	ld hl, wOTPartyMonNicknames
.got_names
	ld a, b
	call SkipNames
.copy
	ld d, h
	ld e, l
	ld hl, wStringBuffer1
	jmp CopyName2

UproarTauntYawnEndTurn:
	call UproarEndTurn
	ld hl, wPlayerTauntCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	jr z, YawnEndTurn
	dec [hl]
	; fallthrough

YawnEndTurn:
	ld hl, wPlayerYawnCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ret nz
	call CheckUserFainted
	ret z
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and a
	ret nz
	ld b, SLP_MASK
	call UserAbilityPreventsStatus
	ret nz
	call UproarKeepsUserAwake
	ret c
	; 2-5 turns of sleep
	call BattleRandom
	and %11
	add 2
	ld b, a
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld [hl], b
	call CancelUserMultiTurnMove
	call UpdateUserInParty
	call RefreshBattleHuds
	ld de, ANIM_SLP
	farcall FarPlayBattleAnimation
	ld hl, Gen3Text_UserFellAsleep
	call StdAbilityTextbox
	; The sleeper's held berry cures it right away (pokefirered's
	; ENDTURN_ITEMS2 runs after ENDTURN_YAWN). It checks the opponent's item.
	call SwitchTurn
	farcall UseHeldStatusHealingItem
	jmp SwitchTurn

CancelUserMultiTurnMove:
; pokefirered's CancelMultiTurnMoves, for a user that fell asleep outside its
; own move (Yawn, Effect Spore)
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	res SUBSTATUS_ROLLOUT, [hl]
	farcall ResetFuryCutterCount
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVarAddr
	ld a, [hl]
	and ~(1 << SUBSTATUS_BIDE | 1 << SUBSTATUS_RAMPAGE | 1 << SUBSTATUS_CHARGED)
	ld [hl], a
	; back from Fly, Dig, Bounce or Dive
	and 1 << SUBSTATUS_FLYING | 1 << SUBSTATUS_UNDERGROUND
	ret z
	ld a, [hl]
	and ~(1 << SUBSTATUS_FLYING | 1 << SUBSTATUS_UNDERGROUND)
	ld [hl], a
	farcall ClearUnderwater
	farjp AppearUserRaiseSub

UproarEndTurn:
	ld hl, wPlayerUproarCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	ret z
	; the foe wakes up, unless it has Soundproof
	push hl
	call SwitchTurn
	call WakeUpInUproar
	call SwitchTurn
	pop hl
	; the uproar ends if the user couldn't keep it up
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVar
	bit SUBSTATUS_RAMPAGE, a
	jr z, .calm_down
	dec [hl]
	jr z, .calm_down
	ld hl, Gen3Text_MakingUproar
	jmp StdAbilityTextbox

.calm_down
	ld [hl], 0
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVarAddr
	res SUBSTATUS_RAMPAGE, [hl]
	ld hl, Gen3Text_CalmedDown
	jmp StdAbilityTextbox

WakeUpInUproar:
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld a, [hl]
	and SLP_MASK
	ret z
	call GetUserAbility
	cp SOUNDPROOF
	ret z
	ld a, [hl]
	and ~SLP_MASK
	ld [hl], a
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	res SUBSTATUS_NIGHTMARE, [hl]
	call UpdateUserInParty
	call RefreshBattleHuds
	ld hl, Gen3Text_WokeUpInUproar
	jmp StdAbilityTextbox

; Move restrictions (pokefirered's CheckMoveLimitations, CANCELLER_TAUNTED and
; CANCELLER_IMPRISONED)

IsMoveRestricted:
; Carry if the user can't use move a: Taunt blocks moves without power, and
; Imprison seals the moves the foe knows. Returns hl = the message.
	ld e, a
	ld hl, wPlayerTauntCount
	call GetUserPairAddr
	ld a, [hl]
	and a
	jr z, .imprison
	ld l, e
	ld a, MOVE_POWER
	call GetMoveAttribute
	and a
	jr nz, .imprison
	ld hl, Gen3Text_CantUseAfterTaunt
	scf
	ret

.imprison
	ld hl, wPlayerGen3Status
	call GetOpponentPairAddr
	bit GEN3STATUS_IMPRISON, [hl]
	jr z, .not_restricted
	ld hl, wEnemyMonMoves
	ldh a, [hBattleTurn]
	and a
	jr z, .got_moves
	ld hl, wBattleMonMoves
.got_moves
	ld b, NUM_MOVES
.loop
	ld a, [hli]
	cp e
	jr z, .sealed
	dec b
	jr nz, .loop
.not_restricted
	and a
	ret

.sealed
	ld hl, Gen3Text_CantUseSealedMove
	scf
	ret

GetMoveRestriction:
; Like IsMoveRestricted, with the name of move a in wStringBuffer1.
	push af
	call IsMoveRestricted
	pop de
	ret nc
	push hl
	ld a, d
	ld [wNamedObjectIndex], a
	call GetMoveName
	pop hl
	scf
	ret

CheckPlayerMoveRestricted:
; The player picked move a: carry and hl = the message if it can't be used.
	push af
	call SetPlayerTurn
	pop af
	jr GetMoveRestriction

CheckMoveRestrictionAtUse:
; Returns carry after saying why the user can't use its move.
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveRestriction
	ret nc
	call StdAbilityTextbox
	scf
	ret

CheckUsableMoves:
; nz if the user has a move it can pick: one with PP that isn't disabled,
; blocked by Taunt or sealed by Imprison
	ld hl, wBattleMonMoves
	ld de, wBattleMonPP
	ld a, [wPlayerDisableCount]
	ld c, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_user
	ld hl, wEnemyMonMoves
	ld de, wEnemyMonPP
	ld a, [wEnemyDisableCount]
	ld c, a
.got_user
	ld a, c
	swap a
	and $f
	ld c, a ; the disabled move's slot + 1
	ld b, 0
.loop
	ld a, b
	cp NUM_MOVES
	jr nc, .none
	inc b
	ld a, [de]
	inc de
	and PP_MASK
	jr z, .next
	ld a, b
	cp c
	jr z, .next
	ld a, [hl]
	and a
	jr z, .next
	push hl
	push de
	push bc
	call IsMoveRestricted
	pop bc
	pop de
	pop hl
	jr nc, .usable
.next
	inc hl
	jr .loop

.usable
	or 1
	ret

.none
	xor a
	ret

AIDiscourageRestrictedMoves:
; AIChooseMove: moves that can't be used get a score of 80.
	ldh a, [hBattleTurn]
	push af
	call SetEnemyTurn
	call .Score
	pop af
	ldh [hBattleTurn], a
	ret

.Score:
	ld hl, wEnemyMonMoves
	ld de, wEnemyAIMoveScores
	ld b, NUM_MOVES
.loop
	ld a, [hli]
	and a
	ret z
	push hl
	push de
	push bc
	call IsMoveRestricted
	pop bc
	pop de
	pop hl
	jr nc, .next
	ld a, 80
	ld [de], a
.next
	inc de
	dec b
	jr nz, .loop
	ret
