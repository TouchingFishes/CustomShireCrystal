; Gen 3 battle abilities.
; The logic follows pokefirered (AbilityBattleEffects in battle_util.c and the
; ability checks in battle_script_commands.c); the structure (one jumptable per
; hook) follows polishedcrystal's engine/battle/abilities.asm.
; Abilities are read from the per-battler cache (BATTLE_VARS_ABILITY and
; BATTLE_VARS_ABILITY_OPP), which is set when a mon enters the field.

AbilityText:: ; BANK(AbilityText) is the bank of the ability text (see StdAbilityTextbox)

; Helpers

GetUserAbility:
	ld a, BATTLE_VARS_ABILITY
	jmp GetBattleVar

GetOpponentAbility:
	ld a, BATTLE_VARS_ABILITY_OPP
	jmp GetBattleVar

BufferAbilityName:
; Copy the name of ability a to wStringBuffer1.
	ld hl, AbilityNames
	call GetNthString
	ld d, h
	ld e, l
	ld hl, wStringBuffer1
	jmp CopyName2

UserAbilityTextbox:
; Print ability text hl under the user's ability banner, with the user's
; ability name in wStringBuffer1.
	push hl
	call GetUserAbility
	call BufferAbilityName
	call ShowUserAbilityBanner
	jr AbilityTextbox

OpponentAbilityTextbox:
; Print ability text hl under the opponent's ability banner, with the
; opponent's ability name in wStringBuffer1.
	push hl
	call GetOpponentAbility
	call BufferAbilityName
	call ShowOpponentAbilityBanner
	; fallthrough

AbilityTextbox:
	pop hl
	call StdAbilityTextbox
	farjp DismissAbilityBanner

OpponentAbilityBannerTextbox:
; Print ability text hl under the opponent's ability banner, leaving
; wStringBuffer1 alone.
	call ShowOpponentAbilityBanner
	call StdAbilityTextbox
	farjp DismissAbilityBanner

OpponentAbilityNameTextbox:
; Print text hl with the opponent's ability name in wStringBuffer1, without a
; banner (for moves that mention an ability, like Role Play).
	push hl
	call GetOpponentAbility
	call BufferAbilityName
	pop hl
	jmp StdAbilityTextbox

ShowUserAbilityBanner:
; Slide out the user's ability banner (engine/battle/ability_banner.asm).
; Ability texts dismiss it again. Preserves all registers.
	push af
	call GetUserAbility
	farcall ShowAbilityBanner
	pop af
	ret

ShowOpponentAbilityBanner:
; Slide out the opponent's ability banner. Preserves all registers.
	push af
	call SwitchTurn
	call ShowUserAbilityBanner
	call SwitchTurn
	pop af
	ret

SwitchTurn:
	ldh a, [hBattleTurn]
	xor 1
	ldh [hBattleTurn], a
	ret

CheckUserFainted:
; z if the user has fainted
	ld hl, wBattleMonHP
	ldh a, [hBattleTurn]
	and a
	jr z, CheckHPIsZero
	ld hl, wEnemyMonHP
	jr CheckHPIsZero

CheckOpponentFainted:
; z if the opponent has fainted
	ld hl, wEnemyMonHP
	ldh a, [hBattleTurn]
	and a
	jr z, CheckHPIsZero
	ld hl, wBattleMonHP
	; fallthrough

CheckHPIsZero:
	ld a, [hli]
	or [hl]
	ret

GetOpponentStatLevels:
; Return hl = the opponent's wPlayerStatLevels or wEnemyStatLevels.
	ld hl, wEnemyStatLevels
	ldh a, [hBattleTurn]
	and a
	ret z
	ld hl, wPlayerStatLevels
	ret

RecalcUserStats:
; Recalculate the user's stats from its stat levels.
	call SwitchTurn
	call RecalcOpponentStats
	jr SwitchTurn

RecalcOpponentStats:
; Recalculate the opponent's stats from its stat levels.
	call SwitchTurn
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy
	farcall CalcPlayerStats
	jr SwitchTurn

.enemy
	farcall CalcEnemyStats
	jr SwitchTurn

PlayOpponentStatDownAnim:
	ld de, ANIM_ENEMY_STAT_DOWN
	ldh a, [hBattleTurn]
	and a
	jr z, .got_anim
	ld de, ANIM_PLAYER_STAT_DOWN
.got_anim
	farjp PlayFXAnimID

; Switch-in abilities

RunBattleStartAbilities:
; Gen 3: the leads' switch-in abilities activate in speed order (ties are random).
	ld de, wBattleMonSpeed
	ld hl, wEnemyMonSpeed
	ld c, 2
	call CompareBytes
	jr z, .speed_tie
	jr nc, .player_first
.enemy_first
	call SetEnemyTurn
	call RunSwitchInAbility
	call SetPlayerTurn
	jr RunSwitchInAbility

.speed_tie
	; as in DetermineMoveOrder, the Game Boy with the internal clock in a link
	; battle reads the shared random number the other way around
	ldh a, [hSerialConnectionStatus]
	cp USING_INTERNAL_CLOCK
	jr z, .player_2
	call BattleRandom
	cp 50 percent + 1
	jr c, .player_first
	jr .enemy_first

.player_2
	call BattleRandom
	cp 50 percent + 1
	jr c, .enemy_first
.player_first
	call SetPlayerTurn
	call RunSwitchInAbility
	call SetEnemyTurn
	jr RunSwitchInAbility

RunSwitchInAbilityAfterSwitch:
; A mon switched in mid-battle. Truant makes it loaf on its next turn unless the
; current turn ends first (pokefirered's Cmd_switchineffects sets truantCounter).
	call GetUserAbility
	cp TRUANT
	jr nz, RunSwitchInAbility
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	set GEN3STATUS_TRUANT, [hl]
	; fallthrough

RunSwitchInAbility:
; The mon that just entered the field (the user) announces its Air Balloon,
; then its switch-in ability activates.
	call CheckUserFainted
	ret z
	call AnnounceAirBalloon
	; fallthrough

RunSwitchInAbilityOnly:
	call CheckUserFainted
	ret z
	call GetUserAbility
	ld hl, SwitchInAbilities
	call BattleJumptable
	; Intimidate may have lowered the opponent's Attack: its White Herb
	call SwitchTurn
	call WhiteHerb
	call SwitchTurn
	; the opponent's Intimidate, Trace or Download may have been waiting for this mon
	ld hl, wPlayerGen3Status
	call GetOpponentPairAddr
	bit GEN3STATUS_ABILITY_PENDING, [hl]
	ret z
	res GEN3STATUS_ABILITY_PENDING, [hl]
	call SwitchTurn
	call RunSwitchInAbilityOnly
	jmp SwitchTurn

SetSwitchInAbilityPending:
; The opponent fainted along with the mon the user replaced, so Intimidate,
; Trace or Download waits for the opponent's replacement (pokefirered keeps
; STATUS3_INTIMIDATE_POKES and STATUS3_TRACE set until there's a target).
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	set GEN3STATUS_ABILITY_PENDING, [hl]
	ret

SwitchInAbilities:
	dbw DRIZZLE,      DrizzleAbility
	dbw DROUGHT,      DroughtAbility
	dbw SAND_STREAM,  SandStreamAbility
	dbw SNOW_WARNING, SnowWarningAbility
	dbw INTIMIDATE,   IntimidateAbility
	dbw TRACE,        TraceAbility
	dbw DOWNLOAD,     DownloadAbility
	dbw -1, -1

SnowWarningAbility:
	ld b, WEATHER_HAIL
	ld hl, AbilityText_WhippedUpHailstorm
	jr WeatherAbility

DrizzleAbility:
	ld b, WEATHER_RAIN
	ld hl, AbilityText_MadeItRain
	jr WeatherAbility

DroughtAbility:
	ld b, WEATHER_SUN
	ld hl, AbilityText_IntensifiedSun
	jr WeatherAbility

SandStreamAbility:
	ld b, WEATHER_SANDSTORM
	ld hl, AbilityText_WhippedUpSandstorm
	; fallthrough

WeatherAbility:
; Gen 3: ability weather never runs out. It replaces any weather except
; permanent weather of the same kind.
	ld a, [wWeatherCount]
	cp PERMANENT_WEATHER
	jr nz, .start
	ld a, [wBattleWeather]
	cp b
	ret z
.start
	ld a, b
	ld [wBattleWeather], a
	ld a, PERMANENT_WEATHER
	ld [wWeatherCount], a
	call UserAbilityTextbox
	farjp PlayWeatherAnimation

IntimidateAbility:
; BattleScript_IntimidateActivates
	call CheckOpponentFainted
	jr z, SetSwitchInAbilityPending
	; no effect through a Substitute
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	ret nz
	call GetOpponentAbility
	cp CLEAR_BODY
	jr z, .prevented
	cp HYPER_CUTTER
	jr z, .prevented
	cp WHITE_SMOKE
	jr z, .prevented
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_MIST, a
	jr nz, .mist
	call GetOpponentStatLevels
	ld a, [hl] ; ATTACK
	dec a
	ret z ; can't go any lower
	ld [hl], a
	call RecalcOpponentStats
	call PlayOpponentStatDownAnim
	ld hl, AbilityText_CutsAttack
	call UserAbilityTextbox
	jr FoeLoweredStatAbility

.prevented
	ld hl, AbilityText_PreventedIntimidate
	jmp OpponentAbilityTextbox

.mist
	ld hl, ProtectedByMistText
	jmp StdBattleTextbox

FoeLoweredStatAbility:
; The user just lowered one of the opponent's stats (Intimidate, or a move via
; BattleCommand_StatDownMessage): the opponent's Defiant sharply raises its
; Attack, its Competitive its Sp. Atk (Gen 5/6), once for each stat lowered.
	call GetOpponentAbility
	ld c, ATTACK
	cp DEFIANT
	jr z, .raise
	cp COMPETITIVE
	ret nz
	ld c, SP_ATTACK
.raise
	call SwitchTurn
	ld a, c
	ld b, 2
	call AbilityRaisesUserStatBy
	jmp SwitchTurn

TraceAbility:
; Copy the opponent's ability. The copied ability's own switch-in effect
; doesn't activate (Gen 3).
	call CheckOpponentFainted
	jmp z, SetSwitchInAbilityPending
	call GetOpponentAbility
	and a ; NO_ABILITY
	ret z
	call CheckFormChangeAbility
	ret z
	; the banner shows Trace, the text the traced ability
	call ShowUserAbilityBanner
	ld b, a
	ld a, BATTLE_VARS_ABILITY
	call GetBattleVarAddr
	ld [hl], b
	ld hl, AbilityText_Traced
	jmp UserAbilityTextbox

DownloadAbility:
; Raises Attack if the foe's Defense is lower than its Sp. Def, otherwise
; Sp. Atk (Gen 4). Both stats include their stat changes.
	call CheckOpponentFainted
	jmp z, SetSwitchInAbilityPending
	ld hl, wEnemyMonDefense
	ld de, wEnemyMonSpclDef
	ldh a, [hBattleTurn]
	and a
	jr z, .got_stats
	ld hl, wBattleMonDefense
	ld de, wBattleMonSpclDef
.got_stats
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld a, [de]
	ld h, a
	inc de
	ld a, [de]
	ld l, a
	; carry if Defense (bc) < Sp. Def (hl)
	ld a, c
	sub l
	ld a, b
	sbc h
	sbc a
	and ATTACK - SP_ATTACK
	add SP_ATTACK ; ATTACK if carry, else SP_ATTACK
	; fallthrough

AbilityRaisesUserStat:
; The user's ability raises its stat a (ATTACK, ..., EVASION) by one stage and
; says so. Returns z if the stat can't go any higher (without saying anything).
	ld b, 1
	; fallthrough

AbilityRaisesUserStatBy:
; The same, by up to b stages
	call RaiseUserStatLevelBy
	ret z
	jr AbilityChangedUserStat

ItemRaisesUserStatBy:
; The user's held item raises its stat a by up to b stages and says so ("X's
; LIECHI BERRY raised its ATTACK!"). Returns z if the stat can't go any higher
; (without saying anything). The caller uses up the item.
	call RaiseUserStatLevelBy
	ret z
	call UserStatChanged
	push hl
	farcall GetUserItem
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	pop hl
	call StdAbilityTextbox
	or 1
	ret

RaiseUserStatLevelBy:
; Raise the user's stat a by up to b stages. Returns z if it's maxed already,
; else nz with c = the stat and hl = the "raised" or "sharply raised" text.
	call GetUserStatLevelAddr
	ld a, [hl]
	cp MAX_STAT_LEVEL
	jr nc, AbilityLeftStatAlone
	add b
	cp MAX_STAT_LEVEL + 1
	jr c, .got_level
	ld a, MAX_STAT_LEVEL
