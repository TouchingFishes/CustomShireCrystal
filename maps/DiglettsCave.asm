	object_const_def
	const DIGLETTSCAVE_HIKER
	const DIGLETTSCAVE_GRAMPS

DiglettsCave_MapScripts:
	def_scene_scripts

	def_callbacks

DiglettsCavePokefanMScript:
	jumptextfaceplayer DiglettsCavePokefanMText

ChallengersCaveOldManScript:
	faceplayer
	opentext

	checkevent EVENT_GOT_HONEDGE_FROM_CHALLENGERS_CAVE
	iftrue .AfterReward

	checkevent EVENT_BEAT_VETERAN_M_SHAUN
	iftrue .GiveHonedge

	writetext ChallengersCaveOldManIntroText
	waitbutton
	closetext
	end

.GiveHonedge:
	writetext ChallengersCaveOldManClearText
	promptbutton
	;givepoke HONEDGE, 5
	setevent EVENT_GOT_HONEDGE_FROM_CHALLENGERS_CAVE
	closetext
	end

.AfterReward:
	writetext ChallengersCaveOldManAfterText
	waitbutton
	closetext
	end

DiglettsCaveHiddenMaxRevive:
	hiddenitem MAX_REVIVE, EVENT_DIGLETTS_CAVE_HIDDEN_MAX_REVIVE

DiglettsCavePokefanMText:
	text "A bunch of DIGLETT"
	line "popped out of the"

	para "ground! That was"
	line "shocking."
	done

ChallengersCaveOldManIntroText:
	text "Hold it, kid."

	para "This is"
	line "CHALLENGER'S"
	cont "CAVE."

	para "Only trainers"
	line "seeking real"
	cont "growth enter"
	cont "that place."

	para "No puzzles."
	line "No mercy."

	para "Just battle after"
	line "battle."

	para "If you can reach"
	line "the end and defeat"
	cont "the final trainer…"

	para "You'll come out"
	line "changed."

	para "Most don't make"
	line "it."
	done

ChallengersCaveOldManClearText:
	text "…You did it."

	para "You defeated the"
	line "final trainer."

	para "I saw the way you"
	line "fought."

	para "No hesitation."
	line "No fear."

	para "That kind of"
	line "resolve deserves"
	cont "recognition."

	para "Take this."

	para "It once belonged"
	line "to a challenger"
	cont "who never"
	cont "returned."

	para "Treat it well."
	done

ChallengersCaveOldManAfterText:
	text "CHALLENGER'S"
	line "CAVE doesn't make"
	cont "heroes."

	para "It reveals them."

	para "Go on."

	para "Your blade has"
	line "already chosen"
	cont "you."
	done


DiglettsCave_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13, 33, VERMILION_CITY, 10
	warp_event 15, 31, DIGLETTS_CAVE, 5
	warp_event 25,  5, ROUTE_2, 5
	warp_event 35,  3, DIGLETTS_CAVE, 6
	warp_event 37, 33, DIGLETTS_CAVE, 2
	warp_event  3,  3, DIGLETTS_CAVE, 4
	warp_event 23, 15, CHALLENGERS_CAVE_B1F, 1

	def_coord_events

	def_bg_events
	bg_event 16, 11, BGEVENT_ITEM, DiglettsCaveHiddenMaxRevive

	def_object_events
	object_event 13, 31, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, DiglettsCavePokefanMScript, -1
	object_event 22, 16, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ChallengersCaveOldManScript, -1
