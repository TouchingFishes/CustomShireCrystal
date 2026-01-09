	object_const_def
	const ROUTE19_SWIMMER_GIRL
	const ROUTE19_FISHER1
	const ROUTE19_FISHER2
	const ROUTE19_BLACK_BELT
	const ROUTE19_SWIMMER_GUY1
	const ROUTE19_SWIMMER_GUY2
	const ROUTE19_ENGINEER1
	const ROUTE19_ENGINEER2
	const ROUTE19_SHELLDER1
	const ROUTE19_SHELLDER2

Route19_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, Route19ClearRocksCallback

Route19ClearRocksCallback:
	checkevent EVENT_CINNABAR_ROCKS_CLEARED
	iftrue .Done
	changeblock  6,  6, $7a ; rock
	changeblock  8,  6, $7a ; rock
	changeblock 10,  6, $7a ; rock
	changeblock 12,  8, $7a ; rock
	changeblock  4,  8, $7a ; rock
	changeblock 10, 10, $7a ; rock
.Done:
	endcallback

TrainerSwimmerfDawn:
	trainer SWIMMERF, DAWN, EVENT_BEAT_SWIMMERF_DAWN, SwimmerfDawnSeenText, SwimmerfDawnBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerfDawnAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherTylor:
	trainer FISHER, TYLOR, EVENT_BEAT_FISHER_TYLOR, FisherTylorSeenText, FisherTylorBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherTylorAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherKaden:
	trainer FISHER, KADEN, EVENT_BEAT_FISHER_KADEN, FisherKadenSeenText, FisherKadenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherKadenAfterBattleText
	waitbutton
	closetext
	end

TrainerBlackbeltAkio:
	trainer BLACKBELT_T, AKIO, EVENT_BEAT_BLACKBELT_AKIO, BlackBeltAkioSeenText, BlackBeltAkioBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BlackBeltAkioAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermJerome:
	trainer SWIMMERM, JEROME, EVENT_BEAT_SWIMMERM_JEROME, SwimmermJeromeSeenText, SwimmermJeromeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermJeromeAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmermTucker:
	trainer SWIMMERM, TUCKER, EVENT_BEAT_SWIMMERM_TUCKER, SwimmermTuckerSeenText, SwimmermTuckerBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmermTuckerAfterBattleText
	waitbutton
	closetext
	end

Route19Engineer1Script:
	faceplayer
	opentext
	checkevent EVENT_CINNABAR_ROCKS_CLEARED
	iftrue .RocksCleared
	writetext Route19Engineer1Text
	waitbutton
	closetext
	end

.RocksCleared:
	writetext Route19Engineer1Text_RocksCleared
	waitbutton
	closetext
	end

Route19Engineer2Script:
	faceplayer
	opentext
	checkevent EVENT_CINNABAR_ROCKS_CLEARED
	iftrue .RocksCleared
	writetext Route19Engineer2Text
	waitbutton
	closetext
	end

.RocksCleared:
	writetext Route19Engineer2Text_RocksCleared
	waitbutton
	closetext
	end

Route19Shellder1Script:
	jumptext Route19Shellder1Text

Route19Shellder2Script:
	jumptext Route19Shellder2Text

Route19Sign:
	jumptext Route19SignText

CarefulSwimmingSign:
	jumptext CarefulSwimmingSignText

SwimmermTuckerSeenText:
	text "Pant, pant…"
	line "Just… a little…"

	para "farther… to…"
	line "FUCHSIA…"
	done

SwimmermTuckerBeatenText:
	text "I'm drowning!"
	done

SwimmermTuckerAfterBattleText:
	text "I… asked my girl-"
	line "friend to swim to"
	cont "FUCHSIA… Gasp…"
	done

SwimmerfDawnSeenText:
	text "I'm disgusted by"
	line "wimpy people!"
	done

SwimmerfDawnBeatenText:
	text "I could beat you"
	line "at swimming…"
	done

