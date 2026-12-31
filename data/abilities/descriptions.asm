; Ability descriptions for Pokémon abilities of Gen III
;
; Directly corresponds to the ability IDs (see constants/ability_constants.asm)
; Used to display the ability description on the Stats screen

AbilityDescriptions:
	table_width 2
	dw NoAbilityDesc
	dw ArenaTrapDesc
	dw ShadowTagDesc
	dw MagnetPullDesc
	dw BlazeDesc
	dw OvergrowDesc
	dw TorrentDesc
	dw SwarmDesc
	dw IlluminateDesc
	dw GutsDesc
	dw MarvelScaleDesc
	dw CompoundeyesDesc
	dw HustleDesc
	dw HugePowerDesc
	dw PurePowerDesc
	dw SpeedBoostDesc
	dw NoGuardDesc
	dw PsiConduitDesc
	dw TechnicianDesc
	dw AirLockDesc
	dw CloudNineDesc
	dw ChlorophyllDesc
	dw SwiftSwimDesc
	dw CursedBodyDesc
	dw DroughtDesc
	dw DrizzleDesc
	dw SandStreamDesc
	dw SnowWarningDesc
	dw SandForceDesc
	dw RainDishDesc
	dw ScrappyDesc
	dw SoundproofDesc
	dw LevitateDesc
	dw WonderGuardDesc
	dw SturdyDesc
	dw SuctionCupsDesc
	dw DampDesc
	dw ClearBodyDesc
	dw WhiteSmokeDesc
	dw RockHeadDesc
	dw BattleArmorDesc
	dw ShellArmorDesc
	dw InnerFocusDesc
	dw KeenEyeDesc
	dw HyperCutterDesc
	dw InsomniaDesc
	dw VitalSpiritDesc
	dw ImmunityDesc
	dw LimberDesc
	dw WaterVeilDesc
	dw ObliviousDesc
	dw OwnTempoDesc
	dw MagmaArmorDesc
	dw ShieldDustDesc
	dw StickyHoldDesc
	dw ThickFatDesc
	dw SolidRockDesc
	dw CuteCharmDesc
	dw EffectSporeDesc
	dw FlameBodyDesc
	dw PoisonPointDesc
	dw StaticDesc
	dw LiquidOozeDesc
	dw SereneGraceDesc
	dw ColorChangeDesc
	dw FlashFireDesc
	dw SynchronizeDesc
	dw LightningrodDesc
	dw VoltAbsorbDesc
	dw WaterAbsorbDesc
	dw RoughSkinDesc
	dw TruantDesc
	dw ShedSkinDesc
	dw NaturalCureDesc
	dw IntimidateDesc
	dw TraceDesc
	dw PressureDesc
	dw SkittishDesc
	dw StenchDesc
	dw PickupDesc
	dw DownloadDesc
	dw SapSipperDesc
	dw IceBodyDesc
	dw RecklessDesc
	dw ChitinizeDesc
	dw GalvanizeDesc
	dw SkillLinkDesc
	dw StormDrainDesc
	dw GaleWingsDesc
	dw WeakArmorDesc
	dw GrassPeltDesc
	dw HeliotropeDesc
	dw ShortFuseDesc
	dw ShroudDesc
	dw MoxieDesc
	dw EarthEaterDesc
	dw OvercoatDesc
	dw MultiscaleDesc
	dw StrikerDesc
	dw IronFistDesc
	dw SharpnessDesc
	dw StrongJawDesc
	dw AdaptabilityDesc
	dw QuickFeetDesc
	dw SuperLuckDesc
	dw TintedLensDesc
	dw ToughClawsDesc
	dw AerilateDesc
	dw AnalyticDesc
	dw DefiantDesc
	dw CompetitiveDesc
	dw MagicGuardDesc
	dw DisguiseDesc
	dw ZenModeDesc
	assert_table_length NUM_ABILITIES + 1

; Actual descriptions start here
NoAbilityDesc:
; This shouldn't be possible, but just in case.
	db    "No special"
	next1 "ability.@"

ArenaTrapDesc:
ShadowTagDesc:
	db    "Prevents foes"
	next1 "from escaping.@"

MagnetPullDesc:
	db    "Prevents STEEL"
	next1 "#MON's escape.@"

BlazeDesc:
	db    "Boosts FIRE moves"
	next1 "in a pinch.@"

OvergrowDesc:
	db    "Boosts GRASS moves"
	next1 "in a pinch.@"

TorrentDesc:
	db    "Boosts WATER moves"
	next1 "in a pinch.@"

SwarmDesc:
	db    "Boosts BUG moves"
	next1 "in a pinch.@"

GutsDesc:
	db    "Boosts ATTACK if"
	next1 "status afflicted.@"

MarvelScaleDesc:
	db    "Boosts DEFENSE if"
	next1 "status afflicted.@"