.got_level
	ld b, a
	sub [hl] ; the stages it went up
	ld [hl], b
	ld hl, AbilityText_RaisedItsStat
	dec a
	jr z, .done
	ld hl, AbilityText_SharplyRaisedItsStat
.done
	or 1
	ret

AbilityLowersUserStat:
; The user's ability lowers its stat a by one stage and says so.
; Returns z if the stat can't go any lower (without saying anything).
	call GetUserStatLevelAddr
	ld a, [hl]
	dec a
	jr z, AbilityLeftStatAlone
	ld [hl], a
	ld hl, AbilityText_LoweredItsStat
	; fallthrough

AbilityChangedUserStat:
; c = the stat, hl = the text
	call UserStatChanged
	call UserAbilityTextbox
	or 1
	ret

UserStatChanged:
; c = the stat: recalculate the user's stats and put the stat's name in
; wStringBuffer2. Preserves hl.
	push hl
	push bc
	call RecalcUserStats
	pop bc
	inc c
	ld b, c
	farcall GetStatName
	pop hl
	ret

AbilityLeftStatAlone:
	xor a
	ret

GetUserStatLevelAddr:
; hl = the address of the user's level of stat a, c = a. Preserves b.
	ld c, a
	push bc
	ld b, 0
	ld hl, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_levels
	ld hl, wEnemyStatLevels
.got_levels
	add hl, bc
	pop bc
	ret

; Fleeing and switching (pokefirered's IsRunningFromBattleImpossible and
; TryRunFromBattle)

CheckFleeAbilities:
; The player's mon tries to run from a wild battle. Returns carry if Skittish
; gets it away, nz if the wild mon's ability traps it (after saying so), and z
; otherwise. Smoke Ball also gets around trapping abilities.
	call SetPlayerTurn
	call GetUserAbility
	cp SKITTISH
	jr z, .run_away
	ld a, [wBattleMonItem]
	ld b, a
	farcall GetItemHeldEffect
	ld a, b
	cp HELD_ESCAPE
	jr z, .free
	call UserTrappedByAbility
	ret z
	ld hl, AbilityText_PreventsEscape
	call OpponentAbilityTextbox
	or 1
	ret

.run_away
	ld hl, AbilityText_FledUsing
	call UserAbilityTextbox
	scf
	ret

.free
	xor a
	ret

CheckSwitchTrapAbility:
; The player tries to switch out. Returns nz if the enemy's ability traps the
; player's mon, after saying so.
	call SetPlayerTurn
	call UserTrappedByAbility
	ret z
	; no banner: this runs in the party menu
	ld hl, AbilityText_PreventsSwitching
	call StdAbilityTextbox
	or 1
	ret

CheckEnemyFleeTrapAbility:
; A wild mon tries to flee: nz if the player's mon's ability traps it.
; Skittish still gets it away.
	ldh a, [hBattleTurn]
	push af
	call SetEnemyTurn
	call GetUserAbility
	cp SKITTISH
	jr z, .free
	call UserTrappedByAbility
	jr .done

.free
	xor a
.done
	pop bc
	ld a, b
	ldh [hBattleTurn], a
	ret

CheckEnemySwitchTrapAbility:
; The AI wants to switch: nz if the player's mon's ability traps the enemy.
	ldh a, [hBattleTurn]
	push af
	call SetEnemyTurn
	call UserTrappedByAbility
	pop bc
	ld a, b
	ldh [hBattleTurn], a
	ret

CheckTeleportEscape:
; Teleport (pokefirered's IsRunningFromBattleImpossible). Returns z if the user
; gets away (Skittish and Smoke Ball always do), nz after saying that the foe's
; Shadow Tag, Arena Trap or Magnet Pull made it ineffective, or carry if Mean
; Look, a trapping move or Ingrain makes it fail.
	call GetUserAbility
	cp SKITTISH
	jr z, .escape
	farcall GetUserItem
	ld a, b
	cp HELD_ESCAPE
	jr z, .escape
	call UserTrappedByAbility
	jr nz, .ability
	; the foe's Mean Look sets its own SUBSTATUS_CANT_RUN
	ld a, BATTLE_VARS_SUBSTATUS5_OPP
	call GetBattleVar
	bit SUBSTATUS_CANT_RUN, a
	jr nz, .trapped
	ld a, [wPlayerWrapCount]
	ld b, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_wrap_count
	ld a, [wEnemyWrapCount]
	ld b, a
.got_wrap_count
	ld a, b
	and a
	jr nz, .trapped
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_INGRAIN, [hl]
	jr nz, .trapped
.escape
	xor a
	ret

.trapped
	scf
	ret

.ability
	ld hl, AbilityText_MadeItIneffective
	call OpponentAbilityTextbox
	or 1
	ret

UserTrappedByAbility:
; nz if the opponent's Shadow Tag, Arena Trap (not against Flying types or
; Levitate) or Magnet Pull (only against Steel types) keeps the user from
; fleeing or switching out
	call CheckOpponentFainted
	jr z, .free
	call GetOpponentAbility
	cp SHADOW_TAG
	jr z, .trapped
	cp ARENA_TRAP
	jr z, .arena_trap
	cp MAGNET_PULL
	jr nz, .free
	ld c, STEEL
	call CheckUserType
	jr nz, .free
	jr .trapped

.arena_trap
	ld c, FLYING
	call CheckUserType
	jr z, .free
	call GetUserAbility
	cp LEVITATE
	jr z, .free
	call UserHoldsAirBalloon
	jr z, .free
.trapped
	or 1
	ret

.free
	xor a
	ret

