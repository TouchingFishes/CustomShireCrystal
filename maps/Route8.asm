	object_const_def
	const ROUTE8_BIKER1
	const ROUTE8_BIKER2
	const ROUTE8_BIKER3
	const ROUTE8_SUPER_NERD1
	const ROUTE8_SUPER_NERD2
	const ROUTE8_HEX_MANIAC1
	const ROUTE8_HEX_MANIAC2
	const ROUTE8_HEX_MANIAC3
	const ROUTE8_FRUIT_TREE

Route8_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBikerDwayne:
	trainer BIKER, DWAYNE, EVENT_BEAT_BIKER_DWAYNE, BikerDwayneSeenText, BikerDwayneBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BikerDwayneAfterBattleText
	waitbutton
	closetext
	end

TrainerBikerHarris:
	trainer BIKER, HARRIS, EVENT_BEAT_BIKER_HARRIS, BikerHarrisSeenText, BikerHarrisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BikerHarrisAfterBattleText
	waitbutton
	closetext
	end

TrainerBikerZeke:
	trainer BIKER, ZEKE, EVENT_BEAT_BIKER_ZEKE, BikerZekeSeenText, BikerZekeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BikerZekeAfterBattleText
	waitbutton
	closetext
	end

TrainerSupernerdSam:
	trainer SUPER_NERD, SAM, EVENT_BEAT_SUPER_NERD_SAM, SupernerdSamSeenText, SupernerdSamBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SupernerdSamAfterBattleText
	waitbutton
	closetext
	end

TrainerSupernerdTom:
	trainer SUPER_NERD, TOM, EVENT_BEAT_SUPER_NERD_TOM, SupernerdTomSeenText, SupernerdTomBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SupernerdTomAfterBattleText
	waitbutton
	closetext
	end

TrainerHexManiacLeah:
	trainer HEX_MANIAC, LEAH, EVENT_BEAT_HEX_MANIAC_LEAH, HexManiacLeahSeenText, HexManiacLeahBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HexManiacLeahAfterText
	waitbutton
	closetext
	end

TrainerHexManiacTammy:
	trainer HEX_MANIAC, TAMMY, EVENT_BEAT_HEX_MANIAC_TAMMY, HexManiacTammySeenText, HexManiacTammyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HexManiacTammyAfterText
	waitbutton
	closetext
	end

TrainerHexManiacLuna:
	trainer HEX_MANIAC, LUNA, EVENT_BEAT_HEX_MANIAC_LUNA, HexManiacLunaSeenText, HexManiacLunaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HexManiacLunaAfterText
	waitbutton
	closetext
	end

Route8LockedDoor:
	jumptext Route8LockedDoorText

Route8UndergroundPathSign:
	jumptext Route8UndergroundPathSignText

Route8Sign:
	jumptext Route8SignText

Route8FruitTree:
	fruittree FRUITTREE_ROUTE_8

BikerDwayneSeenText:
	text "We're the KANTO"
	line "#MON FEDERATION"
	cont "trainer group."

	para "We'll drive you"
	line "under our wheels!"
	done

BikerDwayneBeatenText:
	text "S-sorry!"
	done

BikerDwayneAfterBattleText:
	text "The KANTO #MON"
	line "FEDERATION will"
	cont "never fall!"
	done

BikerHarrisSeenText:
	text "The cops shut down"
	line "our UNDERGROUND"

	para "PATH! That really"
	line "fries me!"
	done

BikerHarrisBeatenText:
	text "F-forgive me!"
	done

BikerHarrisAfterBattleText:
	text "Wiped out by some"
	line "punk from JOHTO…"
	done

BikerZekeSeenText:
	text "We're the KANTO"
	line "#MON FEDERA-"
	cont "TION!"
	cont "Right on!"
	done

BikerZekeBeatenText:
	text "Yikes! Sorry!"
	done

BikerZekeAfterBattleText:
	text "We'll try not to"
	line "disturb anyone"
	cont "from now on…"
	done

SupernerdSamSeenText:
	text "How does the MAG-"
	line "NET TRAIN work?"
	done

SupernerdSamBeatenText:
	text "I just want to see"
	line "the MAGNET TRAIN…"
	done

SupernerdSamAfterBattleText:
	text "The power of mag-"
	line "nets is awesome!"
	done

SupernerdTomSeenText:
	text "Hm… You've got"
	line "many GYM BADGES."
	done

SupernerdTomBeatenText:
	text "Just as I thought…"
	line "You're tough!"
	done

SupernerdTomAfterBattleText:
	text "GYM BADGES give"
	line "you advantages in"
	cont "battles."
	done

HexManiacLeahSeenText:
	text "You aren't part"
	line "of the circle."

	para "That won't do."
	done

HexManiacLeahBeatenText:
	text "The spirits didn't"
	line "warn me…"
	done

HexManiacLeahAfterText:
	text "The veil is thin"
	line "tonight."

	para "When the sun sets,"
	line "we begin the"
	cont "séance."

	para "If you keep"
	line "walking…"

	para "The others will"
	line "notice you too."
	done

HexManiacTammySeenText:
	text "Can you feel the"
	line "presence?"

	para "I won't just let"
	line "someone wander in."
	done

HexManiacTammyBeatenText:
	text "No…"

	para "You're disturbing"
	line "the séance…"
	done

HexManiacTammyAfterText:
	text "Do you hear that?"

	para "No?"

	para "Good."

	para "It means they're"
	line "watching us…"

	para "Not you."
	done

HexManiacLunaSeenText:
	text "So."

	para "You passed the"
	line "others."

	para "Then the spirits"
	line "have already"
	cont "noticed you."
	done

HexManiacLunaBeatenText:
	text "…As foretold."
	done

HexManiacLunaAfterText:
	text "This road is con-"
	line "nected to spirits."

	para "At night, they"
	line "answer when we"
	cont "call."

	para "You should leave."

	para "Before something"
	line "answers you back."
	done

Route8LockedDoorText:
	text "It's locked…"
	done

Route8UndergroundPathSignText:
	text "The flyer's torn."

	para "It's impossible to"
	line "read…"
	done

Route8SignText:
	text "ROUTE 8"

	para "WEST TO LAVENDER"
	line "EAST TO SAFFRON"
	done

Route8_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  4,  4, ROUTE_8_SAFFRON_GATE, 3
	warp_event  4,  5, ROUTE_8_SAFFRON_GATE, 4

	def_coord_events

	def_bg_events
	bg_event 11,  7, BGEVENT_READ, Route8UndergroundPathSign
	bg_event 10,  5, BGEVENT_READ, Route8LockedDoor
	bg_event 52, 12, BGEVENT_READ, Route8Sign

	def_object_events
	object_event 10,  8, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 5, TrainerBikerDwayne, -1
	object_event 10,  9, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 5, TrainerBikerHarris, -1
	object_event 10, 10, SPRITE_BIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 5, TrainerBikerZeke, -1
	object_event 25,  9, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerSupernerdSam, -1
	object_event 46,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerSupernerdTom, -1
	object_event 38, 14, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, NITE, NITE, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 4, TrainerHexManiacLeah, -1
	object_event 33, 14, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, NITE, NITE, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 4, TrainerHexManiacTammy, -1
	object_event 36, 15, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_UP, 0, 0, NITE, NITE, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 0, TrainerHexManiacLuna, -1
	object_event 53,  5, SPRITE_FRUIT_TREE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route8FruitTree, -1
	