NoGuardDesc:
	db    "Moves used by or"
	next1 "on it always hit.@"

PsiConduitDesc:
	db    "Powers up PSYCHIC"
	next1 "type moves.@"

CompoundeyesDesc:
	db    "Boosts ACCURACY"
	next1 "of moves.@"

HustleDesc:
	db    "Boosts ATTACK, but"
	next1 "lowers ACCURACY.@"

HugePowerDesc:
PurePowerDesc:
	    db    "Doubles ATTACK"
	    next1 "power of moves.@"

SpeedBoostDesc:
	db    "Constantly raises"
	next1 "the SPEED stat.@"

AirLockDesc:
CloudNineDesc:
	db    "Protects against"
	next1 "weather effects.@"

ChlorophyllDesc:
	db    "Boosts SPEED in"
	next1 "sunny conditions.@"

SwiftSwimDesc:
	db    "Boosts SPEED in"
	next1 "rainy conditions.@"

CursedBodyDesc:
	db    "May disable a move"
	next1 "that hits it.@"

DroughtDesc:
	db    "Causes harsh sun"
	next1 "upon entrance.@"

DrizzleDesc:
	db    "Causes heavy rain"
	next1 "upon entrance.@"

SandStreamDesc:
	db    "Causes a sandstorm"
	next1 "upon entrance.@"

SnowWarningDesc:
	db    "Causes hail"
	next1 "upon entrance.@"

SandForceDesc:
	db    "ROCK/GROUND/STEEL"
	next1 "power up in sand.@"

RainDishDesc:
	db    "Heals HP during"
	next1 "rainy weather.@"

ScrappyDesc:
	db    "NORMAL, FIGHTING"
	next1 "moves hit GHOSTS.@"

SoundproofDesc:
	db    "Protects against"
	next1 "sound-based moves.@"

LevitateDesc:
	db    "Protects against"
	next1 "GROUND moves.@"

WonderGuardDesc:
	db    "Can only be hit by"
	next1 "SE moves.@"

SturdyDesc:
	db    "Can't be KO'd in"
	next1 "one hit from full.@"

SuctionCupsDesc:
	db    "Cannot be forced"
	next1 "to switch or flee.@"

DampDesc:
	db    "Prevents explosive"
	next1 "moves.@"

ClearBodyDesc:
WhiteSmokeDesc:
	db    "Prevents stat loss"
	next1 "from foe's moves.@"

RockHeadDesc:
	db    "Prevents damage"
	next1 "from recoil.@"

BattleArmorDesc:
ShellArmorDesc:
	db    "Prevents critical"
	next1 "hit damage.@"

InnerFocusDesc:
	db    "Prevents flinching"
	next1 "from foe's moves.@"

KeenEyeDesc:
	db    "ACCURACY cannot be"
	next1 "lowered.@"

HyperCutterDesc:
	db    "ATTACK cannot be"
	next1 "lowered by foes.@"

InsomniaDesc:
VitalSpiritDesc:
	db    "Prevents SLEEP."
	next1 "@"

ImmunityDesc:
	db    "Prevents being"
	next1 "POISONED.@"

LimberDesc:
	db    "Prevents being"
	next1 "PARALYZED.@"

WaterVeilDesc:
	db    "Prevents being"
	next1 "BURNED.@"

ObliviousDesc:
	db    "Prevents being"
	next1 "INFATUATED.@"

OwnTempoDesc:
	db    "Prevents being"
	next1 "CONFUSED.@"

MagmaArmorDesc:
	db    "Prevents being"
	next1 "FREEZED.@"

ShieldDustDesc:
	db    "Prevents added"
	next1 "move effects.@"

StickyHoldDesc:
	db    "Prevents item loss"
	next1 "from foes.@"

ThickFatDesc:
	db    "Resists ICE and"
	next1 "FIRE moves.@"

CuteCharmDesc:
	db    "May cause INFATU-"
	next1 "ATION on contact.@"

EffectSporeDesc:
	db    "May cause a status"
	next1 "effect on contact.@"

FlameBodyDesc:
	db    "May cause a BURN"
	next1 "on contact.@"

PoisonPointDesc:
	db    "May cause POISON-"
	next1 "ING on contact.@"

StaticDesc:
	db    "May cause PARA-"
	next1 "LYSIS on contact.@"

LiquidOozeDesc:
	db    "Damages users of"
	next1 "draining moves.@"

SereneGraceDesc:
	db    "Increases chances"
	next1 "of move effects.@"

ColorChangeDesc:
	db    "Matches type of"
	next1 "damaging moves.@"

FlashFireDesc:
	db    "Absorbs FIRE"
	next1 "moves for power.@"

SynchronizeDesc:
	db    "Shares inflicted"
	next1 "status effects.@"