; Switching out (pokefirered's Cmd_switchoutabilities)

PlayerNaturalCure:
; The player's mon in party slot a is switching out: Natural Cure silently
; cures its status.
	ld b, a
	ld a, [wPlayerAbility]
	cp NATURAL_CURE
	ret nz
	ld hl, wBattleMonHP
	call CheckHPIsZero
	ret z
	xor a
	ld [wBattleMonStatus], a
	ld a, b
	ld hl, wPartyMon1Status
	call GetPartyLocation
	ld [hl], 0
	ret

EnemyNaturalCure:
; The enemy's mon is switching out in a trainer battle: Natural Cure silently
; cures its status.
	ld a, [wBattleMode]
	dec a
	ret z
	ld a, [wEnemyAbility]
	cp NATURAL_CURE
	ret nz
	ld hl, wEnemyMonHP
	call CheckHPIsZero
	ret z
	xor a
	ld [wEnemyMonStatus], a
	ld a, [wCurOTMon]
	ld hl, wOTPartyMon1Status
	call GetPartyLocation
	ld [hl], 0
	ret

; After a won battle

PickupAbility:
; Each party mon with Pickup and no held item has a 10% chance to pick up an
; item (pokefirered's Cmd_pickup). No message.
	; Only after a won battle: catching a wild mon also counts as a WIN here,
	; but the caught mon still has HP.
	ld hl, wEnemyMonHP
	ld a, [hli]
	or [hl]
	ret nz
	xor a
.loop
	ld hl, wPartyCount
	cp [hl]
	ret nc
	push af
	call .TryPickup
	pop af
	inc a
	jr .loop

.TryPickup:
; a = party slot
	ld e, a
	ld hl, wPartySpecies
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	cp EGG
	ret z
	ld d, a
	; it must not be holding an item
	ld a, e
	ld hl, wPartyMon1Item
	call GetPartyLocation
	ld a, [hl]
	and a
	ret nz
	push hl
	ld a, e
	ld hl, wPartyMon1Personality
	call GetPartyLocation
	ld c, d
	call GetAbility
	pop hl
	cp PICKUP
	ret nz
	push hl
	ld a, 10
	call RandomRange
	and a
	jr nz, .no_item
	ld a, 100
	call RandomRange
	ld b, a
	ld de, PickupItems
.find_item
	ld a, [de]
	ld c, a
	ld a, b
	cp c
	jr c, .found_item
	inc de
	inc de
	inc de
	jr .find_item

.found_item
	inc de
	ld a, [de]
	ld l, a
	inc de
	ld a, [de]
	ld h, a
	call GetItemIDFromIndex
	pop hl
	ld [hl], a
	ret

.no_item
	pop hl
	ret

PickupItems:
; pokefirered's sPickupItems (cumulative chance out of 100, item),
; with this game's equivalents of FRLG's berries
	db 15
	dw BERRY           ; Oran Berry
	db 25
	dw PRZCUREBERRY    ; Cheri Berry
	db 35
	dw MINT_BERRY      ; Chesto Berry
	db 45
	dw PSNCUREBERRY    ; Pecha Berry
	db 55
	dw BURNT_BERRY     ; Rawst Berry
	db 65
	dw ICE_BERRY       ; Aspear Berry
	db 75
	dw BITTER_BERRY    ; Persim Berry
	db 80
	dw TM_HIDDEN_POWER ; TM10 (Hidden Power) in FRLG
	db 85
	dw PP_UP
	db 90
	dw RARE_CANDY
	db 95
	dw NUGGET
	db 100
	dw GOLD_BERRY      ; FRLG's 1% berries (Spelon, Pamtre, Watmel, Durin, Belue) don't exist here

; Turn handling

CompareBattleSpeeds:
; Compare the battle mons' Speed (pokefirered's GetWhoStrikesFirst), doubled by
; Swift Swim in rain and Chlorophyll in sun, x1.5 for Quick Feet with a status.
; Like CompareBytes: z if equal, carry if the player's mon is slower.
	ld hl, wBattleMonSpeed
	ld de, wBattleMonStatus
	ld a, [wPlayerAbility]
	call .GetSpeed
	push bc
	ld hl, wEnemyMonSpeed
	ld de, wEnemyMonStatus
	ld a, [wEnemyAbility]
	call .GetSpeed
	pop de
	ld a, d
	cp b
	ret nz
	ld a, e
	cp c
	ret

.GetSpeed:
; bc = the Speed at hl, adjusted for ability a (de = the mon's status)
	push af
	ld a, [hli]
	ld b, a
	ld c, [hl]
	pop af
	cp QUICK_FEET
	jr z, .quick_feet
	cp SWIFT_SWIM
	jr z, .swift_swim
	cp CHLOROPHYLL
	ret nz
	call GetActiveWeather
	cp WEATHER_SUN
	ret nz
	jr .double

.swift_swim
	call GetActiveWeather
	cp WEATHER_RAIN
	ret nz
.double
	sla c
	rl b
	ret

.quick_feet
	ld a, [de]
	and a
	ret z
	; Paralysis quarters the Speed stat itself here; Quick Feet ignores that
	and 1 << PAR
	jr z, .times_3_halves
	sla c
	rl b
	sla c
	rl b
.times_3_halves
	ld h, b
	ld l, c
	call HLTimes3Halves
	ld b, h
	ld c, l
	ret

GaleWingsPriority:
; Gale Wings (Gen 7): Flying moves get +1 priority while the user's HP is full.
; In and out: b = the priority of the player's move, a = the enemy's.
	ld c, a
	ld a, [wPlayerAbility]
	cp GALE_WINGS
	jr nz, .enemy
	ld a, [wCurPlayerMove]
	ld de, wBattleMonHP
	ld hl, wBattleMonMaxHP
	call .FlyingMoveAtFullHP
	jr nz, .enemy
	inc b
.enemy
	ld a, [wEnemyAbility]
	cp GALE_WINGS
	jr nz, .done
	ld a, [wCurEnemyMove]
	ld de, wEnemyMonHP
	ld hl, wEnemyMonMaxHP
	call .FlyingMoveAtFullHP
	jr nz, .done
	inc c
.done
	ld a, c
	ret

.FlyingMoveAtFullHP:
; z if move a is a Flying move and the HP at de matches the max HP at hl
	push hl
	ld l, a
	ld a, MOVE_TYPE
	call GetMoveAttribute
	pop hl
	cp FLYING
	ret nz
	push bc
	ld c, 2
	call CompareBytes
	pop bc
	ret

CheckTruantLoafing:
; Truant: the user loafs around every other turn. Returns carry after saying so.
	call GetUserAbility
	cp TRUANT
	jr nz, .no
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_TRUANT, [hl]
	jr z, .no
	ld hl, AbilityText_Loafing
	call UserAbilityTextbox
	scf
	ret

.no
	and a
	ret

HandleEndTurnAbilities:
; pokefirered's ABILITYEFFECT_ENDTURN, for the player's mon then the enemy's
; (the other way around for the external clock in link battles).
	ldh a, [hSerialConnectionStatus]
	cp USING_EXTERNAL_CLOCK
	jr z, .enemy_first
	call SetPlayerTurn
	call .RunEndTurnAbility
	call SetEnemyTurn
	jr .RunEndTurnAbility

.enemy_first
	call SetEnemyTurn
	call .RunEndTurnAbility
	call SetPlayerTurn
.RunEndTurnAbility:
	call CheckUserFainted
	ret z
	call GetUserAbility
	ld hl, EndTurnAbilities
	jmp BattleJumptable

EndTurnAbilities:
	dbw RAIN_DISH,   RainDishAbility
	dbw ICE_BODY,    IceBodyAbility
	dbw SHED_SKIN,   ShedSkinAbility
	dbw SPEED_BOOST, SpeedBoostAbility
	dbw TRUANT,      TruantAbility
	dbw ZEN_MODE,    ZenModeAbility
	dbw -1, -1

ZenModeAbility:
; The user turns into ZEN_MODE_FORM_SPECIES at half HP or less, and back into
; its own species above half HP (Gen 5)
	ld hl, ZEN_MODE_SPECIES
	call CheckUserPartySpecies
	ret nz
	call UserHPAtOrBelowHalf
	sbc a ; nonzero at half HP or less
	ld c, a
	ld hl, wBattleMonSpecies
	ldh a, [hBattleTurn]
	and a
	jr z, .got_species
	ld hl, wEnemyMonSpecies
.got_species
	ld a, [hl]
	call GetPokemonIndexFromID
	cphl16 ZEN_MODE_FORM_SPECIES
	ld a, c
	jr z, .in_zen_mode
	and a
	ret z
	ld hl, ZEN_MODE_FORM_SPECIES
	call GetPokemonIDFromIndex
	ld hl, AbilityText_ZenModeTriggered
	jr .change_form

.in_zen_mode
	and a
	ret nz
	ldh a, [hBattleTurn]
	and a
	ld a, [wTempBattleMonSpecies]
	jr z, .got_own_species
	ld a, [wTempEnemyMonSpecies]
.got_own_species
	ld hl, AbilityText_ZenModeEnded
.change_form
	; a = the new species
	push af
	call UserAbilityTextbox
	pop af
	xcall ChangeUserForm
	jmp RecalcUserStats

IceBodyAbility:
; In hail, restores 1/16 of max HP (and HandleWeather skips its hail damage)
	ld b, WEATHER_HAIL
	jr WeatherHealAbility

RainDishAbility:
; In rain, restores 1/16 of max HP
	ld b, WEATHER_RAIN
	; fallthrough

WeatherHealAbility:
; b = the weather that heals
	call GetActiveWeather
	cp b
	ret nz
	ld hl, wBattleMonHP
	ld de, wBattleMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld hl, wEnemyMonHP
	ld de, wEnemyMonMaxHP
.got_hp
	ld c, 2
	call CompareBytes
	ret z ; already at full HP
	farcall GetSixteenthMaxHP
	call SwitchTurn
	farcall RestoreHP ; heals the opponent of the current turn
	call SwitchTurn
	ld hl, AbilityText_RestoredHPLittle
	jmp UserAbilityTextbox

ShedSkinAbility:
; 1/3 chance to cure a major status
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and a
	ret z
	ld a, 3
	call BattleRandomRange
	and a
	ret nz
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld a, [hl]
	ld [hl], 0
	ld c, CURED_SLEEP
	ld b, a
	and SLP_MASK
	jr nz, .got_status
	ld c, CURED_POISON
	bit PSN, b
	jr nz, .got_status
	ld c, CURED_BURN
	bit BRN, b
	jr nz, .got_status
	ld c, CURED_ICE
	bit FRZ, b
	jr nz, .got_status
	ld c, CURED_PARALYSIS
.got_status
	ld a, BATTLE_VARS_SUBSTATUS5
	call GetBattleVarAddr
	res SUBSTATUS_TOXIC, [hl]
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	res SUBSTATUS_NIGHTMARE, [hl]
	push bc
	call UpdateUserInParty
	call RecalcUserStats ; undo burn's Attack drop and paralysis' Speed drop
	call RefreshBattleHuds
	pop bc
	jmp PrintCuredProblem

SpeedBoostAbility:
; Raises Speed by one stage, except on the turn the mon switched in
	ld hl, wPlayerFirstTurn
	call GetUserPairAddr
	ld a, [hl]
	cp 2
	ret z
	ld hl, wPlayerSpdLevel
	ldh a, [hBattleTurn]
	and a
	jr z, .got_speed_level
	ld hl, wEnemySpdLevel
.got_speed_level
	ld a, [hl]
	cp MAX_STAT_LEVEL
	ret nc
	inc [hl]
	call RecalcUserStats
	ld hl, AbilityText_RaisedSpeed
	jmp UserAbilityTextbox

TruantAbility:
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	ld a, [hl]
	xor 1 << GEN3STATUS_TRUANT
	ld [hl], a
	ret

; Status and stat protection
; These return carry if the opponent's ability protects it. Added (secondary)
; effects fail silently and Shield Dust also blocks them; status moves print
; why they failed (pokefirered's SetMoveEffect and ChangeStatBuffs).

CheckAddedStatusAbility:
; b = the status an added effect inflicts (SLP_MASK or 1 << PSN/BRN/FRZ/PAR)
	call GetOpponentAbility
	cp SHIELD_DUST
	jr z, BlockedByAbility
	call OpponentAbilityPreventsStatus
	ret z
	; fallthrough

BlockedByAbility:
	scf
	ret

CheckStatusMoveAbility:
; b = the status a status move inflicts (SLP_MASK or 1 << PSN/BRN/PAR)
	call OpponentAbilityPreventsStatus
	ret z
	ld a, b
	ld hl, AbilityText_StayedAwake
	cp SLP_MASK
	jr z, PrintBlockingAbility
	ld hl, AbilityText_PreventsPoisoning
	cp 1 << PSN
	jr z, PrintBlockingAbility
	ld hl, AbilityText_PreventsBurns
	cp 1 << BRN
	jr z, PrintBlockingAbility
	ld hl, AbilityText_PreventsParalysis
	; fallthrough

PrintBlockingAbility:
	call OpponentAbilityTextbox
	scf
	ret

OpponentAbilityPreventsStatus:
; nz if the opponent's ability makes it immune to status b
	call GetOpponentAbility
	jr AbilityPreventsStatus

UserAbilityPreventsStatus:
; nz if the user's ability makes it immune to status b
	call GetUserAbility
	; fallthrough

AbilityPreventsStatus:
; nz if ability a makes its holder immune to status b
	ld c, a
	ld hl, StatusImmunityAbilities
.loop
	ld a, [hli]
	and a
	ret z
	cp b
	ld a, [hli]
	jr nz, .loop
	cp c
	jr nz, .loop
	or a ; nz, and clears carry
	ret

StatusImmunityAbilities:
	db SLP_MASK, INSOMNIA
	db SLP_MASK, VITAL_SPIRIT
	db 1 << PSN, IMMUNITY
	db 1 << BRN, WATER_VEIL
	db 1 << FRZ, MAGMA_ARMOR
	db 1 << PAR, LIMBER
	db 0

CheckAddedConfusionAbility:
	ld b, OWN_TEMPO
	jr CheckAddedEffectAbilityB

CheckAddedFlinchAbility:
	ld b, INNER_FOCUS
	; fallthrough

CheckAddedEffectAbilityB:
; carry if the opponent has ability b or Shield Dust
	call GetOpponentAbility
	cp SHIELD_DUST
	jr z, BlockedByAbility
	cp b
	jr z, BlockedByAbility
	and a ; clear carry
	ret

CheckConfusionMoveAbility:
	ld b, OWN_TEMPO
	ld hl, AbilityText_PreventsConfusion
	jr CheckMoveAbilityB

CheckAttractAbility:
	ld b, OBLIVIOUS
	ld hl, AbilityText_PreventsRomance
	jr CheckMoveAbilityB

CheckCertainFlinchAbility:
; Fake Out's flinch is still a secondary effect, so Shield Dust silently stops
; it; it's certain, so Inner Focus says why it failed
	call GetOpponentAbility
	cp SHIELD_DUST
	jr z, BlockedByAbility
	ld b, INNER_FOCUS
	ld hl, AbilityText_PreventsFlinching
	; fallthrough

CheckMoveAbilityB:
; carry (after printing text hl) if the opponent has ability b
	call GetOpponentAbility
	cp b
	jr z, PrintBlockingAbility
	and a ; clear carry
	ret

CheckStatDownAbility:
; a = the stat being lowered (ATTACK, ..., EVASION). Returns carry if the
; opponent's ability prevents it, printing why for status moves.
	ld c, a
	call GetOpponentAbility
	ld b, a
	; added effects of damaging moves fail silently, and Shield Dust stops them
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVar
	and a
	jr z, .status_move
	ld a, b
	cp SHIELD_DUST
	jmp z, BlockedByAbility
.status_move
	ld a, b
	ld hl, AbilityText_PreventsStatLoss
	cp CLEAR_BODY
	jr z, .blocked
	cp WHITE_SMOKE
	jr z, .blocked
	ld hl, AbilityText_PreventsAttackLoss
	cp HYPER_CUTTER
	jr nz, .not_hyper_cutter
	ld a, c
	cp ATTACK
	jr z, .blocked
	jr .not_blocked

.not_hyper_cutter
	ld hl, AbilityText_PreventsAccuracyLoss
	cp KEEN_EYE
	jr nz, .not_blocked
	ld a, c
	cp ACCURACY
	jr z, .blocked
.not_blocked
	and a ; clear carry
	ret

.blocked
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVar
	and a
	jmp nz, BlockedByAbility
	jmp PrintBlockingAbility

; Abilities that make the user's move fail outright (pokefirered's
; ABILITYEFFECT_ABSORBING and ABILITYEFFECT_MOVES_BLOCK in attackcanceler,
; and CheckWonderGuardAndLevitate in typecalc).

CheckSoundproof:
; Called before the user's move checks for Protect or accuracy (pokefirered's
; Cmd_attackcanceler). Returns carry, with wAttackMissed = ATKFAIL_ABILITY,
; after printing that Soundproof blocks the move.
	call GetOpponentAbility
	cp SOUNDPROOF
	jmp nz, NotNullified
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	and MOVEFLAG_SOUND
	jmp z, NotNullified
	ld hl, AbilityText_BlocksMove
	jmp NullifiedWithMoveName

CheckAbsorbingAbilities:
; Called once the user's move would hit (pokefirered's JumpIfMoveFailed and
; CheckWonderGuardAndLevitate). Returns carry, with
; wAttackMissed = ATKFAIL_ABILITY, after printing why the move failed.
	; Future Sight's damage is typeless and skips these checks
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FUTURE_SIGHT
	jr z, .not_nullified
	call GetOpponentAbility
	cp VOLT_ABSORB
	jr z, .volt_absorb
	cp WATER_ABSORB
	jr z, .water_absorb
	cp FLASH_FIRE
	jr z, .flash_fire
	cp LEVITATE
	jmp z, .levitate
	cp WONDER_GUARD
	jmp z, .wonder_guard
	cp SAP_SIPPER
	jmp z, SapSipperAbility
	cp STORM_DRAIN
	jmp z, StormDrainAbility
	cp LIGHTNINGROD
	jmp z, LightningRodAbility
	cp HELIOTROPE
	jmp z, HeliotropeAbility
	cp OVERCOAT
	jmp z, OvercoatAbility
	cp EARTH_EATER
	jr z, .earth_eater
.not_nullified
	and a
	ret

.earth_eater
	; any Ground move restores 1/4 of the holder's max HP instead (Gen 9)
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp GROUND
	jr nz, .not_nullified
	jr .restore_quarter

.volt_absorb
	ld b, ELECTRIC
	jr .absorb

.water_absorb
	ld b, WATER
.absorb
	; damaging moves of that type restore 1/4 of the holder's max HP instead
	call CheckDamagingMoveOfTypeB
	jr nz, .not_nullified
.restore_quarter
	ld hl, wEnemyMonHP
	ld de, wEnemyMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld hl, wBattleMonHP
	ld de, wBattleMonMaxHP
.got_hp
	ld c, 2
	call CompareBytes
	ld hl, AbilityText_MadeMoveUseless
	jr z, NullifiedWithMoveName
	call SwitchTurn
	farcall GetQuarterMaxHP
	call SwitchTurn
	farcall RestoreHP
	call RefreshBattleHuds
	ld hl, AbilityText_RestoredHPUsing
	jr Nullified

