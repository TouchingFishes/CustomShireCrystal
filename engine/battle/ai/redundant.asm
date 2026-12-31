AI_Redundant:
; Check if move effect c will fail because it's already been used.
; Return z if the move is a good choice.
; Return nz if the move is a bad choice.
	ld a, c
	ld de, 3
	ld hl, .Moves
	call IsInArray
	jmp nc, .NotRedundant
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jp hl

.Moves:
	dbw EFFECT_DREAM_EATER,  .DreamEater
	dbw EFFECT_HEAL,         .Heal
	dbw EFFECT_LIGHT_SCREEN, .LightScreen
	dbw EFFECT_MIST,         .Mist
	dbw EFFECT_FOCUS_ENERGY, .FocusEnergy
	dbw EFFECT_CONFUSE,      .Confuse
	dbw EFFECT_TRANSFORM,    .Transform
	dbw EFFECT_REFLECT,      .Reflect
	dbw EFFECT_SUBSTITUTE,   .Substitute
	dbw EFFECT_LEECH_SEED,   .LeechSeed
	dbw EFFECT_DISABLE,      .Disable
	dbw EFFECT_ENCORE,       .Encore
	dbw EFFECT_SNORE,        .Snore
	dbw EFFECT_SLEEP_TALK,   .SleepTalk
	dbw EFFECT_MEAN_LOOK,    .MeanLook
	dbw EFFECT_NIGHTMARE,    .Nightmare
	dbw EFFECT_SPIKES,       .Spikes
	dbw EFFECT_FORESIGHT,    .Foresight
	dbw EFFECT_PERISH_SONG,  .PerishSong
	dbw EFFECT_SANDSTORM,    .Sandstorm
	dbw EFFECT_ATTRACT,      .Attract
	dbw EFFECT_SAFEGUARD,    .Safeguard
	dbw EFFECT_RAIN_DANCE,   .RainDance
	dbw EFFECT_SUNNY_DAY,    .SunnyDay
	dbw EFFECT_TELEPORT,     .Teleport
	dbw EFFECT_MORNING_SUN,  .MorningSun
	dbw EFFECT_SYNTHESIS,    .Synthesis
	dbw EFFECT_MOONLIGHT,    .Moonlight
	dbw EFFECT_SWAGGER,      .Swagger
	dbw EFFECT_FUTURE_SIGHT, .FutureSight
	; New Effects
	dbw EFFECT_HAIL,         .Hail
	dbw EFFECT_FAKE_OUT,     .FakeOut
	dbw EFFECT_TAUNT,        .Taunt
	dbw EFFECT_YAWN,         .Yawn
	dbw EFFECT_INGRAIN,      .Ingrain
	dbw EFFECT_WISH,         .Wish
	dbw EFFECT_IMPRISON,     .Imprison
	dbw EFFECT_GRUDGE,       .Grudge
	dbw EFFECT_REFRESH,      .Refresh
	dbw EFFECT_STOCKPILE,    .Stockpile
	dbw EFFECT_SPIT_UP,      .SpitUp
	dbw EFFECT_SWALLOW,      .Swallow
	dbw EFFECT_ENDEAVOR,     .Endeavor
	dbw EFFECT_ROLE_PLAY,    .RolePlay
	dbw EFFECT_SKILL_SWAP,   .SkillSwap
	dbw EFFECT_WILL_O_WISP,  .WillOWisp
	db -1

.LightScreen:
	ld a, [wEnemyScreens]
	bit SCREENS_LIGHT_SCREEN, a
	ret

.Mist:
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_MIST, a
	ret

.FocusEnergy:
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_FOCUS_ENERGY, a
	ret

.Confuse:
	ld a, [wPlayerSubStatus3]
	bit SUBSTATUS_CONFUSED, a
	ret nz
	ld a, [wPlayerScreens]
	bit SCREENS_SAFEGUARD, a
	ret

.Transform:
	ld a, [wEnemySubStatus5]
	bit SUBSTATUS_TRANSFORMED, a
	ret

.Reflect:
	ld a, [wEnemyScreens]
	bit SCREENS_REFLECT, a
	ret

.Substitute:
	ld a, [wEnemySubStatus4]
	bit SUBSTATUS_SUBSTITUTE, a
	ret

.LeechSeed:
	ld a, [wPlayerSubStatus4]
	bit SUBSTATUS_LEECH_SEED, a
	ret

.Disable:
	ld a, [wPlayerDisableCount]
	and a
	ret

.Encore:
	ld a, [wPlayerSubStatus5]
	bit SUBSTATUS_ENCORED, a
	ret

.Snore:
.SleepTalk:
	ld a, [wEnemyMonStatus]
	and SLP_MASK
	jr z, .Redundant
	jr .NotRedundant

.MeanLook:
	ld a, [wEnemySubStatus5]
	bit SUBSTATUS_CANT_RUN, a
	ret

.Nightmare:
	ld a, [wBattleMonStatus]
	and a
	jr z, .Redundant
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_NIGHTMARE, a
	ret