LightningrodDesc:
	db    "Absorbs ELECTRIC"
	next1 "and raises SP.ATK.@"

VoltAbsorbDesc:
	db    "Heals HP when hit"
	next1 "by ELECTRIC moves.@"

WaterAbsorbDesc:
	db    "Heals HP when hit"
	next1 "by WATER moves.@"

RoughSkinDesc:
	db    "Damages users of"
	next1 "physical moves.@"

TruantDesc:
	db    "Cannot move every"
	next1 "other turn.@"

ShedSkinDesc:
	db    "May heal from a"
	next1 "status effect.@"

TechnicianDesc:
	db    "Boosts moves with"
	next1 "60 power or less.@"

SolidRockDesc:
	db    "Weakness hits do"
	next1 "less damage.@"

NaturalCureDesc:
	db    "Heals from status"
	next1 "effects on exit.@"

IntimidateDesc:
	db    "Cuts the foe's"
	next1 "ATTACK.@"

TraceDesc:
	db    "Copies the foe's"
	next1 "ability.@"

PressureDesc:
	db    "Increases PP usage"
	next1 "of foes.@"

SkittishDesc:
	db    "Always escapes and"
	next1 "wakes up quickly.@"

IlluminateDesc:
	db    "Boosts ELECTRIC"
	next1 "moves in a pinch.@"

StenchDesc:
	db    "May make the foe"
	next1 "flinch on a hit.@"

PickupDesc:
	db    "May find items"
	next1 "after battles.@"

DownloadDesc:
	db    "Adjusts power to"
	next1 "the foe's defense.@"

SapSipperDesc:
	db    "Eats GRASS moves"
	next1 "and raises ATTACK.@"

IceBodyDesc:
	db    "Heals HP during"
	next1 "a hailstorm.@"

RecklessDesc:
	db    "Powers up moves"
	next1 "that have recoil.@"

ChitinizeDesc:
	db    "Powered-up NORMAL"
	next1 "moves go BUG.@"

GalvanizeDesc:
	db    "Powered-up NORMAL"
	next1 "moves go ELECTRIC.@"

SkillLinkDesc:
	db    "Multi-strike moves"
	next1 "hit the most times.@"

StormDrainDesc:
	db    "Eats WATER moves"
	next1 "and raises SP.ATK.@"

GaleWingsDesc:
	db    "FLYING moves go"
	next1 "first at full HP.@"

WeakArmorDesc:
	db    "Physical hits drop"
	next1 "DEF, boost SPEED.@"

GrassPeltDesc:
	db    "Boosts DEFENSE in"
	next1 "harsh sunlight.@"

HeliotropeDesc:
	db    "Eats FIRE moves to"
	next1 "up SPEED/SP.ATK.@"

ShortFuseDesc:
	db    "Raises ATTACK when"
	next1 "hit by contact.@"

ShroudDesc:
	db    "Weakness hits do"
	next1 "normal damage.@"

MoxieDesc:
	db    "Raises ATTACK"
	next1 "after a KO.@"

EarthEaterDesc:
	db    "Eats GROUND moves"
	next1 "to restore HP.@"

IronFistDesc:
	db    "Powers up punching"
	next1 "moves.@"

StrikerDesc:
	db    "Powers up kicking"
	next1 "moves.@"

OvercoatDesc:
	db    "Blocks weather and"
	next1 "powder moves.@"

MultiscaleDesc:
	db    "Halves damage"
	next1 "taken at full HP.@"

SharpnessDesc:
	db    "Powers up slicing"
	next1 "moves.@"

StrongJawDesc:
	db    "Powers up biting"
	next1 "moves.@"

AdaptabilityDesc:
	db    "Powers up moves of"
	next1 "the same type.@"

QuickFeetDesc:
	db    "Boosts SPEED when"
	next1 "it has a status.@"

SuperLuckDesc:
	db    "Heightens the odds"
	next1 "of critical hits.@"

TintedLensDesc:
	db    "Powers up not very"
	next1 "effective moves.@"

ToughClawsDesc:
	db    "Powers up moves"
	next1 "that make contact.@"

AerilateDesc:
	db    "Powered-up NORMAL"
	next1 "moves go FLYING.@"

AnalyticDesc:
	db    "Powers up moves if"
	next1 "it moves last.@"

DefiantDesc:
	db    "Sharply ups ATTACK"
	next1 "if foes cut stats.@"

CompetitiveDesc:
	db    "Sharply ups SP.ATK"
	next1 "if foes cut stats.@"

MagicGuardDesc:
	db    "Only direct hits"
	next1 "can hurt it.@"

DisguiseDesc:
	db    "Its disguise takes"
	next1 "one hit a battle.@"

ZenModeDesc:
	db    "Changes form at"
	next1 "half HP or less.@"