.flash_fire
	call FlashFireAbsorbsMove
	jr nz, .not_nullified
	ld hl, wPlayerGen3Status
	call GetOpponentPairAddr
	bit GEN3STATUS_FLASH_FIRE, [hl]
	set GEN3STATUS_FLASH_FIRE, [hl]
	ld hl, AbilityText_RaisedFirePower
	jr z, Nullified
	ld hl, AbilityText_MadeMoveIneffective
	jr NullifiedWithMoveName

.levitate
	ld b, GROUND
	call CheckDamagingMoveOfTypeB
	jr nz, .not_nullified
	ld hl, AbilityText_MakesGroundMiss
	jr Nullified

.wonder_guard
	; only super-effective damaging moves (and Struggle) get through
	; (each ret leaves carry clear)
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVar
	and a
	ret z
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	ret z
	farcall BattleCheckTypeMatchup
	ld a, [wTypeMatchup]
	cp EFFECTIVE + 1
	ret nc
	ld hl, AbilityText_AvoidedDamage
	jr Nullified

NullifiedWithMoveName:
; Like Nullified, with the user's move name in wStringBuffer2.
	call BufferUserMoveName
	; fallthrough

Nullified:
	call OpponentAbilityTextbox
	; fallthrough

NullifiedQuietly:
; The ability has already said why the user's move failed.
	ld a, ATKFAIL_ABILITY
	ld [wAttackMissed], a
	ld a, TRUE
	ld [wAlreadyFailed], a
	scf
	ret

SapSipperAbility:
	lb bc, GRASS, ATTACK
	jr StatAbsorbingAbility

LightningRodAbility:
	lb bc, ELECTRIC, SP_ATTACK
	jr StatAbsorbingAbility

StormDrainAbility:
	lb bc, WATER, SP_ATTACK
	; fallthrough

StatAbsorbingAbility:
; Any move of type b, even a status move, raises the opponent's stat c by one
; stage instead (Gen 5). Returns like CheckAbsorbingAbilities.
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp b
	jr nz, NotNullified
	call SwitchTurn
	ld a, c
	call AbilityRaisesUserStat
	push af
	call SwitchTurn
	pop af
	jr nz, NullifiedQuietly
	ld hl, AbilityText_MadeMoveIneffective
	jr NullifiedWithMoveName

CheckDamagingMoveOfTypeB:
; z if the user's move does damage and has type b
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVar
	and a
	jr z, .no
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp b
	ret
.no
	inc a ; nz
	ret

CheckPhazingAbility:
; Roar and Whirlwind: Soundproof blocks Roar, Suction Cups blocks both, and
; so does Ingrain (pokefirered's Cmd_forcerandomswitch).
; Returns carry after printing why.
	ld hl, wPlayerGen3Status
	call GetOpponentPairAddr
	bit GEN3STATUS_INGRAIN, [hl]
	jr z, .not_rooted
	farcall AnimateFailedMove
	ld hl, Gen3Text_AnchoredItself
	call StdAbilityTextbox
	scf
	ret

.not_rooted
	call GetOpponentAbility
	cp SUCTION_CUPS
	jr z, .suction_cups
	cp SOUNDPROOF
	jr nz, NotNullified
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	and MOVEFLAG_SOUND
	jr z, NotNullified
	ld hl, AbilityText_BlocksMove
	jr NullifiedWithMoveName

.suction_cups
	ld hl, AbilityText_AnchorsItself
	jr Nullified

CheckSturdyAbility:
; Sturdy stops one-hit KO moves. Returns carry after printing why.
	call GetOpponentAbility
	cp STURDY
	jr nz, NotNullified
	ld hl, AbilityText_ProtectedBy
	jmp Nullified

NotNullified:
	and a
	ret

CheckSturdyEndure:
; Sturdy (Gen 5): carry if the opponent is at full HP with no substitute, so
; the user's hit leaves it with at least 1 HP
	call GetOpponentAbility
	cp STURDY
	jr nz, NotNullified
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, NotNullified
	call SwitchTurn
	call CheckUserFullHP
	push af
	call SwitchTurn
	pop af
	jr nz, NotNullified
	scf
	ret

PrintSturdyEndured:
	ld hl, AbilityText_EnduredWith
	jmp OpponentAbilityTextbox

CheckOpponentDisguise:
; Disguise takes the user's hit unless a substitute does (BattleCommand_ApplyDamage).
; Returns like CheckUserDisguise.
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, NotNullified
	call SwitchTurn
	call CheckUserDisguise
	push af
	call SwitchTurn
	pop af
	ret

CheckUserDisguise:
; Disguise (Gen 8) takes a hit for the user, also a confusion self-hit: carry
; if it took the hit of wCurDamage. Then the disguise is busted: the user turns
; into DISGUISE_BUSTED_SPECIES and loses 1/8 of its max HP. Each party mon's
; disguise works once a battle (wPlayerDisguiseBusted, wEnemyDisguiseBusted).
	call GetUserAbility
	cp DISGUISE
	jr nz, NotNullified
	ld hl, wCurDamage
	ld a, [hli]
	or [hl]
	jr z, NotNullified
	ld hl, DISGUISE_SPECIES
	call CheckUserPartySpecies
	jr nz, NotNullified
	call GetUserDisguiseBit
	ld b, a
	and [hl]
	jr nz, NotNullified
	ld a, b
	or [hl]
	ld [hl], a
	; no damage, and no critical hit or effectiveness message
	xor a
	ld hl, wCurDamage
	ld [hli], a
	ld [hl], a
	ld [wCriticalHit], a
	ld a, [wTypeModifier]
	and STAB_DAMAGE
	or EFFECTIVE
	ld [wTypeModifier], a
	ld hl, AbilityText_DisguiseDecoy
	call UserAbilityTextbox
	ld hl, DISGUISE_BUSTED_SPECIES
	call GetPokemonIDFromIndex
	xcall ChangeUserForm
	call RecalcUserStats
	farcall GetEighthMaxHP
	farcall SubtractHPFromUser
	ld hl, AbilityText_DisguiseBusted
	call StdAbilityTextbox
	scf
	ret

GetUserDisguiseBit:
; hl = wPlayerDisguiseBusted or wEnemyDisguiseBusted, a = the bit of the user's
; party slot
	ld hl, wPlayerDisguiseBusted
	ld a, [wCurBattleMon]
	ld c, a
	ldh a, [hBattleTurn]
	and a
	jr z, .got_slot
	ld hl, wEnemyDisguiseBusted
	ld a, [wCurOTMon]
	ld c, a
.got_slot
	ld a, 1
	inc c
.loop
	dec c
	ret z
	add a
	jr .loop

CheckUserPartySpecies:
; z if the user isn't transformed and its own species (not its form) has index
; hl. Form-change abilities only work for their own species.
	ld a, BATTLE_VARS_SUBSTATUS5
	call GetBattleVar
	bit SUBSTATUS_TRANSFORMED, a
	ret nz
	ld b, h
	ld c, l
	ldh a, [hBattleTurn]
	and a
	ld a, [wTempBattleMonSpecies]
	jr z, .got_species
	ld a, [wTempEnemyMonSpecies]
.got_species
	call GetPokemonIndexFromID
	ld a, l
	cp c
	ret nz
	ld a, h
	cp b
	ret

CheckUncopyableAbility:
; z if Role Play and Skill Swap can't take or give ability a: Wonder Guard
; (Gen 3) and the form-change abilities
	cp WONDER_GUARD
	ret z
	; fallthrough

CheckFormChangeAbility:
; z if ability a changes its holder's form (so Trace can't copy it either)
	cp DISGUISE
	ret z
	cp ZEN_MODE
	ret

HeliotropeAbility:
; Fire moves, even status moves, raise the opponent's Speed or Sp. Atk (50%
; each) by one stage instead, or the other stat if that one can't go higher.
; Returns like CheckAbsorbingAbilities.
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp FIRE
	jr z, .absorb
	and a
	ret

.absorb
	call BattleRandom
	and 1
	lb bc, SPEED, SP_ATTACK
	jr z, .got_order
	lb bc, SP_ATTACK, SPEED
.got_order
	call SwitchTurn
	push bc
	ld a, b
	call AbilityRaisesUserStat
	pop bc
	jr nz, .done
	ld a, c
	call AbilityRaisesUserStat
.done
	push af
	call SwitchTurn
	pop af
	jmp nz, NullifiedQuietly
	ld hl, AbilityText_MadeMoveIneffective
	jmp NullifiedWithMoveName

CheckDampAbility:
; Damp stops Selfdestruct and Explosion before the user faints.
; Returns carry after printing why.
	call GetOpponentAbility
	cp DAMP
	jr nz, .no
	ld hl, AbilityText_PreventsUsage
	call NullifiedWithMoveName
	scf
	ret
.no
	and a
	ret

BufferUserMoveName:
; Copy the user's move name to wStringBuffer2. Preserves hl.
	push hl
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	ld [wNamedObjectIndex], a
	call GetMoveName
	ld de, wStringBuffer1
	ld hl, wStringBuffer2
	call CopyName2
	pop hl
	ret

CheckStickyHold:
; Thief, Covet and Knock Off: returns carry (after saying so) if the opponent
; holds an item and has Sticky Hold.
	call GetOpponentAbility
	cp STICKY_HOLD
	jr nz, .no
	ld hl, wEnemyMonItem
	ldh a, [hBattleTurn]
	and a
	jr z, .got_item
	ld hl, wBattleMonItem
.got_item
	ld a, [hl]
	and a
	jr z, .no
	ld hl, AbilityText_MadeMoveIneffective
	call BufferUserMoveName
	call OpponentAbilityTextbox
	scf
	ret

.no
	and a
	ret

; Damage and accuracy

ApplyPowerAbilities:
; Return, Frustration, Present and Magnitude set their power (d) after
; damagestats, so they redo the power boosts for it. Preserves bc, e and hl.
	push hl
	push bc
	push de
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	ld e, a
	call PowerAbilities
	ld a, d
	pop de
	ld d, a
	pop bc
	pop hl
	ret

ApplyDamageStatAbilities:
; pokefirered's CalculateBaseDamage ability multipliers, then the power boosts
; (PowerAbilities). Called before the stats are truncated: hl = the user's
; attacking stat, bc = the opponent's defending stat, d = move power.
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	ld e, a
	; Body Press attacks with Defense, which the Attack abilities don't boost
	; (and Thick Fat only affects Fire and Ice)
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_BODY_PRESS
	jr z, .marvel_scale
	; Huge Power and Pure Power double Attack
	call GetUserAbility
	cp HUGE_POWER
	jr z, .double_attack
	cp PURE_POWER
	jr nz, .thick_fat
.double_attack
	ld a, e
	cp SPECIAL
	jr nc, .thick_fat
	add hl, hl
.thick_fat
	; Thick Fat halves the attacking stat for Fire and Ice moves
	call GetOpponentAbility
	cp THICK_FAT
	jr nz, .hustle_guts
	ld a, e
	cp FIRE
	jr z, .halve_attack
	cp ICE
	jr nz, .hustle_guts
.halve_attack
	srl h
	rr l
.hustle_guts
	; Hustle, and Guts with a status, raise Attack by 50%
	ld a, e
	cp SPECIAL
	jr nc, .pinch
	call GetUserAbility
	cp HUSTLE
	jr z, .boost_attack
	cp GUTS
	jr nz, .marvel_scale
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and a
	jr z, .marvel_scale
	; Guts ignores the burn's Attack drop, which this engine applies to the stat
	; itself. A critical hit that ignores stat changes uses the unburned stat.
	and 1 << BRN
	jr z, .boost_attack
	farcall CheckDamageStatsCritical ; carry if the modified stats are used
	jr nc, .boost_attack
	add hl, hl
.boost_attack
	call HLTimes3Halves
.marvel_scale
	; Marvel Scale raises Defense by 50% with a status, Grass Pelt in sunlight
	call GetOpponentAbility
	cp GRASS_PELT
	jr z, .grass_pelt
	cp MARVEL_SCALE
	jr nz, .pinch
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and a
	jr z, .pinch
	jr .boost_defense

.grass_pelt
	call GetActiveWeather
	cp WEATHER_SUN
	jr nz, .pinch
.boost_defense
	push hl
	ld h, b
	ld l, c
	call HLTimes3Halves
	ld b, h
	ld c, l
	pop hl
.pinch
	call WeatherDefenseBoost
	; fallthrough

