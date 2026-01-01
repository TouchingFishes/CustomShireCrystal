	object_const_def
	const ROCKTUNNEL1F_POKE_BALL1
	const ROCKTUNNEL1F_POKE_BALL2
	const ROCKTUNNEL1F_BEAUTY
	const ROCKTUNNEL1F_HIKER
	const ROCKTUNNEL1F_FIREBREATHER
	const ROCKTUNNEL1F_GRANNY

RockTunnel1F_MapScripts:
	def_scene_scripts

	def_callbacks

RockTunnel1FElixer:
	itemball ELIXIR

RockTunnel1FTMSteelWing:
	itemball TM_STEEL_WING

TrainerBeautyTheresa:
	trainer BEAUTY, THERESA, EVENT_BEAT_BEAUTY_THERESA, BeautyTheresaSeenText, BeautyTheresaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyTheresaAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerBrice:
	trainer HIKER, BRICE, EVENT_BEAT_HIKER_BRICE, HikerBriceSeenText, HikerBriceBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerBriceAfterBattleText
	waitbutton
	closetext
	end

TrainerFirebreatherBurt:
	trainer FIREBREATHER, BURT, EVENT_BEAT_FIREBREATHER_BURT, FirebreatherBurtSeenText, FirebreatherBurtBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FirebreatherBurtAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumMargret:
	trainer MEDIUM, MARGRET, EVENT_BEAT_MEDIUM_MARGRET, MediumMargretSeenText, MediumMargretBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumMargretAfterBattleText
	waitbutton
	closetext
	end

BeautyTheresaSeenText:
	text "Rock TUNNEL…"
	line "A fitting place."

	para "I once trained at"
	line "VIRIDIAN GYM,"
	cont "before its doors"
	cont "fell silent."

	para "GROUND-type"
	line "#MON endure"
	line "pressure."

	para "Let me show you"
	line "what that means."
	done

BeautyTheresaBeatenText:
	text "Mm…"
	line "Well done."
	done

BeautyTheresaAfterBattleText:
	text "When GIOVANNI"
	line "disappeared,"

	para "many thought the"
	line "GYM lost its soul."

	para "But strength does"
	line "not vanish."

	para "It simply waits"
	line "beneath the earth."
	done

HikerBriceSeenText:
	text "Rock TUNNEL never"
	line "gets easier."

	para "Dark, cramped,"
	line "and full of turns."

	para "If you lose focus"
	line "in here, you're"
	cont "done."
	done

HikerBriceBeatenText:
	text "Hah… still solid"
	line "form."
	done

HikerBriceAfterBattleText:
	text "Some caves test"
	line "your strength."

	para "This one tests"
	line "your nerves."
	done


FirebreatherBurtSeenText:
	text "Step right up and"
	line "take a look!"
	done

FirebreatherBurtBeatenText:
	text "Yow! That's hot!"
	done

FirebreatherBurtAfterBattleText:
	text "The greatest fire-"
	line "breather in KANTO,"
	cont "that's me."

	para "But not the best"
	line "trainer…"
	done

MediumMargretSeenText:
	text "The air changes"
	line "near the exit."

	para "LAVENDER TOWN is"
	line "close…"

	para "Many spirits rest"
	line "there, uneasy but"
	cont "not lost."
	done

MediumMargretBeatenText:
	text "They accept you."
	done

MediumMargretAfterBattleText:
	text "Treat LAVENDER"
	line "with respect."

	para "Its history still"
	line "whispers to those"
	cont "who listen."
	done

RockTunnel1FHiddenXAccuracy:
	hiddenitem X_ACCURACY, EVENT_ROCK_TUNNEL_1F_HIDDEN_X_ACCURACY

RockTunnel1FHiddenXDefend:
	hiddenitem X_DEFEND, EVENT_ROCK_TUNNEL_1F_HIDDEN_X_DEFEND

RockTunnel1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 19,  3, ROUTE_9, 1
	warp_event 15, 25, ROUTE_10_SOUTH, 1
	warp_event  9,  3, ROCK_TUNNEL_B1F, 3
	warp_event 19,  9, ROCK_TUNNEL_1F, 7
	warp_event 31,  3, ROCK_TUNNEL_B1F, 6
	warp_event 31, 13, ROCK_TUNNEL_B1F, 1
	warp_event  5, 29, ROCK_TUNNEL_1F, 4
	warp_event 35, 31, ROCK_TUNNEL_B1F, 2

	def_coord_events

	def_bg_events
	bg_event 28,  4, BGEVENT_ITEM, RockTunnel1FHiddenXAccuracy
	bg_event 25, 15, BGEVENT_ITEM, RockTunnel1FHiddenXDefend

	def_object_events
	object_event 37, 13, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, RockTunnel1FElixer, EVENT_ROCK_TUNNEL_1F_ELIXER
	object_event 14, 15, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, RockTunnel1FTMSteelWing, EVENT_ROCK_TUNNEL_1F_TM_STEEL_WING
	object_event 10, 11, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 4, TrainerBeautyTheresa, -1
	object_event 23,  6, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 4, TrainerHikerBrice, -1
	object_event 21, 30, SPRITE_FIREBREATHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 4, TrainerFirebreatherBurt, -1
	object_event 19, 18, SPRITE_GRANNY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerMediumMargret, -1
