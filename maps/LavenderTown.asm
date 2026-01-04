	object_const_def
	const LAVENDERTOWN_POKEFAN_M
	const LAVENDERTOWN_HEX_MANIAC
	const LAVENDERTOWN_GRAMPS
	const LAVENDERTOWN_YOUNGSTER
	const LAVENDERTOWN_GENTLEMAN

LavenderTown_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, LavenderTownFlypointCallback

LavenderTownFlypointCallback:
	setflag ENGINE_FLYPOINT_LAVENDER
	endcallback

LavenderTownPokefanMScript:
	jumptextfaceplayer LavenderTownPokefanMText

LavenderTownHexManiacScript:
	jumptextfaceplayer LavenderTownHexManiacText

LavenderTownGrampsScript:
	jumptextfaceplayer LavenderTownGrampsText

LavenderTownYoungsterScript:
	jumptextfaceplayer LavenderTownYoungsterText

LavenderTownHexScholarScript:
	faceplayer
	opentext
	checkevent EVENT_BEAT_HEX_MANIAC_LUNA
	iffalse .NotReady
	checkevent EVENT_GOT_TM_HEX
	iftrue .AlreadyGotIt

	writetext HexScholarReadyText
	verbosegiveitem TM_HEX
	iffalse .BagFull
	setevent EVENT_GOT_TM_HEX

	writetext HexScholarAfterGiveText
	waitbutton
	closetext
	end

.NotReady:
	writetext HexScholarNotReadyText
	waitbutton
	closetext
	end

.AlreadyGotIt:
	writetext HexScholarRepeatText
	waitbutton
	closetext
	end

.BagFull:
	writetext HexScholarBagFullText
	waitbutton
	closetext
	end

LavenderTownSign:
	jumptext LavenderTownSignText

KantoRadioStationSign:
	jumptext KantoRadioStationSignText

VolunteerPokemonHouseSign:
	jumptext VolunteerPokemonHouseSignText

SoulHouseSign:
	jumptext SoulHouseSignText

LavenderPokecenterSignText:
	jumpstd PokecenterSignScript

LavenderMartSignText:
	jumpstd MartSignScript

LavenderTownPokefanMText:
	text "That's quite some"
	line "building, eh?"

	para "It's KANTO's RADIO"
	line "TOWER."
	done

LavenderTownHexManiacText:
	text "They tore down"
	line "#MON TOWER and"

	para "built the RADIO"
	line "TOWER to boost"
	cont "the signal around"
	cont "LAVENDER TOWN."

	para "Not everyone was"
	line "happy about it."

	para "Some folks started"
	line "dressing like"
	cont "witches…"

	para "A quiet way to"
	line "remember what was"
	cont "lost."
	done

LavenderTownGrampsText:
	text "People come from"
	line "all over to pay"

	para "their respects to"
	line "the departed souls"
	cont "of #MON."
	done

LavenderTownYoungsterText:
	text "You need a #"
	line "FLUTE to wake"
	cont "sleeping #MON."

	para "Every trainer has"
	line "to know that!"
	done

HexScholarNotReadyText:
	text "…You feel it,"
	line "don't you?"

	para "Something disturbs"
	line "ROUTE 8 at night."

	para "Come back after"
	line "you've witnessed"
	cont "it."
	done

HexScholarReadyText:
	text "So."

	para "You stopped their"
	line "pointless séance…"

	para "That is great!"

	para "Then this belongs"
	line "with you."
	done

HexScholarAfterGiveText:
	text "TM HEX grows"
	line "stronger when the"
	cont "target is already"
	cont "suffering."

	para "Poison."

	para "Burn."

	para "Sleep."

	para "Pain calls to"
	line "pain."
	done

HexScholarRepeatText:
	text "HEX is very use-"
	line "ful. It helped me"
	cont "win many battles,"

	para "when I was still"
	line "young and traveled"
	cont "around the world."
	done

HexScholarBagFullText:
	text "Your bag is too"
	line "heavy."

	para "Make space."

	para "Some things don't"
	line "like being kept"
	cont "waiting."
	done


LavenderTownSignText:
	text "LAVENDER TOWN"

	para "The Noble Purple"
	line "Town"
	done

KantoRadioStationSignText:
	text "KANTO RADIO"
	line "STATION"

	para "Your Favorite"
	line "Programs On-Air"
	cont "Around the Clock!"
	done

VolunteerPokemonHouseSignText:
	text "LAVENDER VOLUNTEER"
	line "#MON HOUSE"
	done

SoulHouseSignText:
	text "SOUL HOUSE"

	para "May the Souls of"
	line "#MON Rest Easy"
	done

LavenderTown_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, LAVENDER_POKECENTER_1F, 1
	warp_event  5,  9, MR_FUJIS_HOUSE, 1
	warp_event  3, 13, LAVENDER_SPEECH_HOUSE, 1
	warp_event  7, 13, LAVENDER_NAME_RATER, 1
	warp_event  1,  5, LAVENDER_MART, 2
	warp_event 13, 11, SOUL_HOUSE, 1
	warp_event 14,  5, LAV_RADIO_TOWER_1F, 1

	def_coord_events

	def_bg_events
	bg_event 11,  3, BGEVENT_READ, LavenderTownSign
	bg_event 15,  7, BGEVENT_READ, KantoRadioStationSign
	bg_event  3,  9, BGEVENT_READ, VolunteerPokemonHouseSign
	bg_event 15, 13, BGEVENT_READ, SoulHouseSign
	bg_event  6,  5, BGEVENT_READ, LavenderPokecenterSignText
	bg_event  2,  5, BGEVENT_READ, LavenderMartSignText

	def_object_events
	object_event 12,  7, SPRITE_POKEFAN_M, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, LavenderTownPokefanMScript, -1
	object_event  2, 15, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, LavenderTownHexManiacScript, -1
	object_event 14, 12, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, LavenderTownGrampsScript, -1
	object_event  7, 11, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 1, LavenderTownYoungsterScript, -1
	object_event  6,  7, SPRITE_GENTLEMAN, SPRITEMOVEDATA_WANDER, 1, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 1, LavenderTownHexScholarScript, -1