PowerAbilities:
; The power boosts: d = move power, e = move type
	; Technician powers up weak moves (before the other power boosts)
	call GetUserAbility
	cp TECHNICIAN
	call z, TechnicianBoost
	; a Type Gem of the move's type
	call TypeGemBoost
	; Muscle Band, Wise Glasses and Boxing Gloves
	call ItemPowerBoost
	; Iron Fist, Striker, Sharpness and Strong Jaw
	call MoveGroupAbilities
	; Overgrow, Blaze, Torrent, Swarm and Illuminate raise their type's power
	; by 50% at 1/3 of max HP or less
	push hl
	push bc
	call GetUserAbility
	ld c, a
	ld hl, .PinchAbilities
.pinch_loop
	ld a, [hli]
	and a
	jr z, .no_pinch
	cp c
	ld a, [hli]
	jr nz, .pinch_loop
	cp e
	jr nz, .no_pinch
	call UserHPAtOrBelowThird
	call c, BoostPower
.no_pinch
	pop bc
	pop hl
	; Flash Fire raises the power of Fire moves once it has activated
	ld a, e
	cp FIRE
	jr nz, .power_abilities
	push hl
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_FLASH_FIRE, [hl]
	pop hl
	call nz, BoostPower
.power_abilities
	call GetUserAbility
	cp PSI_CONDUIT
	jr z, .psi_conduit
	cp SAND_FORCE
	jr z, .sand_force
	cp CHITINIZE
	jr z, .chitinize
	cp GALVANIZE
	jr z, .galvanize
	cp AERILATE
	jr z, .aerilate
	cp RECKLESS
	ret nz
	; Reckless powers up moves with recoil or crash damage by 20%,
	; except Struggle
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_RECOIL_HIT
	jr z, .recoil
	cp EFFECT_DOUBLE_EDGE
	jr z, .recoil
	cp EFFECT_HEAD_SMASH
	jr z, .recoil
	cp EFFECT_JUMP_KICK
	ret nz
.recoil
	push hl
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	pop hl
	ret z
	ld a, 24 ; x1.2
	jr ScalePower

.psi_conduit
	; Psychic moves get 75% more power
	ld a, e
	cp PSYCHIC_TYPE
	ret nz
	ld a, 35 ; x1.75
	jr ScalePower

.sand_force
	; Rock, Ground and Steel moves get 30% more power in a sandstorm
	ld a, e
	cp ROCK
	jr z, .sand_force_type
	cp GROUND
	jr z, .sand_force_type
	cp STEEL
	ret nz
.sand_force_type
	call GetActiveWeather
	cp WEATHER_SANDSTORM
	ret nz
	ld a, 26 ; x1.3
	jr ScalePower

.chitinize
	ld a, e
	cp BUG
	ret nz
	jr .ate_boost

.galvanize
	ld a, e
	cp ELECTRIC
	ret nz
	jr .ate_boost

.aerilate
	ld a, e
	cp FLYING
	ret nz
.ate_boost
	; only for the moves the ability turned from Normal (see ApplyAteAbility)
	push hl
	call CheckAteConvertibleMove
	pop hl
	ret nz
	ld a, 25 ; x1.25
	jr ScalePower

.PinchAbilities:
	db OVERGROW,   GRASS
	db BLAZE,      FIRE
	db TORRENT,    WATER
	db SWARM,      BUG
	db ILLUMINATE, ELECTRIC
	db NO_ABILITY

TechnicianBoost:
; Technician: moves with 60 power or less get 50% more power, except Struggle
	ld a, d
	cp 60 + 1
	ret nc
	push hl
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	pop hl
	ret z
	; fallthrough

BoostPower:
; d = min(255, d * 3 / 2)
	ld a, d
	srl a
	add d
	jr nc, .ok
	ld a, $ff
.ok
	ld d, a
	ret

ScalePower:
; d = min(255, d * a / 20)
	push hl
	push bc
	ldh [hMultiplier], a
	xor a
	ldh [hMultiplicand + 0], a
	ldh [hMultiplicand + 1], a
	ld a, d
	ldh [hMultiplicand + 2], a
	call Multiply
	ld a, 20
	ldh [hDivisor], a
	ld b, 4
	call Divide
	pop bc
	pop hl
	ldh a, [hQuotient + 2]
	and a
	ldh a, [hQuotient + 3]
	jr z, .no_overflow
	ld a, $ff
.no_overflow
	ld d, a
	ret

TypeGemBoost:
; Type Gems (Gen 5): a move of the gem's type gets 50% more power, except
; Struggle and Future Sight. The gem is used up once the move hits (UseTypeGem).
	push hl
	push bc
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	res TURNSTATUS_GEM, [hl]
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FUTURE_SIGHT
	jr z, .done
	push hl
	farcall GetUserItem
	pop hl
	ld a, b
	cp HELD_TYPE_GEM
	jr nz, .done
	ld a, c
	cp e
	jr nz, .done
	push hl
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	pop hl
	jr z, .done
	set TURNSTATUS_GEM, [hl]
	call BoostPower
.done
	pop bc
	pop hl
	ret

UseTypeGem:
; The move hits: use up the Type Gem that boosted it (TypeGemBoost). Future
; Sight's delayed hit never uses one (a move that missed may have left the mark).
	ld hl, wPlayerTurnStatus
	call GetUserPairAddr
	bit TURNSTATUS_GEM, [hl]
	ret z
	res TURNSTATUS_GEM, [hl]
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FUTURE_SIGHT
	ret z
	call BufferUserMoveName
	farcall GetUserItem
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	; ConsumeHeldItem takes the item of the mon whose turn it isn't
	call SwitchTurn
	farcall ConsumeHeldItem
	call SwitchTurn
	ld hl, Gen3Text_GemStrengthened
	jmp StdAbilityTextbox

ApplyAteAbility:
; Called before the user's move runs: Chitinize, Galvanize and Aerilate turn
; Normal moves into Bug, Electric and Flying moves. Physical or special follows
; the new type.
	call GetUserAbility
	ld b, BUG
	cp CHITINIZE
	jr z, .got_type
	ld b, ELECTRIC
	cp GALVANIZE
	jr z, .got_type
	ld b, FLYING
	cp AERILATE
	ret nz
.got_type
	call CheckAteConvertibleMove
	ret nz
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVarAddr
	ld [hl], b
	ret

CheckAteConvertibleMove:
; z if the user's move is a Normal move that an -ate ability changes:
; not Struggle, or Hidden Power and Weather Ball, which get their own type.
; Preserves bc and de.
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_HIDDEN_POWER
	jr z, .no
	cp EFFECT_WEATHER_BALL
	jr z, .no
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	ld l, a
	ld a, MOVE_TYPE
	call GetMoveAttribute ; the type in the move data
	cp NORMAL
	ret nz
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	jr z, .no
	xor a
	ret

.no
	or 1
	ret

WeatherDefenseBoost:
; Ice types get 50% more Defense in hail (Gen 9 snow) and Rock types 50% more
; Sp. Def in a sandstorm (Gen 4). e = move type, bc = the opponent's defending
; stat. Preserves de and hl.
	call GetActiveWeather
	push hl
	cp WEATHER_HAIL
	jr z, .hail
	cp WEATHER_SANDSTORM
	jr nz, .done
	; Rock types, against special moves
	ld a, e
	cp SPECIAL
	jr c, .done
	ld a, ROCK
	jr .check_type

.hail
	; Ice types, against physical moves
	ld a, e
	cp SPECIAL
	jr nc, .done
	ld a, ICE
.check_type
	push bc
	ld c, a
	call CheckOpponentType
	pop bc
	jr nz, .done
	ld h, b
	ld l, c
	call HLTimes3Halves
	ld b, h
	ld c, l
.done
	pop hl
	ret

HLTimes3Halves:
	push de
	ld d, h
	ld e, l
	srl d
	rr e
	add hl, de
	pop de
	ret

UserHPAtOrBelowThird:
; carry if the user's HP is at most 1/3 of its max HP (3 * HP <= max HP)
	push hl
	push de
	push bc
	ld hl, wBattleMonHP
	ld de, wBattleMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld hl, wEnemyMonHP
	ld de, wEnemyMonMaxHP
.got_hp
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld h, b
	ld l, c
	add hl, hl
	add hl, bc ; 3 * HP
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	sub l
	ld a, b
	sbc h
	ccf ; carry if max HP >= 3 * HP
	pop bc
	pop de
	pop hl
	ret

UserHPAtOrBelowHalf:
; carry if the user's HP is at most 1/2 of its max HP (2 * HP <= max HP)
	push hl
	push de
	push bc
	ld hl, wBattleMonHP
	ld de, wBattleMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld hl, wEnemyMonHP
	ld de, wEnemyMonMaxHP
.got_hp
	ld a, [hli]
	ld l, [hl]
	ld h, a
	add hl, hl ; 2 * HP
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	sub l
	ld a, b
	sbc h
	ccf ; carry if max HP >= 2 * HP
	pop bc
	pop de
	pop hl
	ret

UserHPAtOrBelowQuarter:
; carry if the user's HP is at most 1/4 of its max HP (4 * HP <= max HP)
	push hl
	push de
	push bc
	ld hl, wBattleMonHP
	ld de, wBattleMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_hp
	ld hl, wEnemyMonHP
	ld de, wEnemyMonMaxHP
.got_hp
	ld a, [hli]
	ld l, [hl]
	ld h, a
	add hl, hl
	add hl, hl ; 4 * HP
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	sub l
	ld a, b
	sbc h
	ccf ; carry if max HP >= 4 * HP
	pop bc
	pop de
	pop hl
	ret

ApplyAccuracyAbilities:
; pokefirered's Cmd_accuracycheck: Compound Eyes x1.3, then Hustle x0.8 for
; physical moves. (Sand Force took Sand Veil's place, so there's no evasion
; boost in a sandstorm.)
	; OHKO moves skip the accuracy modifiers (NO_ACC_CALC_CHECK_LOCK_ON)
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_OHKO
	ret z
	ld hl, wPlayerMoveStruct + MOVE_ACC
	ldh a, [hBattleTurn]
	and a
	jr z, .got_accuracy
	ld hl, wEnemyMoveStruct + MOVE_ACC
.got_accuracy
	call GetUserAbility
	cp COMPOUNDEYES
	ld a, 13
	call z, ScaleAccuracy
	; Wide Lens: x1.1
	push hl
	farcall GetUserItem
	ld a, b
	pop hl
	cp HELD_WIDE_LENS
	ld a, 11
	call z, ScaleAccuracy
	call GetUserAbility
	cp HUSTLE
	ret nz
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp SPECIAL
	ret nc
	ld a, 8
	; fallthrough

ScaleAccuracy:
; [hl] = min($ff, [hl] * a / 10)
	push hl
	ldh [hMultiplier], a
	xor a
	ldh [hMultiplicand + 0], a
	ldh [hMultiplicand + 1], a
	ld a, [hl]
	ldh [hMultiplicand + 2], a
	call Multiply
	ld a, 10
	ldh [hDivisor], a
	ld b, 4
	call Divide
	pop hl
	ldh a, [hQuotient + 2]
	and a
	ldh a, [hQuotient + 3]
	jr z, .no_overflow
	ld a, $ff
.no_overflow
	ld [hl], a
	ret

; Abilities that give the user (the attacker) a status: Synchronize passes one
; back, and Static, Flame Body, Poison Point and Effect Spore react to contact.
; In their messages <TARGET> is the ability holder and <USER> the affected mon.

SynchronizeAbility:
; The user just gave the opponent a status. With Synchronize, the opponent
; passes burn, poison (Toxic as regular poison) or paralysis back.
	call GetOpponentAbility
	cp SYNCHRONIZE
	ret nz
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	and 1 << PSN | 1 << BRN | 1 << PAR
	ret z
	ld b, a
	; fallthrough

InflictStatusOnUser:
; b = SLP_MASK or 1 << PSN/BRN/PAR: the opponent's ability gives it to the user.
; Returns carry if it did. Safeguard and Substitute don't stop this.
	call CheckUserFainted
	ret z
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and a
	ret nz
	ld a, b
	cp 1 << PSN
	jr nz, .not_poison
	ld c, POISON
	call CheckUserType
	ret z
	ld c, STEEL
	call CheckUserType
	ret z
	jr .check_ability

.not_poison
	cp 1 << BRN
	jr nz, .check_ability
	ld c, FIRE
	call CheckUserType
	ret z
