	object_const_def
	const FOCUSPUNCHHOUSE_GRAMPS

FocusPunchHouse_MapScripts:
	def_scene_scripts
	scene_script FocusPunchHouseNoopScene ; unusable

	def_callbacks

FocusPunchHouseNoopScene:
	end

FocusPunchMasterScript:
	faceplayer
	opentext
	writetext FocusPunchIntroText
	yesorno
	iffalse .Refused

	setval MOVETUTOR_FOCUS_PUNCH
	writetext FocusPunchChooseText
	special MoveTutor
	ifequal FALSE, .TeachMove

	writetext FocusPunchIncompatibleText
	waitbutton
	closetext
	end

.TeachMove:
	writetext FocusPunchTeachText
	waitbutton
	closetext
	end

.Refused:
	writetext FocusPunchRefusedText
	waitbutton
	closetext
	end


FocusPunchHouseBookshelf:
	jumptext FocusPunchChooseBookshelfText

FocusPunchHouseVertugaScript:
	jumptext FocusPunchHouseVertugaText

FocusPunchIntroText:
	text "Ho ho ho!"

	para "Strength alone is"
	line "nothing!"

	para "True power comes"
	line "from focus!"

	para "From stillness!"

	para "From trusting your"
	line "#MON to endure"
	cont "the blow!"

	para "Care to learn the"
	line "ultimate punch?"
	done

FocusPunchChooseText:
	text "Excellent!"

	para "Choose a #MON."

	para "One that can"
	line "stand firm…"

	para "And strike only"
	line "when the moment"
	cont "is perfect!"
	done

FocusPunchTeachText:
	text "HMMM!"

	para "FOCUS PUNCH is a"
	line "move of patience!"

	para "If your #MON"
	line "is struck first…"

	para "The focus breaks!"

	para "But if it endures…"

	para "HO HO!"

	para "The counterattack"
	line "is devastating!"
	done

FocusPunchIncompatibleText:
	text "Hmmm…"

	para "This one lacks the"
	line "discipline."

	para "Body strong."

	para "Spirit noisy."

	para "Train more!"
	done

FocusPunchRefusedText:
	text "Ho ho ho…"

	para "Very wise!"

	para "Rushing strength"
	line "leads to injury!"

	para "Return when your"
	line "mind is ready."
	done

FocusPunchChooseBookshelfText:
	text "This shelf is full"
	line "of magazine show-"
	cont "casing women…"
	done

FocusPunchHouseVertugaText:
	text "VERTUGA: Vuuuuh…"
	done

FocusPunchHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ROUTE_19, 2
	warp_event  3,  7, ROUTE_19, 2

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, FocusPunchHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, FocusPunchHouseBookshelf

	def_object_events
	object_event  2,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_PINK, OBJECTTYPE_SCRIPT, 0, FocusPunchMasterScript, -1
	object_event  1,  3, SPRITE_VERTUGA, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, FocusPunchHouseVertugaScript, -1
