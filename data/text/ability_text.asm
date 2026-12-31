; Battle messages for Gen 3 abilities, worded like Gen 5: the ability banner
; (engine/battle/ability_banner.asm) names the activating ability, so the
; texts don't. Printed with UserAbilityTextbox/OpponentAbilityTextbox, which
; also put the ability name in wStringBuffer1 for the few texts that name
; another ability.
; <USER> and <TARGET> can be 16 characters long ("Enemy " + nickname), so they
; only share a line with "'s".

; Switch-in

AbilityText_MadeItRain:
	text "It started to"
	line "rain!"
	prompt

AbilityText_IntensifiedSun:
	text "The sunlight"
	line "turned harsh!"
	prompt

AbilityText_WhippedUpSandstorm:
	text "A sandstorm"
	line "kicked up!"
	prompt

AbilityText_WhippedUpHailstorm:
	text "It started to"
	line "hail!"
	prompt

AbilityText_CutsAttack:
	text "<TARGET>'s"
	line "ATTACK fell!"
	prompt

AbilityText_PreventedIntimidate:
; the banner is the target's
	text "<TARGET>'s"
	line "ATTACK was not"
	cont "lowered!"
	prompt

AbilityText_Traced:
; wStringBuffer1 = the traced ability (the banner shows Trace)
	text "<USER>"
	line "traced"
	cont "<TARGET>'s"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

; Fleeing and trapping

AbilityText_FledUsing:
; "Got away safely!" follows
	text "<USER>"
	line "slipped away!"
	prompt

AbilityText_PreventsEscape:
	text "Can't escape!"
	prompt

AbilityText_PreventsSwitching:
	text "<USER>"
	line "can't be switched"
	cont "out!"
	prompt

; Status and stat protection (the ability holder is the target)

AbilityText_PreventsParalysis:
	text "<TARGET>"
	line "can't be"
	cont "paralyzed!"
	prompt

AbilityText_PreventsPoisoning:
	text "<TARGET>"
	line "can't be"
	cont "poisoned!"
	prompt

AbilityText_PreventsBurns:
	text "<TARGET>"
	line "can't be burned!"
	prompt

AbilityText_StayedAwake:
	text "<TARGET>"
	line "stayed awake!"
	prompt

AbilityText_PreventsConfusion:
	text "<TARGET>"
	line "can't be confused!"
	prompt

AbilityText_PreventsRomance:
	text "<TARGET>"
	line "can't be"
	cont "infatuated!"
	prompt

AbilityText_PreventsFlinching:
	text "<TARGET>"
	line "won't flinch!"
	prompt

AbilityText_PreventsStatLoss:
	text "<TARGET>'s"
	line "stats were not"
	cont "lowered!"
	prompt

AbilityText_PreventsAttackLoss:
	text "<TARGET>'s"
	line "ATTACK was not"
	cont "lowered!"
	prompt

AbilityText_PreventsAccuracyLoss:
	text "<TARGET>'s"
	line "ACCURACY was not"
	cont "lowered!"
	prompt

; Moves blocked or absorbed (the ability holder is the target;
; wStringBuffer2 = the move name)

AbilityText_RestoredHPUsing:
	text "<TARGET>'s"
	line "HP was restored!"
	prompt

AbilityText_MadeMoveUseless:
	text "It doesn't affect"
	line "<TARGET>…"
	prompt

AbilityText_MadeMoveIneffective:
	text "It doesn't affect"
	line "<TARGET>…"
	prompt

AbilityText_MadeItIneffective:
	text "It doesn't affect"
	line "<TARGET>…"
	prompt

AbilityText_RaisedFirePower:
	text "<TARGET>'s"
	line "FIRE-type moves"
	cont "got stronger!"
	prompt

AbilityText_AvoidedDamage:
	text "It doesn't affect"
	line "<TARGET>…"
	prompt

AbilityText_MakesGroundMiss:
	text "It doesn't affect"
	line "<TARGET>…"
	prompt

AbilityText_BlocksMove:
	text "It doesn't affect"
	line "<TARGET>…"
	prompt

AbilityText_PreventsUsage:
	text "<USER>"
	line "can't use"
	cont "@"
	text_ram wStringBuffer2
	text "!"
	prompt

AbilityText_ProtectedBy:
	text "<TARGET>"
	line "was protected!"
	prompt

AbilityText_EnduredWith:
	text "<TARGET>"
	line "endured the hit!"
	prompt

AbilityText_AnchorsItself:
	text "<TARGET>"
	line "anchors itself!"
	prompt

; After a hit (the ability holder is the target)

AbilityText_Paralyzed:
	text "<USER>"
	line "is paralyzed!"
	cont "It may be unable"
	cont "to move!"
	prompt

AbilityText_Burned:
	text "<USER>"
	line "was burned!"
	prompt

AbilityText_Poisoned:
	text "<USER>"
	line "was poisoned!"
	prompt

AbilityText_MadeSleep:
	text "<USER>"
	line "fell asleep!"
	prompt

AbilityText_Infatuated:
	text "<USER>"
	line "fell in love!"
	prompt

AbilityText_Hurt:
	text "<USER>"
	line "was hurt!"
	prompt

AbilityText_DisabledBy:
; wStringBuffer2 = the user's move
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "was disabled!"
	prompt

AbilityText_ColorChange:
; wStringBuffer1 = the new type
	text "<TARGET>"
	line "became the"
	cont "@"
	text_ram wStringBuffer1
	text " type!"
	prompt

AbilityText_SuckedLiquidOoze:
	text "It sucked up the"
	line "liquid ooze!"
	prompt

; End of turn (the ability holder is the user)

AbilityText_RaisedItsStat:
; wStringBuffer2 = the stat name
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text " rose!"
	prompt

AbilityText_SharplyRaisedItsStat:
; wStringBuffer2 = the stat name
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text " rose"
	cont "sharply!"
	prompt

AbilityText_LoweredItsStat:
; wStringBuffer2 = the stat name
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text " fell!"
	prompt

AbilityText_RaisedSpeed:
	text "<USER>'s"
	line "SPEED rose!"
	prompt

AbilityText_CuredProblem:
; wStringBuffer2 = the status name
	text "<USER>"
	line "was cured of its"
	cont "@"
	text_ram wStringBuffer2
	text " problem!"
	prompt

AbilityText_RestoredHPLittle:
	text "<USER>'s"
	line "HP was restored!"
	prompt

AbilityText_Loafing:
	text "<USER>"
	line "is loafing around!"
	prompt

AbilityText_ZenModeTriggered:
	text "Zen Mode"
	line "triggered!"
	prompt

AbilityText_ZenModeEnded:
	text "Zen Mode ended!"
	prompt

; Disguise (the ability holder is the user)

AbilityText_DisguiseDecoy:
	text "Its disguise"
	line "served it as a"
	cont "decoy!"
	prompt

AbilityText_DisguiseBusted:
; printed without the banner, after the form change and the HP loss
	text "<USER>'s"
	line "disguise was"
	cont "busted!"
	prompt