.check_ability
	call UserAbilityPreventsStatus
	ret nz

	ld a, b
	cp SLP_MASK
	jr nz, .got_status
	; an uproar keeps the user awake (pokefirered's MOVE_EFFECT_SLEEP)
	push bc
	call UproarKeepsUserAwake
	pop bc
	jr nc, .can_sleep
	and a
	ret

.can_sleep
	call BattleRandom ; asleep for 2-5 turns
	and %11
	add 2
.got_status
	ld c, a
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld [hl], c
	ld a, b
	cp SLP_MASK
	push bc
	call z, CancelUserMultiTurnMove
	call UpdateUserInParty
	call SwitchTurn
	farcall ApplyBrnEffectOnAttack
	farcall ApplyPrzEffectOnSpeed
	call SwitchTurn
	pop bc
	push bc
	ld hl, .StatusAnimsAndTexts
.find_status
	ld a, [hli]
	cp b
	jr z, .found_status
	inc hl
	inc hl
	inc hl
	inc hl
	jr .find_status

.found_status
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	ld a, e
	ld [wFXAnimID], a
	ld a, d
	ld [wFXAnimID + 1], a
	farcall PlayUserBattleAnim
	call RefreshBattleHuds
	pop hl
	call OpponentAbilityTextbox
	; the user's held item may cure it right away
	call SwitchTurn
	farcall UseHeldStatusHealingItem
	call SwitchTurn
	pop bc
	scf
	ret

.StatusAnimsAndTexts:
	db SLP_MASK
	dw ANIM_SLP, AbilityText_MadeSleep
	db 1 << PSN
	dw ANIM_PSN, AbilityText_Poisoned
	db 1 << BRN
	dw ANIM_BRN, AbilityText_Burned
	db 1 << PAR
	dw ANIM_PAR, AbilityText_Paralyzed

; After the user's move (pokefirered's moveend)

RunMoveEndAbilities:
; The opponent's abilities that react to taking damage from the move,
; then both mons' status-curing abilities.
	ld a, [wBattleEnded]
	and a
	ret nz
	call RunOnDamageAbilities
	call MoxieAbility
	call RunStatusCureAbility
	call WhiteHerb
	call SwitchTurn
	call RunStatusCureAbility
	call WhiteHerb
	call SwitchTurn
	jmp MoveEndBerries

RunOnDamageAbilities:
; The opponent's abilities that react to taking damage from the user's move
; (after each hit of a multi-hit move, see RunOnDamageAbilitiesForHit)
	ld hl, wPlayerTurnStatus
	call GetOpponentPairAddr
	bit TURNSTATUS_DAMAGED, [hl]
	ret z
	call AirBalloonPops
	call HitStatBerry
	call GetOpponentAbility
	ld hl, DamagedAbilities
	call BattleJumptable
	; the other abilities need the user to still be up
	call CheckUserFainted
	ret z
	call GetOpponentAbility
	cp CURSED_BODY
	call z, CursedBodyAbility
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	and MOVEFLAG_CONTACT
	ret z
	call GetOpponentAbility
	ld hl, ContactAbilities
	call BattleJumptable
	jmp RockyHelmet

