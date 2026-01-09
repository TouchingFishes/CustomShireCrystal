	object_const_def
	const SEAFOAMISLANDSB1F_SKIER1
	const SEAFOAMISLANDSB1F_SKIER2
	const SEAFOAMISLANDSB1F_FIREBREATHER
	const SEAFOAMISLANDSB1F_BOARDER
	const SEAFOAMISLANDSB1F_POKE_BALL

SeafoamIslandsB1F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerSkierLexie:
	trainer SKIER, LEXIE, EVENT_BEAT_SKIER_LEXIE, SkierLexieSeenText, SkierLexieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierLexieAfterText
	waitbutton
	closetext
	end

TrainerSkierMadison:
	trainer SKIER, MADISON, EVENT_BEAT_SKIER_MADISON, SkierMadisonSeenText, SkierMadisonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SkierMadisonAfterText
	waitbutton
	closetext
	end

TrainerFirebreatherNed:
	trainer FIREBREATHER, NED, EVENT_BEAT_FIREBREATHER_NED, FirebreatherNedSeenText, FirebreatherNedBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FirebreatherNedAfterText
	waitbutton
	closetext
	end

TrainerBoarderDeandre:
	trainer BOARDER, DEANDRE, EVENT_BEAT_BOARDER_DEANDRE, BoarderDeandreSeenText, BoarderDeandreBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BoarderDeandreAfterBattleText
	waitbutton
	closetext
	end

SeafoamIslandsB1FPearl:
	itemball PEARL

SeafoamIslandsB1FHiddenBigPearl:
	hiddenitem BIG_PEARL, EVENT_SEAFOAM_ISLANDS_B1F_HIDDEN_BIG_PEAL

SkierLexieSeenText:
	text "Whee!"

	para "Ice is all about"
	line "momentum!"

	para "If you hesitate,"
	line "you fail!"
	done

SkierLexieBeatenText:
	text "Ahh!"

	para "Lost my edge!"
	done

SkierLexieAfterText:
	text "Sliding battles"
	line "are just like"
	cont "ice."

	para "You have to keep"
	line "moving forward."

	para "Stop thinking…"

	para "And go!"
	done

SkierMadisonSeenText:
	text "Careful."

	para "This ice punishes"
	line "mistakes."
	done

SkierMadisonBeatenText:
	text "Clean loss."

	para "No excuses."
	done

SkierMadisonAfterText:
	text "Speed is useless"
	line "without control."

	para "Every turn."

	para "Every move."

	para "You respected the"
	line "ice."

	para "That's why you"
	line "won."
	done

FirebreatherNedSeenText:
	text "Seafoam Islands?"

	para "Ice. Water."

	para "They think they"
	line "can smother fire."

	para "They're wrong."
	done

FirebreatherNedBeatenText:
	text "Impossible…"

	para "Fire shouldn't"
	line "lose here."
	done

FirebreatherNedAfterText:
	text "Fire doesn't fear"
	line "the sea."

	para "It adapts."

	para "It burns hotter."

	para "One day, the"
	line "flames of my team"
	cont "will tame these"
	cont "islands."

	para "Until then…"

	para "I'll keep feeding"
	line "the fire."
	done

BoarderDeandreSeenText:
	text "See that snow?"

	para "My ABOMASNOW is"
	line "cooler!"
	done

BoarderDeandreBeatenText:
	text "Wiped out…"
	done

BoarderDeandreAfterBattleText:
	text "Doesn't matter"
	line "where we ride."

	para "As long as"
	line "ABOMASNOW's here,"
	cont "it's perfect."
	done

SeafoamIslandsB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 36, 13, ROUTE_20, 2
	warp_event  4, 11, ROUTE_20, 3
	warp_event 13, 13, SEAFOAM_ISLANDS_B2F, 1
	warp_event 19,  5, SEAFOAM_ISLANDS_B2F, 2
	warp_event 33,  3, SEAFOAM_ISLANDS_B2F, 3

	def_coord_events

	def_bg_events
	bg_event 35, 10, BGEVENT_ITEM, SeafoamIslandsB1FHiddenBigPearl

	def_object_events
	object_event  5,  8, SPRITE_SKIER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerSkierLexie, -1
	object_event 33,  7, SPRITE_SKIER, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerSkierMadison, -1
	object_event 25,  5, SPRITE_FIREBREATHER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerFirebreatherNed, -1
	object_event 30,  7, SPRITE_BOARDER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBoarderDeandre, -1
	object_event 14, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB1FPearl, EVENT_SEAFOAM_ISLANDS_B1F_PEARL
