; Gen 3 move flags (see MOVEFLAG_* in constants/move_constants.asm).
; Gen 1-3 moves follow pokefirered .flags/.target (src/data/battle_moves.h);
; sound moves follow sSoundMovesTable (src/battle_util.c).

MoveFlags::
; entries correspond to constants/move_constants.asm
	indirect_table 1, 1
	indirect_entries GEN1_MOVES, MoveFlagsGen1
	indirect_entries GEN2_MOVES, MoveFlagsGen2
	indirect_entries GEN3_MOVES, MoveFlagsGen3
	indirect_table_end

MoveFlagsGen1:
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; POUND
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; KARATE_CHOP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DOUBLESLAP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; COMET_PUNCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; MEGA_PUNCH
	db MOVEFLAG_PRESSURE                                                      ; PAY_DAY
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; FIRE_PUNCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; ICE_PUNCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; THUNDERPUNCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SCRATCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; VICEGRIP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; GUILLOTINE
	db MOVEFLAG_PRESSURE                                                      ; RAZOR_WIND
	db MOVEFLAG_SNATCH                                                        ; SWORDS_DANCE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; CUT
	db MOVEFLAG_PRESSURE                                                      ; GUST
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; WING_ATTACK
	db MOVEFLAG_PRESSURE                                                      ; WHIRLWIND
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FLY
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; BIND
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SLAM
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; VINE_WHIP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; STOMP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DOUBLE_KICK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; MEGA_KICK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; JUMP_KICK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ROLLING_KICK
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; SAND_ATTACK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; HEADBUTT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; HORN_ATTACK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FURY_ATTACK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; HORN_DRILL
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; TACKLE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; BODY_SLAM
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; WRAP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; TAKE_DOWN
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; THRASH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DOUBLE_EDGE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; TAIL_WHIP
	db MOVEFLAG_PRESSURE                                                      ; POISON_STING
	db MOVEFLAG_PRESSURE                                                      ; TWINEEDLE
	db MOVEFLAG_PRESSURE                                                      ; PIN_MISSILE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; LEER
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; BITE
	db MOVEFLAG_SOUND | MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE               ; GROWL
	db MOVEFLAG_SOUND | MOVEFLAG_PRESSURE                                     ; ROAR
	db MOVEFLAG_SOUND | MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE               ; SING
	db MOVEFLAG_SOUND | MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE               ; SUPERSONIC
	db MOVEFLAG_PRESSURE                                                      ; SONICBOOM
	db MOVEFLAG_PRESSURE                                                      ; DISABLE
	db MOVEFLAG_PRESSURE                                                      ; ACID
	db MOVEFLAG_PRESSURE                                                      ; EMBER
	db MOVEFLAG_PRESSURE                                                      ; FLAMETHROWER
	db MOVEFLAG_SNATCH                                                        ; MIST
	db MOVEFLAG_PRESSURE                                                      ; WATER_GUN
	db MOVEFLAG_PRESSURE                                                      ; HYDRO_PUMP
	db MOVEFLAG_PRESSURE                                                      ; SURF
	db MOVEFLAG_PRESSURE                                                      ; ICE_BEAM
	db MOVEFLAG_PRESSURE                                                      ; BLIZZARD
	db MOVEFLAG_PRESSURE                                                      ; PSYBEAM
	db MOVEFLAG_PRESSURE                                                      ; BUBBLEBEAM
	db MOVEFLAG_PRESSURE                                                      ; AURORA_BEAM
	db MOVEFLAG_PRESSURE                                                      ; HYPER_BEAM
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; PECK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DRILL_PECK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SUBMISSION
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; LOW_KICK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; COUNTER
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SEISMIC_TOSS
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; STRENGTH
	db MOVEFLAG_PRESSURE                                                      ; ABSORB
	db MOVEFLAG_PRESSURE                                                      ; MEGA_DRAIN
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; LEECH_SEED
	db MOVEFLAG_SNATCH                                                        ; GROWTH
	db MOVEFLAG_PRESSURE                                                      ; RAZOR_LEAF
	db MOVEFLAG_PRESSURE                                                      ; SOLARBEAM
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE | MOVEFLAG_POWDER              ; POISONPOWDER
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE | MOVEFLAG_POWDER              ; STUN_SPORE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE | MOVEFLAG_POWDER              ; SLEEP_POWDER
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; PETAL_DANCE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; STRING_SHOT
	db MOVEFLAG_PRESSURE                                                      ; DRAGON_RAGE
	db MOVEFLAG_PRESSURE                                                      ; FIRE_SPIN
	db MOVEFLAG_PRESSURE                                                      ; THUNDERSHOCK
	db MOVEFLAG_PRESSURE                                                      ; THUNDERBOLT
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; THUNDER_WAVE
	db MOVEFLAG_PRESSURE                                                      ; THUNDER
	db MOVEFLAG_PRESSURE                                                      ; ROCK_THROW
	db MOVEFLAG_PRESSURE                                                      ; EARTHQUAKE
	db MOVEFLAG_PRESSURE                                                      ; FISSURE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DIG
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; TOXIC
	db MOVEFLAG_PRESSURE                                                      ; CONFUSION
	db MOVEFLAG_PRESSURE                                                      ; PSYCHIC_M
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; HYPNOSIS
	db MOVEFLAG_SNATCH                                                        ; MEDITATE
	db MOVEFLAG_SNATCH                                                        ; AGILITY
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; QUICK_ATTACK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; RAGE
	db 0                                                                      ; TELEPORT
	db MOVEFLAG_PRESSURE                                                      ; NIGHT_SHADE
	db MOVEFLAG_PRESSURE                                                      ; MIMIC
	db MOVEFLAG_SOUND | MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE               ; SCREECH
	db MOVEFLAG_SNATCH                                                        ; DOUBLE_TEAM
	db MOVEFLAG_SNATCH                                                        ; RECOVER
	db MOVEFLAG_SNATCH                                                        ; HARDEN
	db MOVEFLAG_SNATCH                                                        ; MINIMIZE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; SMOKESCREEN
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; CONFUSE_RAY
	db MOVEFLAG_SNATCH                                                        ; WITHDRAW
	db MOVEFLAG_SNATCH                                                        ; DEFENSE_CURL
	db MOVEFLAG_SNATCH                                                        ; BARRIER
	db MOVEFLAG_SNATCH                                                        ; LIGHT_SCREEN
	db 0                                                                      ; HAZE
	db MOVEFLAG_SNATCH                                                        ; REFLECT
	db MOVEFLAG_SNATCH                                                        ; FOCUS_ENERGY
	db MOVEFLAG_CONTACT                                                       ; BIDE
	db MOVEFLAG_PRESSURE                                                      ; METRONOME
	db MOVEFLAG_PRESSURE                                                      ; MIRROR_MOVE
	db MOVEFLAG_PRESSURE                                                      ; SELFDESTRUCT
	db MOVEFLAG_PRESSURE                                                      ; EGG_BOMB
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; LICK
	db MOVEFLAG_PRESSURE                                                      ; SMOG
	db MOVEFLAG_PRESSURE                                                      ; SLUDGE
	db MOVEFLAG_PRESSURE                                                      ; BONE_CLUB
	db MOVEFLAG_PRESSURE                                                      ; FIRE_BLAST
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; WATERFALL
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; CLAMP
	db MOVEFLAG_PRESSURE                                                      ; SWIFT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SKULL_BASH
	db MOVEFLAG_PRESSURE                                                      ; SPIKE_CANNON
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; CONSTRICT
	db MOVEFLAG_SNATCH                                                        ; AMNESIA
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; KINESIS
	db MOVEFLAG_SNATCH                                                        ; SOFTBOILED
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; HI_JUMP_KICK
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; GLARE
	db MOVEFLAG_PRESSURE                                                      ; DREAM_EATER
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; POISON_GAS
	db MOVEFLAG_PRESSURE                                                      ; BARRAGE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; LEECH_LIFE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; LOVELY_KISS
	db MOVEFLAG_PRESSURE                                                      ; SKY_ATTACK
	db MOVEFLAG_PRESSURE                                                      ; TRANSFORM
	db MOVEFLAG_PRESSURE                                                      ; BUBBLE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; DIZZY_PUNCH
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE | MOVEFLAG_POWDER              ; SPORE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; FLASH
	db MOVEFLAG_PRESSURE                                                      ; PSYWAVE
	db 0                                                                      ; SPLASH
	db MOVEFLAG_SNATCH                                                        ; ACID_ARMOR
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; CRABHAMMER
	db MOVEFLAG_PRESSURE                                                      ; EXPLOSION
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FURY_SWIPES
	db MOVEFLAG_PRESSURE                                                      ; BONEMERANG
	db MOVEFLAG_SNATCH                                                        ; REST
	db MOVEFLAG_PRESSURE                                                      ; ROCK_SLIDE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; HYPER_FANG
	db MOVEFLAG_SNATCH                                                        ; SHARPEN
	db 0                                                                      ; CONVERSION
	db MOVEFLAG_PRESSURE                                                      ; TRI_ATTACK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SUPER_FANG
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SLASH
	db MOVEFLAG_SNATCH                                                        ; SUBSTITUTE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; STRUGGLE