RunOnDamageAbilitiesForHit:
; BattleCommand_EndLoop, before the next hit of a multi-hit move: the target's
; abilities react to this hit (pokefirered's moveendto in BattleScript_MultiHitLoop).
; Returns carry if the loop stops because the user fainted (Rough Skin) or fell
; asleep (Effect Spore). A move called by Sleep Talk goes on.
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and SLP_MASK
	push af
	call RunOnDamageAbilities
	pop bc ; b = the user's sleep counter before this hit
	call CheckUserFainted
	jr z, .stop
	ld a, b
	and a
	ret nz ; it was asleep already
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and SLP_MASK
	ret z
.stop
	scf
	ret

ContactAbilities:
	dbw STATIC,       StaticAbility
	dbw FLAME_BODY,   FlameBodyAbility
	dbw POISON_POINT, PoisonPointAbility
	dbw EFFECT_SPORE, EffectSporeAbility
	dbw CUTE_CHARM,   CuteCharmAbility
	dbw ROUGH_SKIN,   RoughSkinAbility
	dbw -1, -1

StaticAbility:
	ld b, 1 << PAR
	jr ContactStatusAbility

FlameBodyAbility:
	ld b, 1 << BRN
	jr ContactStatusAbility

PoisonPointAbility:
	ld b, 1 << PSN
	; fallthrough

ContactStatusAbility:
; 1/3 chance
	ld a, 3
	call BattleRandomRange
	and a
	ret nz
	jr InflictContactStatus

EffectSporeAbility:
; 10% chance of sleep, poison or paralysis (not through Safety Goggles)
	farcall GetUserItem
	ld a, b
	cp HELD_SAFETY_GOGGLES
	ret z
	call GetUserAbility
	cp OVERCOAT
	ret z
	ld a, 10
	call BattleRandomRange
	and a
	ret nz
	ld a, 3
	call BattleRandomRange
	ld b, SLP_MASK
	and a
	jr z, InflictContactStatus
	ld b, 1 << PSN
	dec a
	jr z, InflictContactStatus
	ld b, 1 << PAR
	; fallthrough

InflictContactStatus:
	call InflictStatusOnUser
	ret nc
	; with Synchronize, the user passes the status back
	call SwitchTurn
	call SynchronizeAbility
	jmp SwitchTurn

CuteCharmAbility:
; 1/3 chance to infatuate the user, if both mons are up and of opposite genders
	call CheckOpponentFainted
	ret z
	ld a, 3
	call BattleRandomRange
	and a
	ret nz
	call GetUserAbility
	cp OBLIVIOUS
	ret z
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVar
	bit SUBSTATUS_IN_LOVE, a
	ret nz
	farcall CheckOppositeGender
	ret c
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	set SUBSTATUS_IN_LOVE, [hl]
	ld hl, AbilityText_Infatuated
	jmp OpponentAbilityTextbox

RoughSkinAbility:
; The user loses 1/16 of its max HP, unless it has Magic Guard
	call CheckUserMagicGuard
	ret z
	farcall GetSixteenthMaxHP
	farcall SubtractHPFromUser
	ld hl, AbilityText_Hurt
	jmp OpponentAbilityTextbox

ColorChangeAbility:
; The opponent takes on the type of the damaging move that hit it
; (as resolved for Hidden Power and Weather Ball), unless it already has it.
	call CheckOpponentFainted
	ret z
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVar
	and a
	ret z
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	ret z
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	ld b, a
	ld hl, wEnemyMonType1
	ldh a, [hBattleTurn]
	and a
	jr z, .got_types
	ld hl, wBattleMonType1
.got_types
	ld a, [hli]
	cp b
	ret z
	ld a, [hld]
	cp b
	ret z
	ld a, b
	ld [hli], a
	ld [hl], a
	ld [wNamedObjectIndex], a
	predef GetTypeName
	ld hl, AbilityText_ColorChange
	jmp OpponentAbilityBannerTextbox

DamagedAbilities:
; these react to the hit even if the user fainted
	dbw COLOR_CHANGE, ColorChangeAbility
	dbw WEAK_ARMOR,   WeakArmorAbility
	dbw SHORT_FUSE,   ShortFuseAbility
	dbw -1, -1

ShortFuseAbility:
; A contact move that hit the opponent raises its Attack by one stage
	call CheckOpponentFainted
	ret z
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	and MOVEFLAG_CONTACT
	ret z
	call SwitchTurn
	ld a, ATTACK
	call AbilityRaisesUserStat
	jmp SwitchTurn

WeakArmorAbility:
; A physical hit lowers the opponent's Defense by one stage and sharply raises
; its Speed (Gen 7)
	call CheckOpponentFainted
	ret z
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp SPECIAL
	ret nc
	call SwitchTurn
	ld a, DEFENSE
	call AbilityLowersUserStat
	ld a, SPEED
	ld b, 2
	call AbilityRaisesUserStatBy
	jmp SwitchTurn

CursedBodyAbility:
; 30% chance to disable the move that hit the opponent for 4 turns, unless the
; user already has a disabled move or the move is Struggle, Future Sight's
; delayed hit, or a move called by another one (not in the user's moveset).
	ld a, 10
	call BattleRandomRange
	cp 3
	ret nc
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FUTURE_SIGHT
	ret z
	ld de, wPlayerDisableCount
	ld hl, wBattleMonMoves
	ldh a, [hBattleTurn]
	and a
	jr z, .got_moves
	ld de, wEnemyDisableCount
	ld hl, wEnemyMonMoves
.got_moves
	ld a, [de]
	and a
	ret nz
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	ld b, a
	push hl
	call GetMoveIndexFromID
	cphl16 STRUGGLE
	pop hl
	ret z
	ld c, 0
.find_move
	ld a, [hli]
	cp b
	jr z, .found_move
	inc c
	ld a, c
	cp NUM_MOVES
	jr c, .find_move
	ret

.found_move
	; the move needs PP left
	ld hl, wBattleMonPP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_pp
	ld hl, wEnemyMonPP
.got_pp
	push bc
	ld b, 0
	add hl, bc
	pop bc
	ld a, [hl]
	and PP_MASK
	ret z
	; the disable count holds the move's slot + 1 and the turns left
	ld a, c
	inc a
	swap a
	or 4
	ld [de], a
	ld hl, wDisabledMove
	ldh a, [hBattleTurn]
	and a
	jr z, .got_disabled_move
	inc hl
.got_disabled_move
	ld [hl], b
	ld hl, AbilityText_DisabledBy
	call BufferUserMoveName
	jmp OpponentAbilityTextbox

; CuredStatusNames indexes
	const_def
	const CURED_SLEEP
	const CURED_POISON
	const CURED_BURN
	const CURED_ICE
	const CURED_PARALYSIS
	const CURED_CONFUSION
	const CURED_LOVE

RunStatusCureAbility:
; The user's ability cures a status it is immune to (pokefirered's
; ABILITYEFFECT_IMMUNITY), e.g. after Trace or Skill Swap gave it the ability.
	call CheckUserFainted
	ret z
	call GetUserAbility
	ld hl, StatusCureAbilities
	jmp BattleJumptable

StatusCureAbilities:
	dbw INSOMNIA,     CureSleepAbility
	dbw VITAL_SPIRIT, CureSleepAbility
	dbw IMMUNITY,     CurePoisonAbility
	dbw WATER_VEIL,   CureBurnAbility
	dbw MAGMA_ARMOR,  CureFreezeAbility
	dbw LIMBER,       CureParalysisAbility
	dbw OWN_TEMPO,    CureConfusionAbility
	dbw OBLIVIOUS,    CureInfatuationAbility
	dbw -1, -1

CureSleepAbility:
	lb bc, SLP_MASK, CURED_SLEEP
	jr CureStatusAbility

CurePoisonAbility:
	lb bc, 1 << PSN, CURED_POISON
	jr CureStatusAbility

CureBurnAbility:
	lb bc, 1 << BRN, CURED_BURN
	jr CureStatusAbility

CureFreezeAbility:
	lb bc, 1 << FRZ, CURED_ICE
	jr CureStatusAbility

CureParalysisAbility:
	lb bc, 1 << PAR, CURED_PARALYSIS
	; fallthrough

CureStatusAbility:
; b = the status, c = its name for the message
	ld a, BATTLE_VARS_STATUS
	call GetBattleVarAddr
	ld a, [hl]
	and b
	ret z
	xor a
	ld [hl], a
	ld a, BATTLE_VARS_SUBSTATUS5
	call GetBattleVarAddr
	res SUBSTATUS_TOXIC, [hl]
	; Nightmare damage doesn't check that the mon is still asleep
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	res SUBSTATUS_NIGHTMARE, [hl]
	push bc
	call UpdateUserInParty
	call RecalcUserStats ; undo burn's Attack drop and paralysis' Speed drop
	call RefreshBattleHuds
	pop bc
	jr PrintCuredProblem

CureConfusionAbility:
	ld a, BATTLE_VARS_SUBSTATUS3
	call GetBattleVarAddr
	bit SUBSTATUS_CONFUSED, [hl]
	ret z
	res SUBSTATUS_CONFUSED, [hl]
	ld c, CURED_CONFUSION
	jr PrintCuredProblem

CureInfatuationAbility:
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	bit SUBSTATUS_IN_LOVE, [hl]
	ret z
	res SUBSTATUS_IN_LOVE, [hl]
	ld c, CURED_LOVE
	; fallthrough

PrintCuredProblem:
; "<USER>'s <ability> cured its <status c> problem!"
	ld a, c
	ld hl, CuredStatusNames
	call GetNthString
	ld d, h
	ld e, l
	ld hl, wStringBuffer2
	call CopyName2
	ld hl, AbilityText_CuredProblem
	jmp UserAbilityTextbox

CuredStatusNames:
; pokefirered's gStatusConditionString_*
	db "sleep@"
	db "poison@"
	db "burn@"
	db "ice@"
	db "paralysis@"
	db "confusion@"
	db "love@"

CheckDisobedientNap:
; pokefirered's IsMonDisobedient: a disobedient mon can't take a nap if it has a
; status, Insomnia or Vital Spirit, or during an uproar. Returns carry then.
	ld a, BATTLE_VARS_STATUS
	call GetBattleVar
	and a
	jr nz, .cant_nap
	ld b, SLP_MASK
	call UserAbilityPreventsStatus
	jr nz, .cant_nap
	ld a, [wPlayerUproarCount]
	ld b, a
	ld a, [wEnemyUproarCount]
	or b
	ret z
.cant_nap
	scf
	ret

PerishSongSoundproofText:
; pokefirered's BattleScript_PerishSongLoop: each mon with Soundproof says it
; blocks Perish Song, the player's mon first
	call BufferUserMoveName
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy_used_it
	call PrintUserSoundproof
	jr PrintOpponentSoundproof

.enemy_used_it
	call PrintOpponentSoundproof
	jr PrintUserSoundproof

HealBellSoundproofText:
; pokefirered's BattleScript_EffectHealBell: a user with Soundproof says it
; blocks Heal Bell
	call BufferUserMoveName
	; fallthrough

PrintUserSoundproof:
; wStringBuffer2 = the move name
	call GetUserAbility
	cp SOUNDPROOF
	ret nz
	call SwitchTurn
	call PrintOpponentSoundproof
	jmp SwitchTurn

PrintOpponentSoundproof:
; wStringBuffer2 = the move name
	call GetOpponentAbility
	cp SOUNDPROOF
	ret nz
	ld hl, AbilityText_BlocksMove
	jmp OpponentAbilityTextbox

AICheckAbilityNullifies:
; AI_Basic: nz if the player's ability makes the enemy's move in wEnemyMoveStruct
; useless (pokefirered's AI_CheckBadMove), or its Air Balloon or Safety Goggles
	call AIItemNullifies
	ret nz
	; Overcoat blocks powder moves
	ld a, [wPlayerAbility]
	cp OVERCOAT
	jr nz, .not_overcoat
	ld a, [wEnemyMoveStruct + MOVE_ANIM]
	call GetMoveFlags
	and MOVEFLAG_POWDER
	ret nz
.not_overcoat
	call AIAbilityStopsEffect
	ret nz
	ld a, [wPlayerAbility]
	cp SOUNDPROOF
	jr nz, AIAbilityTakesMoveType
	ld a, [wEnemyMoveStruct + MOVE_ANIM]
	call GetMoveFlags
	and MOVEFLAG_SOUND
	ret

AIAbilityTakesMoveType:
; nz if the player's ability takes the enemy's move in wEnemyMoveStruct by its
; type (Flash Fire, Volt Absorb, Levitate, Wonder Guard...)
	ld a, [wPlayerAbility]
	ld b, a
	ld a, [wEnemyMoveStruct + MOVE_TYPE]
	ld c, a
	ld a, b
	cp FLASH_FIRE
	jr nz, .any_move
	; Flash Fire doesn't work while frozen
	ld a, [wBattleMonStatus]
	bit FRZ, a
	jr nz, .no
.any_move
	; these abilities take any move of their type that's aimed at them
	; (moves aimed at the user or the field never reach checkhit)
	ld a, [wEnemyMoveStruct + MOVE_ANIM]
	call GetMoveFlags
	and MOVEFLAG_PRESSURE
	jr z, .damaging_moves
	ld hl, .AnyMoveTypeAbilities
	call .CheckTypeAbility
	ret nz
.damaging_moves
	ld a, [wEnemyMoveStruct + MOVE_POWER]
	and a
	ret z
	ld a, b
	cp WONDER_GUARD
	jr z, .wonder_guard
	ld hl, .TypeAbilities
	; fallthrough

.CheckTypeAbility:
; nz if the table at hl pairs ability b with type c
	ld a, [hli]
	and a
	ret z
	cp b
	ld a, [hli]
	jr nz, .CheckTypeAbility
	cp c
	jr nz, .no
.yes
	or 1
	ret

.no
	xor a
	ret

.wonder_guard
	call SetEnemyTurn
	farcall BattleCheckTypeMatchup
	ld a, [wTypeMatchup]
	cp EFFECTIVE + 1
	jr c, .yes
	jr .no

.AnyMoveTypeAbilities:
	db FLASH_FIRE,  FIRE
	db SAP_SIPPER,  GRASS
	db STORM_DRAIN, WATER
	db HELIOTROPE,  FIRE
	db LIGHTNINGROD, ELECTRIC
	db EARTH_EATER,  GROUND
	db NO_ABILITY

.TypeAbilities:
; damaging moves only
	db VOLT_ABSORB,  ELECTRIC
	db WATER_ABSORB, WATER
	db LEVITATE,     GROUND
	db NO_ABILITY

AIAbilityStopsEffect:
; nz if the player's ability makes the enemy's move effect fail (pokefirered's
; AI_CBM_Sleep, AI_CBM_Paralyze, AI_CBM_AttackDown, AI_CBM_Roar, etc.)
	ld a, [wEnemyMoveStruct + MOVE_EFFECT]
	ld c, a
	ld a, [wPlayerAbility]
	ld b, a
	; Clear Body and White Smoke stop every stat-lowering status move, and
	; Defiant and Competitive turn them against the AI
	cp CLEAR_BODY
	jr z, .stat_down
	cp WHITE_SMOKE
	jr z, .stat_down
	cp DEFIANT
	jr z, .stat_down
	cp COMPETITIVE
	jr nz, .effect_table
.stat_down
	ld a, c
	cp EFFECT_TICKLE
	jr z, .stops_it
	cp EFFECT_ATTACK_DOWN
	jr c, .effect_table
	cp EFFECT_EVASION_DOWN + 1
	jr c, .stops_it
	cp EFFECT_ATTACK_DOWN_2
	jr c, .effect_table
	cp EFFECT_EVASION_DOWN_2 + 1
	jr c, .stops_it
.effect_table
	ld hl, .EffectAbilities
.loop
	ld a, [hli]
	cp -1
	ret z
	cp c
	ld a, [hli]
	jr nz, .loop
	cp b
	jr nz, .loop
.stops_it
	or 1
	ret

.EffectAbilities:
	db EFFECT_SLEEP,           INSOMNIA
	db EFFECT_SLEEP,           VITAL_SPIRIT
	db EFFECT_YAWN,            INSOMNIA
	db EFFECT_YAWN,            VITAL_SPIRIT
	db EFFECT_PARALYZE,        LIMBER
	db EFFECT_POISON,          IMMUNITY
	db EFFECT_TOXIC,           IMMUNITY
	db EFFECT_WILL_O_WISP,     WATER_VEIL
	db EFFECT_CONFUSE,         OWN_TEMPO
	db EFFECT_SWAGGER,         OWN_TEMPO
	db EFFECT_ATTRACT,         OBLIVIOUS
	db EFFECT_ATTACK_DOWN,     HYPER_CUTTER
	db EFFECT_ATTACK_DOWN_2,   HYPER_CUTTER
	db EFFECT_ACCURACY_DOWN,   KEEN_EYE
	db EFFECT_ACCURACY_DOWN_2, KEEN_EYE
	db EFFECT_FORCE_SWITCH,    SUCTION_CUPS
	db EFFECT_OHKO,            STURDY
	db EFFECT_SELFDESTRUCT,    DAMP
	db EFFECT_LEECH_SEED,      MAGIC_GUARD
	; (not Knock Off vs Sticky Hold: the hit still does damage)
	db -1

FlashFireAbsorbsMove:
; z if the opponent's Flash Fire absorbs the user's move: any Fire move, unless
; the holder is frozen. Will-O-Wisp fails against a status, a substitute or a
; Fire type before its accuracy check (where pokefirered activates Flash Fire).
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp FIRE
	ret nz
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	ld c, a
	bit FRZ, a
	jr nz, .no
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVar
	and a
	jr nz, .yes
	ld a, c
	and a
	ret nz
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	ret nz
	ld c, FIRE
	call CheckOpponentType
	jr z, .no
.yes
	xor a
	ret

.no
	or 1
	ret

CheckUserType:
; z if the user has type c
	ld hl, wBattleMonType1
	ldh a, [hBattleTurn]
	and a
	jr z, .got_types
	ld hl, wEnemyMonType1
.got_types
	ld a, [hli]
	cp c
	ret z
	ld a, [hl]
	cp c
	ret

CheckOpponentType:
; z if the opponent has type c
	call SwitchTurn
	call CheckUserType
	push af
	call SwitchTurn
	pop af
	ret

; Gen 4+ abilities

MoveGroupAbilities:
; Iron Fist (punching moves), Striker (kicking moves), Sharpness (slicing
; moves), Strong Jaw (biting moves) and Tough Claws (contact moves): x1.3
; power. Analytic: x1.3 power when the foe already moved this turn. d = power.
	push hl
	push bc
	call GetUserAbility
	cp IRON_FIST
	ld b, MOVEFLAG_PUNCH
	jr z, .move_flag
	cp TOUGH_CLAWS
	ld b, MOVEFLAG_CONTACT
	jr z, .move_flag
	cp ANALYTIC
	jr z, .analytic
	cp STRIKER
	ld hl, KickingMoves
	jr z, .check_list
	cp SHARPNESS
	ld hl, SlicingMoves
	jr z, .check_list
	cp STRONG_JAW
	ld hl, BitingMoves
	jr nz, .done
.check_list
	call CheckUserMoveInList
	jr nc, .done
	jr .boost

.analytic
	; nz if the foe went first (CheckOpponentWentFirst)
	ld a, [wEnemyGoesFirst]
	ld b, a
	ldh a, [hBattleTurn]
	xor b
	jr z, .done
	jr .boost

.move_flag
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	and b
	jr z, .done
.boost
	ld a, 26 ; x1.3
	call ScalePower
.done
	pop bc
	pop hl
	ret

CheckUserMoveInList:
; carry if the user's move is in the list of move indexes at hl (dw ..., -1).
; Preserves de.
	push de
	push hl
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveIndexFromID
	ld b, h
	ld c, l
	pop hl
	ld de, 2
	call IsInWordArray
	pop de
	ret

KickingMoves:
	dw DOUBLE_KICK
	dw MEGA_KICK
	dw JUMP_KICK
	dw ROLLING_KICK
	dw HI_JUMP_KICK
	dw LOW_KICK
	dw TRIPLE_KICK
	dw BLAZE_KICK
	dw -1

SlicingMoves:
; pokemon Scarlet/Violet's slicing moves
	dw CUT
	dw RAZOR_LEAF
	dw SLASH
	dw FURY_CUTTER
	dw AIR_CUTTER
	dw AERIAL_ACE
	dw LEAF_BLADE
	dw NIGHT_SLASH
	dw X_SCISSOR
	dw -1

BitingMoves:
	dw BITE
	dw HYPER_FANG
	dw CRUNCH
	dw POISON_FANG
	dw -1

MoxieAbility:
; Moxie: the user's move knocked out the opponent, so its Attack goes up
	call GetUserAbility
	cp MOXIE
	ret nz
	call CheckUserFainted
	ret z
	call CheckOpponentFainted
	ret nz
	ld hl, wPlayerTurnStatus
	call GetOpponentPairAddr
	bit TURNSTATUS_DAMAGED, [hl]
	ret z
	ld a, ATTACK
	jmp AbilityRaisesUserStat

OvercoatAbility:
; Overcoat (Gen 6): powder moves don't affect it. Returns like
; CheckAbsorbingAbilities.
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	and MOVEFLAG_POWDER
	jmp z, NotNullified
	ld hl, AbilityText_BlocksMove
	jmp NullifiedWithMoveName

CheckOpponentFullHP:
; z if the opponent's HP is full
	call SwitchTurn
	call CheckUserFullHP
	push af
	call SwitchTurn
	pop af
	ret

; Held items (Gen 4+)

ConsumeUserItem:
; Use up the user's held item (ConsumeHeldItem takes the item of the mon whose
; turn it isn't)
	call SwitchTurn
	farcall ConsumeHeldItem
	jmp SwitchTurn

UseResistBerry:
; The move hits: use up the opponent's resist berry that halved its damage
; (BattleCommand_Stab). Future Sight's delayed hit never uses one (a move that
; missed may have left the mark).
	ld hl, wPlayerGen3Status
	call GetUserPairAddr
	bit GEN3STATUS_RESIST_BERRY, [hl]
	ret z
	res GEN3STATUS_RESIST_BERRY, [hl]
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	cp EFFECT_FUTURE_SIGHT
	ret z
	farcall GetOpponentItem
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	farcall ConsumeHeldItem ; the opponent's item
	ld hl, Gen3Text_ResistBerryWeakened
	jmp StdAbilityTextbox

HitStatBerry:
; Kee Berry / Marag Berry (Gen 6): a physical / special hit raises the
; opponent's Defense / Sp. Def by one stage, then the berry is used up
	call CheckOpponentFainted
	ret z
	farcall GetOpponentItem
	ld a, b
	cp HELD_HIT_STAT_BERRY
	ret nz
	ld a, BATTLE_VARS_MOVE_TYPE
	call GetBattleVar
	cp SPECIAL
	sbc a
	and DEFENSE - SP_DEFENSE
	add SP_DEFENSE ; DEFENSE if physical (carry), else SP_DEFENSE
	cp c
	ret nz
	call SwitchTurn
	ld a, c ; SwitchTurn clobbered the stat in a
	ld b, 1
	call ItemRaisesUserStatBy
	call nz, ConsumeUserItem
	jmp SwitchTurn

MoveEndBerries:
; After a move, both mons' HP berries and pinch berries (Gen 3)
	call .Berries
	call SwitchTurn
	call .Berries
	jmp SwitchTurn

.Berries:
	call CheckUserFainted
	ret z
	; HandleHPHealingItem checks the opponent's berry
	call SwitchTurn
	farcall HandleHPHealingItem
	call SwitchTurn
	; fallthrough

PinchBerry:
; Gen 3 pinch berries, at 1/4 of the user's max HP or less: its Liechi, Ganlon,
; Salac, Petaya or Apicot Berry raises one stat by one stage, its Starf Berry a
; random one by two. The berry is used up only if a stat went up.
	call CheckUserFainted
	ret z
	call UserHPAtOrBelowQuarter
	ret nc
	farcall GetUserItem
	ld a, b
	cp HELD_RANDOM_STAT_UP
	jr z, .starf
	assert HELD_SP_DEFENSE_UP - HELD_ATTACK_UP == SP_DEFENSE - ATTACK
	assert ATTACK == 0
	sub HELD_ATTACK_UP
	ret c
	cp SP_DEFENSE + 1
	ret nc
	ld b, 1
.raise
	call ItemRaisesUserStatBy
	ret z
	jmp ConsumeUserItem

.starf
	; a random one of Attack ... Sp. Def that can still go up
	ld hl, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_levels
	ld hl, wEnemyStatLevels
.got_levels
	ld b, SP_DEFENSE + 1
.find_raisable
	ld a, [hli]
	cp MAX_STAT_LEVEL
	jr c, .pick_stat
	dec b
	jr nz, .find_raisable
	ret

.pick_stat
	ld a, SP_DEFENSE + 1
	call BattleRandomRange
	call GetUserStatLevelAddr ; c = the stat
	ld a, [hl]
	cp MAX_STAT_LEVEL
	jr nc, .pick_stat
	ld a, c
	ld b, 2
	jr .raise

HandleEndTurnPinchBerries:
; End of turn: the player's pinch berry, then the enemy's (the other way around
; for the external clock in link battles)
	ldh a, [hSerialConnectionStatus]
	cp USING_EXTERNAL_CLOCK
	jr z, .enemy_first
	call SetPlayerTurn
	call PinchBerry
	call SetEnemyTurn
	jr PinchBerry

.enemy_first
	call SetEnemyTurn
	call PinchBerry
	call SetPlayerTurn
	jr PinchBerry

ShellBellHeal:
; The user restores bc HP with its Shell Bell
	call CheckUserFainted
	ret z
	push bc
	call CheckUserFullHP
	pop bc
	ret z
	call SwitchTurn
	farcall RestoreHP
	call SwitchTurn
	call UpdateUserInParty
	call RefreshBattleHuds
	farcall GetUserItem
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, Gen3Text_RestoredHPWithItem
	jmp StdAbilityTextbox

CheckFocusSash:
; Focus Sash (Gen 4): carry if the opponent holds one at full HP with no
; substitute, so the user's hit leaves it with at least 1 HP
	farcall GetOpponentItem
	ld a, b
	cp HELD_FOCUS_SASH
	jr nz, .no
	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_SUBSTITUTE, a
	jr nz, .no
	call CheckOpponentFullHP
	jr nz, .no
	scf
	ret

.no
	and a
	ret

WhiteHerb:
; The user's White Herb restores its lowered stats (Gen 3), then it's used up
	call CheckUserFainted
	ret z
	farcall GetUserItem
	ld a, b
	cp HELD_WHITE_HERB
	ret nz
	push hl
	ld hl, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_levels
	ld hl, wEnemyStatLevels
.got_levels
	lb bc, EVASION + 1, 0 ; Attack through evasion; c = stats restored
.loop
	ld a, [hl]
	cp BASE_STAT_LEVEL
	jr nc, .next
	ld [hl], BASE_STAT_LEVEL
	inc c
.next
	inc hl
	dec b
	jr nz, .loop
	pop hl
	ld a, c
	and a
	ret z
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	call RecalcUserStats
	; ConsumeHeldItem takes the item of the mon whose turn it isn't
	call SwitchTurn
	farcall ConsumeHeldItem
	call SwitchTurn
	ld hl, Gen3Text_ItemRestoredStats
	jmp StdAbilityTextbox

WeatherRockDuration:
; a = how long weather b started by a move lasts: 5 turns, or 8 with the
; matching rock (Damp Rock, Heat Rock, Smooth Rock or Icy Rock)
	push bc
	push hl
	push bc
	farcall GetUserItem
	pop hl ; h = the weather
	ld a, b
	cp HELD_WEATHER_ROCK
	jr nz, .no_rock
	ld a, c
	cp h
.no_rock
	; z = the user holds the matching rock
	ld a, 5
	jr nz, .done
	ld a, 8
.done
	pop hl
	pop bc
	ret


ItemPowerBoost:
; Muscle Band (physical moves) and Wise Glasses (special moves): 10% more
; power; Boxing Gloves: punching moves get 20% more. d = power, e = type.
	push hl
	push bc
	farcall GetUserItem
	ld a, b
	cp HELD_MUSCLE_BAND
	jr z, .muscle_band
	cp HELD_WISE_GLASSES
	jr z, .wise_glasses
	cp HELD_PUNCH_BOOST
	jr nz, .done
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	and MOVEFLAG_PUNCH
	jr z, .done
	ld a, 24 ; x1.2
	jr .scale

.muscle_band
	ld a, e
	cp SPECIAL
	jr nc, .done
	jr .ten_percent

.wise_glasses
	ld a, e
	cp SPECIAL
	jr c, .done
.ten_percent
	ld a, 22 ; x1.1
.scale
	call ScalePower
.done
	pop bc
	pop hl
	ret

BigRootBoostBC:
; Big Root: the user restores 30% more HP from draining moves, Leech Seed and
; Ingrain. bc = the HP. Preserves de and hl.
	push hl
	push de
	push bc
	farcall GetUserItem
	ld a, b
	pop bc
	cp HELD_BIG_ROOT
	jr nz, .done
	xor a
	ldh [hMultiplicand + 0], a
	ld a, b
	ldh [hMultiplicand + 1], a
	ld a, c
	ldh [hMultiplicand + 2], a
	ld a, 13
	ldh [hMultiplier], a
	call Multiply
	ld a, 10
	ldh [hDivisor], a
	ld b, 4
	call Divide
	ldh a, [hQuotient + 2]
	ld b, a
	ldh a, [hQuotient + 3]
	ld c, a
.done
	pop de
	pop hl
	ret

CheckImmunityItems:
; Called once the user's move would hit: the target's Air Balloon makes
; damaging Ground moves miss, and its Safety Goggles block powder moves.
; Returns carry, with wAttackMissed = ATKFAIL_ABILITY, after saying so.
	farcall GetOpponentItem
	ld a, b
	cp HELD_AIR_BALLOON
	jr z, .air_balloon
	cp HELD_SAFETY_GOGGLES
	jr nz, .no
	push hl
	ld a, BATTLE_VARS_MOVE
	call GetBattleVar
	call GetMoveFlags
	pop hl
	and MOVEFLAG_POWDER
	jr z, .no
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, Gen3Text_ProtectedByItem
	call StdAbilityTextbox
	jmp NullifiedQuietly

.air_balloon
	ld b, GROUND
	call CheckDamagingMoveOfTypeB
	jr nz, .no
	ld hl, DoesntAffectText
	call StdBattleTextbox
	jmp NullifiedQuietly

.no
	and a
	ret

AirBalloonPops:
; A damaging move hit the opponent: its Air Balloon pops
	farcall GetOpponentItem
	ld a, b
	cp HELD_AIR_BALLOON
	ret nz
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	farcall ConsumeHeldItem ; the opponent's item
	ld hl, Gen3Text_ItemPopped
	jmp StdAbilityTextbox

AnnounceAirBalloon:
; The mon that entered the field floats with its Air Balloon
	farcall GetUserItem
	ld a, b
	cp HELD_AIR_BALLOON
	ret nz
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, Gen3Text_FloatsWithItem
	jmp StdAbilityTextbox

UserHoldsAirBalloon:
; z if the user holds an Air Balloon. Preserves bc and de.
	push bc
	farcall GetUserItem
	ld a, b
	pop bc
	cp HELD_AIR_BALLOON
	ret

RockyHelmet:
; A contact move hit the opponent: its Rocky Helmet costs the user 1/6 of its
; max HP, unless it has Magic Guard
	call CheckUserFainted
	ret z
	call CheckUserMagicGuard
	ret z
	farcall GetOpponentItem
	ld a, b
	cp HELD_ROCKY_HELMET
	ret nz
	ld a, [hl]
	ld [wNamedObjectIndex], a
	call GetItemName
	call GetUserSixthMaxHP
	farcall SubtractHPFromUser
	ld hl, Gen3Text_HurtByRockyHelmet
	jmp StdAbilityTextbox

GetUserSixthMaxHP:
; bc = 1/6 of the user's max HP (at least 1)
	ld hl, wBattleMonMaxHP
	ldh a, [hBattleTurn]
	and a
	jr z, .got_max_hp
	ld hl, wEnemyMonMaxHP
.got_max_hp
	xor a
	ldh [hDividend + 0], a
	ldh [hDividend + 1], a
	ld a, [hli]
	ldh [hDividend + 2], a
	ld a, [hl]
	ldh [hDividend + 3], a
	ld a, 6
	ldh [hDivisor], a
	ld b, 4
	call Divide
	ldh a, [hQuotient + 2]
	ld b, a
	ldh a, [hQuotient + 3]
	ld c, a
	or b
	ret nz
	inc c
	ret

AIItemNullifies:
; AI_Basic: nz if the player's Air Balloon or Safety Goggles make the enemy's
; move useless
	ld a, [wBattleMonItem]
	ld b, a
	farcall GetItemHeldEffect
	ld a, b
	cp HELD_AIR_BALLOON
	jr z, .air_balloon
	cp HELD_SAFETY_GOGGLES
	jr nz, .no
	ld a, [wEnemyMoveStruct + MOVE_ANIM]
	call GetMoveFlags
	and MOVEFLAG_POWDER
	ret

.air_balloon
	ld a, [wEnemyMoveStruct + MOVE_TYPE]
	cp GROUND
	jr nz, .no
	ld a, [wEnemyMoveStruct + MOVE_POWER]
	and a
	ret

.no
	xor a
	ret

AIBattleCheckTypeMatchup:
; The AI's BattleCheckTypeMatchup for the enemy's move in wEnemyMoveStruct
; (polishedcrystal's CheckTypeMatchup wrapper): wTypeMatchup is also 0 when the
; player's ability (Levitate, Volt Absorb, Flash Fire, Wonder Guard...) or Air
; Balloon takes the move. Preserves bc, de and hl.
	push hl
	push de
	push bc
	call SetEnemyTurn
	farcall BattleCheckTypeMatchup
	call AIAbilityTakesMoveType
	jr nz, .immune
	; Air Balloon (Safety Goggles stopping powder moves isn't about the type)
	ld a, [wBattleMonItem]
	ld b, a
	farcall GetItemHeldEffect
	ld a, b
	cp HELD_AIR_BALLOON
	jr nz, .done
	call AIItemNullifies.air_balloon
	jr z, .done
.immune
	xor a
	ld [wTypeMatchup], a
.done
	jmp PopBCDEHL

INCLUDE "data/text/ability_text.asm"
INCLUDE "data/text/gen3_move_text.asm"