.Spikes:
	ld a, [wPlayerScreens]
	bit SCREENS_SPIKES, a
	ret

.Foresight:
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_IDENTIFIED, a
	ret

.PerishSong:
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_PERISH, a
	ret

.Sandstorm:
	ld a, [wBattleWeather]
	cp WEATHER_SANDSTORM
	jr z, .Redundant
	jr .NotRedundant

.Attract:
	farcall CheckOppositeGender
	jr c, .Redundant
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_IN_LOVE, a
	ret

.Safeguard:
	ld a, [wEnemyScreens]
	bit SCREENS_SAFEGUARD, a
	ret

.RainDance:
	ld a, [wBattleWeather]
	cp WEATHER_RAIN
	jr z, .Redundant
	jr .NotRedundant

.SunnyDay:
	ld a, [wBattleWeather]
	cp WEATHER_SUN
	jr z, .Redundant
	jr .NotRedundant

.DreamEater:
	ld a, [wBattleMonStatus]
	and SLP_MASK
	jr z, .Redundant
	jr .NotRedundant

.Swagger:
	ld a, [wPlayerSubStatus3]
	bit SUBSTATUS_CONFUSED, a
	ret

.FutureSight:
	ld a, [wEnemyFutureSightCount]
	and a
	ret

.Hail:
	ld a, [wBattleWeather]
	cp WEATHER_HAIL
	jr z, .Redundant
	jr .NotRedundant

.Heal:
.MorningSun:
.Synthesis:
.Moonlight:
	farcall AICheckEnemyMaxHP
	jr nc, .NotRedundant

.Teleport:
.Redundant:
	ld a, 1
	and a
	ret

.NotRedundant:
	xor a
	ret

; Gen 3 effects (too far from .Redundant and .NotRedundant, so they have
; their own copies in the middle)

.FakeOut:
	ld a, [wEnemyFirstTurn]
	and a
	jr z, .redundant
	jr .not_redundant

.Taunt:
	ld a, [wPlayerTauntCount]
	and a
	ret

.Yawn:
	ld a, [wPlayerYawnCount]
	and a
	ret nz
	ld a, [wPlayerScreens]
	bit SCREENS_SAFEGUARD, a
	ret

.Ingrain:
	ld a, [wEnemyGen3Status]
	bit GEN3STATUS_INGRAIN, a
	ret

.Imprison:
	ld a, [wEnemyGen3Status]
	bit GEN3STATUS_IMPRISON, a
	ret

.Grudge:
	ld a, [wEnemyGen3Status]
	bit GEN3STATUS_GRUDGE, a
	ret

.Refresh:
	ld a, [wEnemyMonStatus]
	and 1 << PSN | 1 << BRN | 1 << PAR
	jr z, .redundant
	jr .not_redundant

.Stockpile:
	ld a, [wEnemyStockpileCount]
	cp 3
	jr nc, .redundant
	jr .not_redundant

.SpitUp:
	ld a, [wEnemyStockpileCount]
	and a
	jr z, .redundant
	jr .not_redundant

.Endeavor:
	; fails unless the player has more HP (carry if the enemy has less)
	ld a, [wBattleMonHP + 1]
	ld b, a
	ld a, [wEnemyMonHP + 1]
	sub b
	ld a, [wBattleMonHP]
	ld b, a
	ld a, [wEnemyMonHP]
	sbc b
	jr nc, .redundant
	jr .not_redundant

.redundant_if_max_hp
	farcall AICheckEnemyMaxHP
	jr nc, .not_redundant
.redundant
	ld a, 1
	and a
	ret

.not_redundant
	xor a
	ret

.RolePlay:
	ld a, [wEnemyAbility]
	farcall CheckFormChangeAbility
	jr z, .redundant
	ld a, [wPlayerAbility]
	and a
	jr z, .redundant
	farcall CheckUncopyableAbility
	jr z, .redundant
	ld b, a
	ld a, [wEnemyAbility]
	cp b
	jr z, .redundant
	jr .not_redundant

.SkillSwap:
	ld a, [wPlayerAbility]
	farcall CheckUncopyableAbility
	jr z, .redundant
	ld b, a
	ld a, [wEnemyAbility]
	farcall CheckUncopyableAbility
	jr z, .redundant
	cp b
	jr z, .redundant
	jr .not_redundant

.Wish:
	ld a, [wEnemyWishCount]
	and a
	jr nz, .redundant
	jr .redundant_if_max_hp

.Swallow:
	ld a, [wEnemyStockpileCount]
	and a
	jr z, .redundant
	jr .redundant_if_max_hp

.WillOWisp:
	; pokefirered's AI_CBM_WillOWisp avoids targets that resist Fire
	call SetEnemyTurn
	farcall BattleCheckTypeMatchup
	ld a, [wTypeMatchup]
	cp EFFECTIVE
	jr c, .redundant
	jr .not_redundant
