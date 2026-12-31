SECTION "Battle Commands 3", ROMX

BattleCommandPointers3:
; entries correspond to macros/scripts/battle_commands.asm
	dw BattleCommand_CertainFlinch
	dw BattleCommand_WillOWisp
	dw BattleCommand_BulkUp
	dw BattleCommand_CalmMind
	dw BattleCommand_DragonDance
	dw BattleCommand_CosmicPower
	dw BattleCommand_Tickle
	dw BattleCommand_Superpower
	dw BattleCommand_Overheat
	dw BattleCommand_HammerArm
	dw BattleCommand_Facade
	dw BattleCommand_SmellingSalt
	dw BattleCommand_CureTargetParalysis
	dw BattleCommand_Revenge
	dw BattleCommand_Hex
	dw BattleCommand_DoubleUnderwaterDamage
	dw BattleCommand_Eruption
	dw BattleCommand_GyroBall
	dw BattleCommand_HeavySlam
	dw BattleCommand_WeatherBall
	dw BattleCommand_Stockpile
	dw BattleCommand_SpitUp
	dw BattleCommand_Swallow
	dw BattleCommand_Endeavor
	dw BattleCommand_Memento
	dw BattleCommand_KnockOff
	dw BattleCommand_BrickBreak
	dw BattleCommand_WallShattered
	dw BattleCommand_FocusPunch
	dw BattleCommand_Yawn
	dw BattleCommand_Taunt
	dw BattleCommand_Uproar
	dw BattleCommand_Ingrain
	dw BattleCommand_Wish
	dw BattleCommand_Imprison
	dw BattleCommand_Grudge
	dw BattleCommand_Refresh
	dw BattleCommand_RolePlay
	dw BattleCommand_SkillSwap
	dw BattleCommand_MagicCoat
	dw BattleCommand_Snatch
	dw BattleCommand_SecondEffectChance
.IndirectEnd::


INCLUDE "engine/battle/effect_commands_3.asm"
