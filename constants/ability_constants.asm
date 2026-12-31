; Ability IDs for Pokémon abilities of Gen III
;
; Indexes for:
; - Ability Names        (see data/abilities/names.asm)
; - Ability Descriptions (see data/abilities/descriptions.asm)
; - Possible Abilities   (see data/pokemon/base_stats/*/*.asm)
; - Ability Effects      (- TODO -)
; - Ability Effects Text (- TODO -)
;
; For the sake of coding and ease of editing, similar abilities are grouped together
; Additional information is provided for several abilities here.

	const_def

; Prevents fleeing of certain pokemon, provided they do not have Run Away or a Smoke Ball. Also prevents switching out, except by added move effect.
	const NO_ABILITY  ; sentinel for lack of ability
	const ARENA_TRAP  ; Also doubles the overworld encounter rate if in the first slot
	const SHADOW_TAG  ; Only affects non-Ghost type Pokémon
	const MAGNET_PULL ; Only may affect Steel-type Pokémon. Also increases the overworld encounter rate of Steel-type Pokémon by 50% if in the first slot

; Stat boosting
; Boosts damage of specific moves in a "pinch" (1/3 or less max health)
	const BLAZE        ; Fire
	const OVERGROW     ; Grass
	const TORRENT      ; Water
	const SWARM        ; Bug (THE OVERWORLD EFFECT OF INCREASING OVERWORLD CRIES IS NOT BEING IMPLEMENTED IN CSE)
	const ILLUMINATE   ; Electric also doubles wild Pokémon encounter rate if in the first slot
; Boosts stat upon status infliction
	const GUTS         ; Attack
	const MARVEL_SCALE ; Defense
; Passively boosts...
	const COMPOUNDEYES ; Accuracy by 30%. Also increases the rate of wild Pokémon holding an item by 50% if in the first slot
	const HUSTLE       ; Attack by 50%, but decreases accuracy of Physical moves by 20%. Also decreases the overworld encounter rate of wild Pokémon if in the first slot
	const HUGE_POWER   ; Doubles Attack
	const PURE_POWER   ; Doubles Attack
	const SPEED_BOOST  ; Speed at the end of the turn, until maxed out
	const NO_GUARD    ; Moves used by or against it always hit, even during Fly, Dig, Dive or Bounce
	const PSI_CONDUIT ; Psychic-type moves get 1.75x power
	const TECHNICIAN  ; Moves with 60 power or less get 1.5x power, except Struggle (replaced Early Bird, whose sleep effect is part of Skittish)

; Weather related
; Prevents the effects of the weather
	const AIR_LOCK ;Should become TINTED_LENS
	const CLOUD_NINE
; Boosts speed in weather conditions
	const CHLOROPHYLL ; Sunlight
	const SWIFT_SWIM  ; Rain
	const CURSED_BODY ; 30% chance to disable a move that hits it, for 4 turns
; Causes a specific weather condition
	const DROUGHT      ; Sunlight
	const DRIZZLE      ; Rain
	const SAND_STREAM  ; Sandstorm. Also halves the wild Pokémon encounter rate if in the first slot during an overworld sandstorm
	const SNOW_WARNING ; Hail
; Boosts moves in weather (and protects from it)
	const SAND_FORCE ; Rock, Ground and Steel moves get 1.3x power in a sandstorm. No sandstorm damage
; Heals during weather
	const RAIN_DISH ; Heals during rain

; Nullifies or weakens specific moves/move effects
; Nullifies...
	const SCRAPPY      ; Ghost types' immunity: Normal and Fighting moves hit them (replaced the unused Cacophony)
	const SOUNDPROOF   ; Sound-based moves (Grasswhistle, Growl, Heal Bell, Hyper Voice, Metal Sound, Perish Song, Sing, Sonicboom, Supersonic, Screech, Snore and Uproar)
	const LEVITATE     ; Ground-type moves
	const WONDER_GUARD ; Non-super-effective moves
	const STURDY       ; One-hit KO moves. At full HP it also survives any hit with 1 HP (Gen 5)
	const SUCTION_CUPS ; Roar and Whirlwind. Also increases capture rate of hooked wild Pokémon if in Battle
	const DAMP         ; Selfdestruct and Explosion
; Entirely prevents any form of enemy inflicted stat reduction
	const CLEAR_BODY
	const WHITE_SMOKE ; Also decreases the overworld encounter rate by 50%
; Prevents specifically...
	const ROCK_HEAD    ; Recoil damage from moves, except from Struggle
	const BATTLE_ARMOR ; Critical hits
	const SHELL_ARMOR  ; Critical hits should become ADAPTABILITY
	const INNER_FOCUS  ; Flinching
	const KEEN_EYE     ; Accuracy loss. Also decreases the encounter rate of lower-leveled wild Pokémon
	const HYPER_CUTTER ; Attack loss. Also increases the amount of grass removed when using Cut in the overworld, should also buff contact moves like the ability tough claws
	const INSOMNIA     ; Sleep
	const VITAL_SPIRIT ; Sleep. Also decreases the overworld encounter rate of higher leveled Pokémon by 50% if in the first slot
	const IMMUNITY     ; Poisoning
	const LIMBER       ; Paralysis
	const WATER_VEIL   ; Burn WATER_VEIL should be merged into DAMP (MAGIC_GUARD is its own ability now)
	const OBLIVIOUS    ; Infatuation and the move Captivate
	const OWN_TEMPO    ; Confusion
	const MAGMA_ARMOR  ; Freezing. Pokémon eggs will also hatch in half the time. Should "absorb" WATER attacks and increase DEF by two stages
	const SHIELD_DUST  ; Added move effects
	const STICKY_HOLD  ; Item loss. Also increases capture rate of hooked wild Pokémon if in Battle
; Weakens...
	const THICK_FAT  ; Fire-type and Ice-type moves by half
	const SOLID_ROCK ; Super-effective moves by a quarter

; Causes additional effects upon move usage
; Contact-based status effects (30% chance on contact)
	const CUTE_CHARM    ; Infatuation. Also increases the overworld encounter rate of Pokémon of the opposite gender by 67% if in the first slot
	const EFFECT_SPORE  ; Sleep, Paralysis or Poison (33% chance each)
	const FLAME_BODY    ; Burn. Pokémon eggs will also hatch in half the time.
	const POISON_POINT  ; Poisoning
	const STATIC        ; Paralysis. Also increases the overworld encounter rate of electric Pokémon by 50% if in the first slot
; Alters added move effects
	const LIQUID_OOZE  ; Damages Pokémon attempting to use life-sucking moves
	const SERENE_GRACE ; Doubles the chance of added move effects
; Pokémon's type changes to match the last damaging move that it was hit by
	const COLOR_CHANGE
; Boosts power  of Fire-type moves upon being hit by one unless frozen or protected
	const FLASH_FIRE ; Also provides complete immunity to Fire-type moves
; Synchronizes select status effects (Burn, Poisoning or Paralysis) if one is inflicted (it also can activate from the contact-based status effects)
	const SYNCHRONIZE
; Absorbs a type of move and raises a stat instead (Gen 5)
	const LIGHTNINGROD ; Electric-type moves, Sp. Atk (in Gen 3 it only drew moves in double battles)
; Heals up to 25% of max HP upon being hit by a damaging move of the...
	const VOLT_ABSORB  ; Electric-type. Also increases the rate of telephone calls
	const WATER_ABSORB ; Water-type
; Damages Physical attackers by 1/16th of their max HP (1/8th is in Gen IV+)
	const ROUGH_SKIN

; Skips every-other turn
; Because of course, Slakoth and Slaking love their naps
	const TRUANT

; Heals statuses...
; In-battle
	const SHED_SKIN  ; 33% chance to recover from major statuses (does not include Confusion or Infatuation)
; Upon exiting the battle
	const NATURAL_CURE

; Ability activates upon entrance
; Lowers...
	const INTIMIDATE ; Attack. Also reduces encounter rates of Pokémon at least 5 levels lower by 50%
; Copies the opponent's ability
	const TRACE

; Doubles PP usage. Also halves the wild Pokémon encounter rate if in the first slot
	const PRESSURE

; Allows the user to run away from any wild Pokémon battle without fail, and wakes up from sleep 50% earlier (Run Away + Early Bird)
	const SKITTISH

; Overworld effects
	const STENCH ; Halves wild Pokémon encounter rate if in the first slot. Also gives damaging moves a 10% flinch chance
; Randomly may find an item after battle
	const PICKUP

; Gen 4+ abilities
	const DOWNLOAD    ; On entry, raises Attack if the foe's Defense is lower than its Sp. Def, otherwise Sp. Atk
	const SAP_SIPPER  ; Absorbs Grass-type moves and raises Attack instead
	const ICE_BODY    ; Heals 1/16 of max HP each turn in hail. No hail damage
	const RECKLESS    ; Moves with recoil or crash damage get 1.2x power
	const CHITINIZE   ; NORMAL attacks turn into BUG type and get a 25% power boost
	const GALVANIZE   ; NORMAL attacks turn into ELECTRIC type (so they're special) and get a 25% power boost
	const SKILL_LINK  ; Multi-hit moves always hit the most times (5, or 3 for Triple Kick)
	const STORM_DRAIN ; Absorbs Water-type moves and raises Sp. Atk instead
	const GALE_WINGS  ; Flying-type moves get +1 priority at full HP (Gen 7)
	const WEAK_ARMOR  ; Physical hits lower its Defense by one stage and raise its Speed by two (Gen 7)
	const GRASS_PELT  ; Defense x1.5 in sunlight (stands in for Grassy Terrain, which doesn't exist here)
	const HELIOTROPE  ; Absorbs Fire-type moves and raises Speed or Sp. Atk (50% each) by one stage instead
	const SHORT_FUSE  ; Contact moves that hit it raise its Attack by one stage
	const SHROUD      ; Super-effective hits only do neutral damage
	const MOXIE       ; Knocking out a foe raises its Attack by one stage (Gen 5)
	const EARTH_EATER ; Ground-type moves restore 1/4 of its max HP instead (Gen 9)
	const OVERCOAT    ; No sandstorm or hail damage; powder moves and Effect Spore don't affect it (Gen 6)
	const MULTISCALE  ; Takes half damage at full HP
	const STRIKER     ; Kicking moves get 1.3x power
	const IRON_FIST   ; Punching moves get 1.3x power
	const SHARPNESS   ; Slicing moves get 1.3x power
	const STRONG_JAW  ; Biting moves get 1.3x power
	const ADAPTABILITY ; Moves of its own type get 2x power instead of 1.5x (Gen 4)
	const QUICK_FEET   ; Speed x1.5 with a status, and paralysis doesn't lower its Speed (Gen 4)
	const SUPER_LUCK   ; Raises its critical-hit level by one (Gen 4)
	const TINTED_LENS  ; Not very effective hits do double damage (Gen 4)
	const TOUGH_CLAWS  ; Contact moves get 1.3x power (Gen 6)
	const AERILATE     ; Normal moves become Flying with 1.25x power, like Galvanize
	const ANALYTIC     ; Moves get 1.3x power when it moves after the foe (Gen 5)
	const DEFIANT      ; Attack +2 when a foe lowers one of its stats (Gen 5)
	const COMPETITIVE  ; Sp. Atk +2 when a foe lowers one of its stats (Gen 6)
	const MAGIC_GUARD  ; Only direct attacks hurt it (Gen 5)
	const DISGUISE     ; Takes the first hit, then turns into DISGUISE_BUSTED_SPECIES and loses 1/8 of its max HP (Gen 8)
	const ZEN_MODE     ; Turns into ZEN_MODE_FORM_SPECIES at half HP or less, and back above half (Gen 5)

;DO NOT ADD THESE YET
	;FLOWER_GIFT
	;STANCE_CHANGE
	;UNNERVE
	;IMMOLATE NORMAL attacks turn into FIRE type and get a 25% power boost
	;GLACIAL_DRIFT doubles speed in HAIL and also makes user levitate
DEF NUM_ABILITIES EQU const_value - 1

; Form-change abilities only work for their own species, which becomes another
; species (with its own sprite, stats and types) in battle until it leaves the
; field (engine/battle/form_change.asm). The party species never changes.
; Snover and Abomasnow stand in until the real species exist.
DEF DISGUISE_SPECIES        EQU SNOVER    ; Mimikyu
DEF DISGUISE_BUSTED_SPECIES EQU ABOMASNOW ; Mimikyu (busted)
DEF ZEN_MODE_SPECIES        EQU SNOVER    ; Darmanitan
DEF ZEN_MODE_FORM_SPECIES   EQU ABOMASNOW ; Darmanitan (Zen Mode)