SwimmerfDawnAfterBattleText:
	text "It's a quick swim"
	line "between FUCHSIA"

	para "and SEAFOAM IS-"
	line "LANDS…"

	para "Sheesh, some big"
	line "man my boyfriend"

	para "is! What a wimp!"
	done

FisherTylorSeenText:
	text "Whoa, hey!"

	para "You ever seen"
	line "SHELLDER this"
	cont "perfect?"
	done

FisherTylorBeatenText:
	text "S-SHELLDER…!"
	done

FisherTylorAfterBattleText:
	text "Doesn't matter."

	para "SHELLDER is still"
	line "the best."
	done

FisherKadenSeenText:
	text "The tide is good."

	para "That means strong"
	line "#MON."
	done

FisherKadenBeatenText:
	text "Heh. Fair catch."
	done

FisherKadenAfterBattleText:
	text "I'll wait."

	para "The sea always"
	line "comes back."
	done

BlackBeltAkioSeenText:
	text "I train under an"
	line "old master."
	done

BlackBeltAkioBeatenText:
	text "…I still have"
	line "much to learn."
	done

BlackBeltAkioAfterBattleText:
	text "The old man says"

	para "strength means"
	line "knowing your"
	cont "limits."

	para "His teachings are"
	line "strict."

	para "His morals are"
	line "loose…"
	done

SwimmermJeromeSeenText:
	text "Swimming?"
	line "I'm lousy at it."

	para "I'm just splashing"
	line "around in these"
	cont "shallow waters."
	done

SwimmermJeromeBeatenText:
	text "I thought I could"
	line "win."
	done

SwimmermJeromeAfterBattleText:
	text "I might be bad at"
	line "swimming, but I"
	cont "love the sea."
	done

Route19Engineer1Text:
	text "Sorry. This road"
	line "is closed for"
	cont "construction."

	para "If you want to get"
	line "to CINNABAR, you'd"

	para "better go south"
	line "from PALLET TOWN."
	done

Route19Engineer1Text_RocksCleared:
	text "I'm all sweaty."
	line "Time for a swim!"
	done

Route19Engineer2Text:
	text "Who knows how long"
	line "it would take to"
	cont "move this boulder…"
	done

Route19Engineer2Text_RocksCleared:
	text "The roadwork is"
	line "finally finished."

	para "Now I can go"
	line "fishing again."
	done

Route19Shellder1Text:
	text "SHELLDER: ell-der"
	line "-der…"
	done

Route19Shellder2Text:
	text "SHELLDER: Shell"
	line "shell-shell!"
	done

Route19SignText:
	text "ROUTE 19"

	para "FUCHSIA CITY -"
	line "SEAFOAM ISLANDS"
	done

CarefulSwimmingSignText:
	text "Please be careful"
	line "if you are swim-"
	cont "ming to SEAFOAM"
	cont "ISLANDS."

	para "FUCHSIA POLICE"
	done

Route19_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  7,  3, ROUTE_19_FUCHSIA_GATE, 3
	warp_event 11, 47, FOCUS_PUNCH_HOUSE, 1

	def_coord_events

	def_bg_events
	bg_event  8, 12, BGEVENT_READ, Route19Sign
	bg_event 11,  1, BGEVENT_READ, CarefulSwimmingSign

	def_object_events
	object_event  3, 31, SPRITE_SWIMMER_GIRL, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 0, TrainerSwimmerfDawn, -1
	object_event  7, 23, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherTylor, -1
	object_event 14, 19, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherKaden, -1
	object_event 11, 38, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerSwimmermJerome, -1
	object_event  2, 31, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerSwimmermTucker, -1
	object_event 11, 43, SPRITE_BLACK_BELT, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 0, TrainerBlackbeltAkio, -1
	object_event  9,  5, SPRITE_ENGINEER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 1, Route19Engineer1Script, -1
	object_event 11,  5, SPRITE_ENGINEER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_SCRIPT, 1, Route19Engineer2Script, -1
	object_event  8, 23, SPRITE_SHELLDER, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 1, Route19Shellder1Script, -1
	object_event  6, 23, SPRITE_SHELLDER, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 1, Route19Shellder2Script, -1