.IndirectEnd::

MoveFlagsGen2:
	db MOVEFLAG_PRESSURE                                                      ; SKETCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; TRIPLE_KICK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; THIEF
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; SPIDER_WEB
	db MOVEFLAG_PRESSURE                                                      ; MIND_READER
	db MOVEFLAG_PRESSURE                                                      ; NIGHTMARE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FLAME_WHEEL
	db MOVEFLAG_SOUND | MOVEFLAG_PRESSURE                                     ; SNORE
	db MOVEFLAG_PRESSURE                                                      ; CURSE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FLAIL
	db 0                                                                      ; CONVERSION2
	db MOVEFLAG_PRESSURE                                                      ; AEROBLAST
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE | MOVEFLAG_POWDER              ; COTTON_SPORE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; REVERSAL
	db MOVEFLAG_PRESSURE                                                      ; SPITE
	db MOVEFLAG_PRESSURE                                                      ; POWDER_SNOW
	db 0                                                                      ; PROTECT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; MACH_PUNCH
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; SCARY_FACE
	db MOVEFLAG_PRESSURE                                                      ; FAINT_ATTACK
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; SWEET_KISS
	db MOVEFLAG_SNATCH                                                        ; BELLY_DRUM
	db MOVEFLAG_PRESSURE                                                      ; SLUDGE_BOMB
	db MOVEFLAG_PRESSURE                                                      ; MUD_SLAP
	db MOVEFLAG_PRESSURE                                                      ; OCTAZOOKA
	db MOVEFLAG_PRESSURE                                                      ; SPIKES
	db MOVEFLAG_PRESSURE                                                      ; ZAP_CANNON
	db MOVEFLAG_PRESSURE                                                      ; FORESIGHT
	db 0                                                                      ; DESTINY_BOND
	db MOVEFLAG_PRESSURE                                                      ; PERISH_SONG
	db MOVEFLAG_PRESSURE                                                      ; ICY_WIND
	db 0                                                                      ; DETECT
	db MOVEFLAG_PRESSURE                                                      ; BONE_RUSH
	db MOVEFLAG_PRESSURE                                                      ; LOCK_ON
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; OUTRAGE
	db 0                                                                      ; SANDSTORM
	db MOVEFLAG_PRESSURE                                                      ; GIGA_DRAIN
	db 0                                                                      ; ENDURE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; CHARM
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ROLLOUT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FALSE_SWIPE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; SWAGGER
	db MOVEFLAG_SNATCH                                                        ; MILK_DRINK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SPARK
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FURY_CUTTER
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; STEEL_WING
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; MEAN_LOOK
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; ATTRACT
	db MOVEFLAG_PRESSURE                                                      ; SLEEP_TALK
	db MOVEFLAG_SNATCH                                                        ; HEAL_BELL
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; RETURN
	db MOVEFLAG_PRESSURE                                                      ; PRESENT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FRUSTRATION
	db MOVEFLAG_SNATCH                                                        ; SAFEGUARD
	db MOVEFLAG_PRESSURE                                                      ; PAIN_SPLIT
	db MOVEFLAG_PRESSURE                                                      ; SACRED_FIRE
	db MOVEFLAG_PRESSURE                                                      ; MAGNITUDE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; DYNAMICPUNCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; MEGAHORN
	db MOVEFLAG_PRESSURE                                                      ; DRAGONBREATH
	db 0                                                                      ; BATON_PASS
	db MOVEFLAG_PRESSURE                                                      ; ENCORE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; PURSUIT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; RAPID_SPIN
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; SWEET_SCENT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; IRON_TAIL
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; METAL_CLAW
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; VITAL_THROW
	db MOVEFLAG_SNATCH                                                        ; MORNING_SUN
	db MOVEFLAG_SNATCH                                                        ; SYNTHESIS
	db MOVEFLAG_SNATCH                                                        ; MOONLIGHT
	db MOVEFLAG_PRESSURE                                                      ; HIDDEN_POWER
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; CROSS_CHOP
	db MOVEFLAG_PRESSURE                                                      ; TWISTER
	db 0                                                                      ; RAIN_DANCE
	db 0                                                                      ; SUNNY_DAY
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; CRUNCH
	db MOVEFLAG_PRESSURE                                                      ; MIRROR_COAT
	db MOVEFLAG_SNATCH | MOVEFLAG_PRESSURE                                    ; PSYCH_UP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; EXTREMESPEED
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ANCIENTPOWER
	db MOVEFLAG_PRESSURE                                                      ; SHADOW_BALL
	db MOVEFLAG_PRESSURE                                                      ; FUTURE_SIGHT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ROCK_SMASH
	db MOVEFLAG_PRESSURE                                                      ; WHIRLPOOL
	db MOVEFLAG_PRESSURE                                                      ; BEAT_UP
