	object_const_def
	const ROUTE10SOUTH_HIKER
	const ROUTE10SOUTH_POKEFAN_M
	const ROUTE10SOUTH_HEX_MANIAC
	const ROUTE10SOUTH_YOUNGSTER

Route10South_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerHikerJim:
	trainer HIKER, JIM, EVENT_BEAT_HIKER_JIM, HikerJimSeenText, HikerJimBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerJimAfterBattleText
	waitbutton
	closetext
	end

TrainerPokefanmRobert:
	trainer POKEFANM, ROBERT, EVENT_BEAT_POKEFANM_ROBERT, PokefanmRobertSeenText, PokefanmRobertBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanmRobertAfterBattleText
	waitbutton
	closetext
	end

TrainerHexManiacPeggy:
	trainer HEX_MANIAC, PEGGY, EVENT_BEAT_HEX_MANIAC_PEGGY, HexManiacPeggySeenText, HexManiacPeggyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HexManiacPeggyAfterBattleText
	waitbutton
	closetext
	end

Route10SouthYoungsterScript:
	jumptextfaceplayer Route10SouthYoungsterText

Route10Sign:
	jumptext Route10SignText

HikerJimSeenText:
	text "Hahahah!"
	done

HikerJimBeatenText:
	text "Hahaha-hachoo!"
	done

HikerJimAfterBattleText:
	text "Hay fever is"
	line "making me sneeze!"
	cont "Ahahah-CHOO!"
	done

PokefanmRobertSeenText:
	text "You like #MON,"
	line "don't you?"

	para "Me too!"
	done

PokefanmRobertBeatenText:
	text "I'd have to say"
	line "that's my loss."
	done

PokefanmRobertAfterBattleText:
	text "Look what you did"
	line "to my #MON…"

	para "I won't forget"
	line "this…"
	done

HexManiacPeggySeenText:
	text "…Do you feel it?"

	para "The air grows"
	line "heavy near"
	cont "LAVENDER."

	para "Spirits linger."
	line "So do I."
	done

HexManiacPeggyBeatenText:
	text "Ah…"
	line "They've gone"
	cont "silent…"
	done

HexManiacPeggyAfterBattleText:
	text "I stay close to"
	line "LAVENDER TOWN."

	para "It's a place where"
	line "voices fade…"

	para "But memories"
	line "never do."
	done

Route10SouthYoungsterText:
	text "You need a #"
	line "FLUTE to wake"
	cont "sleeping #MON."

	para "Every trainer has"
	line "to know that!"
	done

Route10SignText:
	text "ROUTE 10"

	para "CERULEAN CITY -"
	line "LAVENDER TOWN"
	done

Route10South_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  6,  3, ROCK_TUNNEL_1F, 2

	def_coord_events

	def_bg_events
	bg_event  5,  5, BGEVENT_READ, Route10Sign

	def_object_events
	object_event 17,  8, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerHikerJim, -1
	object_event  6, 18, SPRITE_POKEFAN_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerPokefanmRobert, -1
	object_event  2, 12, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 1, TrainerHexManiacPeggy, -1
	object_event  6,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 1, Route10SouthYoungsterScript, -1
	
