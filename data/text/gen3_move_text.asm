; Battle messages for Gen 3 move effects (wording from pokefirered's battle_message.c).
; Printed with StdAbilityTextbox. <USER> and <TARGET> can be 16 characters long,
; so they only share a line with "'s".

Gen3Text_HurtByItem:
; wStringBuffer1 = the item (Black Sludge)
	text "<USER>"
	line "is hurt by its"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_HurtByRockyHelmet:
; wStringBuffer1 = the item
	text "<USER>"
	line "was hurt by"
	cont "<TARGET>'s"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_FloatsWithItem:
; wStringBuffer1 = the item (Air Balloon)
	text "<USER>"
	line "floats in the air"
	cont "with its"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_ResistBerryWeakened:
; wStringBuffer1 = the berry
	text "The @"
	text_ram wStringBuffer1
	text_start
	line "weakened the"
	cont "damage to"
	cont "<TARGET>!"
	prompt

Gen3Text_ItemPopped:
; wStringBuffer1 = the item (Air Balloon)
	text "<TARGET>'s"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "popped!"
	prompt

Gen3Text_ProtectedByItem:
; wStringBuffer1 = the item (Safety Goggles)
	text "<TARGET>"
	line "is protected by"
	cont "its @"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_ItemRestoredStats:
; wStringBuffer1 = the item (White Herb)
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer1
	text_start
	cont "returned its stats"
	cont "to normal!"
	prompt

Gen3Text_RestoredHPWithItem:
; wStringBuffer1 = the item (Shell Bell)
	text "<USER>"
	line "restored a little"
	cont "HP using its"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_GemStrengthened:
; wStringBuffer1 = the gem, wStringBuffer2 = the move
	text "The @"
	text_ram wStringBuffer1
	text_start
	line "strengthened"
	cont "@"
	text_ram wStringBuffer2
	text "'s"
	cont "power!"
	prompt

Gen3Text_AlreadyHasBurn:
	text "<TARGET>"
	line "already has a"
	cont "burn."
	prompt

Gen3Text_StatsWontGoLower:
	text "<TARGET>'s"
	line "stats won't go"
	cont "any lower!"
	prompt

; wStringBuffer2 = the stat name
Gen3Text_UserStatFell:
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text " fell!"
	prompt

Gen3Text_UserStatSharplyFell:
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text_start
	cont "sharply fell!"
	prompt

Gen3Text_UserStatWontGoLower:
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text " won't"
	cont "drop anymore!"
	prompt

Gen3Text_HealedParalysis:
	text "<TARGET>"
	line "was healed of"
	cont "paralysis!"
	prompt

; wStringBuffer2 = the stockpile count
Gen3Text_Stockpiled:
	text "<USER>"
	line "STOCKPILED @"
	text_decimal wStringBuffer2, 1, 1
	text "!"
	prompt

Gen3Text_CantStockpile:
	text "<USER>"
	line "can't STOCKPILE"
	cont "any more!"
	prompt

Gen3Text_FailedToSpitUp:
	text "But it failed to"
	line "SPIT UP a thing!"
	prompt

Gen3Text_FailedToSwallow:
	text "But it failed to"
	line "SWALLOW a thing!"
	prompt

Gen3Text_ButNoEffect:
	text "But it had no"
	line "effect!"
	prompt

; wStringBuffer1 = the item name
Gen3Text_KnockedOff:
	text "<USER>"
	line "knocked off"
	cont "<TARGET>'s"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_WallShattered:
	text "The wall"
	line "shattered!"
	prompt

Gen3Text_TighteningFocus:
	text "<USER>"
	line "is tightening its"
	cont "focus!"
	prompt

Gen3Text_LostFocus:
	text "<USER>"
	line "lost its focus and"
	cont "couldn't move!"
	prompt

Gen3Text_GrewDrowsy:
	text "<TARGET>"
	line "grew drowsy!"
	prompt

Gen3Text_UserFellAsleep:
	text "<USER>"
	line "fell asleep!"
	prompt

Gen3Text_FellForTaunt:
	text "<TARGET>"
	line "fell for the"
	cont "TAUNT!"
	prompt

; wStringBuffer1 = the move name
Gen3Text_CantUseAfterTaunt:
	text "<USER>"
	line "can't use"
	cont "@"
	text_ram wStringBuffer1
	text_start
	cont "after the TAUNT!"
	prompt

; wStringBuffer1 = the move name
Gen3Text_CantUseSealedMove:
	text "<USER>"
	line "can't use the"
	cont "sealed"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_CausedUproar:
	text "<USER>"
	line "caused an UPROAR!"
	prompt

Gen3Text_MakingUproar:
	text "<USER>"
	line "is making an"
	cont "UPROAR!"
	prompt

Gen3Text_CalmedDown:
	text "<USER>"
	line "calmed down."
	prompt

Gen3Text_WokeUpInUproar:
	text "<USER>"
	line "woke up in the"
	cont "UPROAR!"
	prompt

Gen3Text_CantSleepInUproar:
	text "<TARGET>"
	line "can't sleep in an"
	cont "UPROAR!"
	prompt

Gen3Text_PlantedRoots:
	text "<USER>"
	line "planted its roots!"
	prompt

Gen3Text_AbsorbedNutrients:
	text "<USER>"
	line "absorbed nutrients"
	cont "with its roots!"
	prompt

Gen3Text_AnchoredItself:
	text "<TARGET>"
	line "anchored itself"
	cont "with its roots!"
	prompt

; wStringBuffer1 = the nickname of the mon that used Wish
Gen3Text_WishCameTrue:
	text_ram wStringBuffer1
	text "'s"
	line "WISH came true!"
	prompt

Gen3Text_SealedMoves:
	text "<USER>"
	line "sealed the foe's"
	cont "move(s)!"
	prompt

Gen3Text_WantsGrudge:
	text "<USER>"
	line "wants the opponent"
	cont "to bear a GRUDGE!"
	prompt

; wStringBuffer2 = the move name
Gen3Text_LostPPGrudge:
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text " lost"
	cont "all its PP due to"
	cont "the GRUDGE!"
	prompt

Gen3Text_StatusReturnedToNormal:
	text "<USER>'s"
	line "status returned"
	cont "to normal!"
	prompt

; wStringBuffer1 = the ability name
Gen3Text_CopiedAbility:
	text "<USER>"
	line "copied"
	cont "<TARGET>'s"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

Gen3Text_SwappedAbilities:
	text "<USER>"
	line "swapped abilities"
	cont "with its opponent!"
	prompt

Gen3Text_ShroudedInMagicCoat:
	text "<USER>"
	line "shrouded itself in"
	cont "MAGIC COAT!"
	prompt

Gen3Text_WaitsForMove:
	text "<USER>"
	line "waits for its foe"
	cont "to make a move!"
	prompt

Gen3Text_SnatchedMove:
	text "<TARGET>"
	line "SNATCHED"
	cont "<USER>'s"
	cont "move!"
	prompt

; wStringBuffer2 = the move name
Gen3Text_MoveBounced:
	text "<USER>'s"
	line "@"
	text_ram wStringBuffer2
	text " was"
	cont "bounced back by"
	cont "MAGIC COAT!"
	prompt