.IndirectEnd::

MoveFlagsGen3:
	db MOVEFLAG_PRESSURE                                                      ; FAKE_OUT
	db MOVEFLAG_SOUND | MOVEFLAG_PRESSURE                                     ; UPROAR
	db MOVEFLAG_SNATCH                                                        ; STOCKPILE
	db MOVEFLAG_PRESSURE                                                      ; SPIT_UP
	db MOVEFLAG_SNATCH                                                        ; SWALLOW
	db MOVEFLAG_PRESSURE                                                      ; HEAT_WAVE
	db 0                                                                      ; HAIL
	db MOVEFLAG_PRESSURE                                                      ; TORMENT
	db MOVEFLAG_PRESSURE                                                      ; STONE_EDGE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; WILL_O_WISP
	db MOVEFLAG_PRESSURE                                                      ; MEMENTO
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FACADE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; FOCUS_PUNCH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SMELLINGSALT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; PLAY_ROUGH
	db MOVEFLAG_PRESSURE                                                      ; CHARGE_BEAM
	db MOVEFLAG_PRESSURE                                                      ; TAUNT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; NIGHT_SLASH
	db MOVEFLAG_PRESSURE                                                      ; ROLE_PLAY
	db 0                                                                      ; WISH
	db MOVEFLAG_PRESSURE                                                      ; ROCK_WRECKER
	db MOVEFLAG_SNATCH                                                        ; INGRAIN
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; SUPERPOWER
	db MOVEFLAG_PRESSURE                                                      ; MAGIC_COAT
	db MOVEFLAG_PRESSURE                                                      ; GUNK_SHOT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; REVENGE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; BRICK_BREAK
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; YAWN
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; KNOCK_OFF
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ENDEAVOR
	db MOVEFLAG_PRESSURE                                                      ; ERUPTION
	db MOVEFLAG_PRESSURE                                                      ; SKILL_SWAP
	db MOVEFLAG_PRESSURE                                                      ; IMPRISON
	db MOVEFLAG_SNATCH                                                        ; REFRESH
	db 0                                                                      ; GRUDGE
	db MOVEFLAG_PRESSURE                                                      ; SNATCH
	db MOVEFLAG_PRESSURE                                                      ; DRAGON_PULSE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DIVE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ARM_THRUST
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; BODY_PRESS
	db MOVEFLAG_SNATCH                                                        ; TAIL_GLOW
	db MOVEFLAG_PRESSURE                                                      ; LUSTER_PURGE
	db MOVEFLAG_PRESSURE                                                      ; MIST_BALL
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; FEATHERDANCE
	db MOVEFLAG_PRESSURE                                                      ; TEETER_DANCE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; BLAZE_KICK
	db MOVEFLAG_PRESSURE                                                      ; BURNING_SAND
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ICE_BALL
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; POWER_WHIP
	db MOVEFLAG_SNATCH                                                        ; SLACK_OFF
	db MOVEFLAG_SOUND | MOVEFLAG_PRESSURE                                     ; HYPER_VOICE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; POISON_FANG
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; CRUSH_CLAW
	db MOVEFLAG_PRESSURE                                                      ; BLAST_BURN
	db MOVEFLAG_PRESSURE                                                      ; HYDRO_CANNON
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; METEOR_MASH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ASTONISH
	db MOVEFLAG_PRESSURE                                                      ; WEATHER_BALL
	db MOVEFLAG_SNATCH                                                        ; AROMATHERAPY
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; FAKE_TEARS
	db MOVEFLAG_PRESSURE                                                      ; AIR_CUTTER
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; OVERHEAT
	db MOVEFLAG_PRESSURE                                                      ; ODOR_SLEUTH
	db MOVEFLAG_PRESSURE                                                      ; ROCK_TOMB
	db MOVEFLAG_PRESSURE                                                      ; SILVER_WIND
	db MOVEFLAG_SOUND | MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE               ; METAL_SOUND
	db MOVEFLAG_SOUND | MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE               ; GRASSWHISTLE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; TICKLE
	db MOVEFLAG_SNATCH                                                        ; COSMIC_POWER
	db MOVEFLAG_PRESSURE                                                      ; WATER_SPOUT
	db MOVEFLAG_PRESSURE                                                      ; SIGNAL_BEAM
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; SHADOW_PUNCH
	db MOVEFLAG_PRESSURE                                                      ; EXTRASENSORY
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; SKY_UPPERCUT
	db MOVEFLAG_PRESSURE                                                      ; SAND_TOMB
	db MOVEFLAG_PRESSURE                                                      ; SHEER_COLD
	db MOVEFLAG_PRESSURE                                                      ; MUDDY_WATER
	db MOVEFLAG_PRESSURE                                                      ; BULLET_SEED
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; AERIAL_ACE
	db MOVEFLAG_PRESSURE                                                      ; ICICLE_SPEAR
	db MOVEFLAG_SNATCH                                                        ; IRON_DEFENSE
	db MOVEFLAG_MAGIC_COAT | MOVEFLAG_PRESSURE                                ; BLOCK
	db MOVEFLAG_SNATCH                                                        ; HOWL
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DRAGON_CLAW
	db MOVEFLAG_PRESSURE                                                      ; FRENZY_PLANT
	db MOVEFLAG_SNATCH                                                        ; BULK_UP
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; BOUNCE
	db MOVEFLAG_PRESSURE                                                      ; MUD_SHOT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; POISON_TAIL
	db MOVEFLAG_PRESSURE                                                      ; COVET
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; VOLT_TACKLE
	db MOVEFLAG_PRESSURE                                                      ; MAGICAL_LEAF
	db MOVEFLAG_PRESSURE                                                      ; MAGICAL_FIRE
	db MOVEFLAG_SNATCH                                                        ; CALM_MIND
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; LEAF_BLADE
	db MOVEFLAG_SNATCH                                                        ; DRAGON_DANCE
	db MOVEFLAG_PRESSURE                                                      ; ROCK_BLAST
	db MOVEFLAG_PRESSURE                                                      ; SHOCK_WAVE
	db MOVEFLAG_PRESSURE                                                      ; WATER_PULSE
	db MOVEFLAG_PRESSURE                                                      ; DOOM_DESIRE
	db MOVEFLAG_PRESSURE                                                      ; PSYCHO_BOOST
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; X_SCISSOR
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; WOOD_HAMMER
	db MOVEFLAG_PRESSURE                                                      ; FIERY_DANCE
	db MOVEFLAG_PRESSURE                                                      ; HAMMER_SMASH
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; HEAD_SMASH
	db MOVEFLAG_PRESSURE                                                      ; TWIN_BEAM
	db MOVEFLAG_PRESSURE                                                      ; DRAIN_LIFE
	db MOVEFLAG_PRESSURE                                                      ; OMINOUS_WIND
	db MOVEFLAG_PRESSURE                                                      ; MIRROR_SHOT
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE | MOVEFLAG_PUNCH                  ; HAMMER_ARM
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; AVALANCHE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; GRASS_KNOT
	db MOVEFLAG_PRESSURE                                                      ; ENERGY_BALL
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; FLAME_CHARGE
	db MOVEFLAG_PRESSURE                                                      ; HEX
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; GYRO_BALL
	db MOVEFLAG_PRESSURE                                                      ; FLASH_CANNON
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; HEAVY_SLAM
	db MOVEFLAG_PRESSURE                                                      ; HURRICANE
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; DRILL_RUN
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; STEAMROLLER
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; ZEN_HEADBUTT
	db MOVEFLAG_PRESSURE                                                      ; SCALD
	db MOVEFLAG_CONTACT | MOVEFLAG_PRESSURE                                   ; POUNCE
	db MOVEFLAG_PRESSURE                                                      ; POLTERGEIST
.IndirectEnd::
