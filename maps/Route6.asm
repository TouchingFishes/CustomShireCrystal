	object_const_def
	const ROUTE6_FAT_GUY
	const ROUTE6_POKEFAN_M1
	const ROUTE6_POKEFAN_M2
	const ROUTE6_SUPER_NERD
	const ROUTE6_COOLTRAINER_F
	const ROUTE6_POKE_BALL

Route6_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerPokefanmRex:
	trainer POKEFANM, REX, EVENT_BEAT_POKEFANM_REX, PokefanmRexSeenText, PokefanmRexBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanmRexAfterBattleText
	waitbutton
	closetext
	end

TrainerPokefanmAllan:
	trainer POKEFANM, ALLAN, EVENT_BEAT_POKEFANM_ALLAN, PokefanmAllanSeenText, PokefanmAllanBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokefanmAllanAfterBattleText
	waitbutton
	closetext
	end

TrainerSuperNerdRuss:
	trainer SUPER_NERD, RUSS, EVENT_BEAT_SUPER_NERD_RUSS, SuperNerdRussSeenText, SuperNerdRussBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SuperNerdRussAfterBattleText
	waitbutton
	closetext
	end

TrainerAromaLadyRose:
	trainer AROMA_LADY, ROSE, EVENT_BEAT_AROMA_LADY_ROSE, AromaLadyRoseSeenText, AromaLadyRoseBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext AromaLadyRoseAfterBattleText
	waitbutton
	closetext
	end

TrainerPokerangerMCarlos:
	trainer POKERANGER_M, CARLOS, EVENT_BEAT_POKERANGER_M_CARLOS, PokerangerMCarlosSeenText, PokerangerMCarlosBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokerangerMCarlosAfterBattleText
	waitbutton
	closetext
	end

TrainerPokerangerFAshlee:
	trainer POKERANGER_F, ASHLEE, EVENT_BEAT_POKERANGER_F_ASHLEE, PokerangerFAshleeSeenText, PokerangerFAshleeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokerangerFAshleeAfterBattleText
	waitbutton
	closetext
	end

Route6PokefanMScript:
	jumptextfaceplayer Route6PokefanMText

Route6UndergroundPathSign:
	jumptext Route6UndergroundPathSignText

Route6PhanpyScript:
	jumptext Route6PhanpyText

Route6TeddiursaScript:
	jumptext Route6TeddiursaText

Route6TMGrassKnot:
	itemball TM_GRASS_KNOT

Route6PokefanMText:
	text "The road is closed"
	line "until the problem"

	para "at the POWER PLANT"
	line "is solved."
	done

Route6UndergroundPathSignText:
	text "UNDERGROUND PATH"

	para "CERULEAN CITY -"
	line "VERMILION CITY"
	done

PokefanmRexSeenText:
	text "My PHANPY is the"
	line "cutest in the"
	cont "world."
	done

PokefanmRexBeatenText:
	text "My PHANPY!"
	done

PokefanmRexAfterBattleText:
	text "Look how adorable"
	line "my PHANPY acts!"

	para "Isn't it cute"
	line "enough to make"
	cont "your heart melt?"
	done

PokefanmAllanSeenText:
	text "My TEDDIURSA is"
	line "the cutest in the"
	cont "world."
	done

PokefanmAllanBeatenText:
	text "My TEDDIURSA!"
	done

PokefanmAllanAfterBattleText:
	text "Look how adorable"
	line "my TEDDIURSA acts!"

	para "Isn't it cute"
	line "enough to make"
	cont "your heart melt?"
	done

SuperNerdRussSeenText:
	text "This route was"
	line "supposed to be"
	cont "peaceful."

	para "Battling is the"
	line "only quiet thing"
	cont "left!"
	done

SuperNerdRussBeatenText:
	text "Even that didn't"
	line "go my way…"
	done

SuperNerdRussAfterBattleText:
	text "They call this a"
	line "romantic pathway…"

	para "I just wanted a"
	line "quiet route to"
	cont "walk and think."

	para "Guess I picked the"
	line "wrong place."
	done

AromaLadyRoseSeenText:
	text "Oh sorry."

	para "I was waiting for"
	line "someone special…"

	para "But I suppose a"
	line "battle can help"
	cont "pass the time."
	done

AromaLadyRoseBeatenText:
	text "Heh… I got"
	line "distracted."
	done

AromaLadyRoseAfterBattleText:
	text "He said he'd meet"
	line "me here."

	para "I hope he hasn't"
	line "gotten lost…"
	done

PokerangerMCarlosSeenText:
	text "Hey."

	para "I'm out here with"
	line "my girlfriend."
	done

PokerangerMCarlosBeatenText:
	text "Guess I wanted to"
	line "show off."
	done

PokerangerMCarlosAfterBattleText:
	text "Still having fun"
	line "ASHLEE?"
	done

PokerangerFAshleeSeenText:
	text "Sorry!"

	para "We're kind of in"
	line "the middle of"
	cont "something."
	done

PokerangerFAshleeBeatenText:
	text "Oops…"
	done

PokerangerFAshleeAfterBattleText:
	text "I am. Thanks."
	done

Route6PhanpyText:
	text "Phan-fun"
	done

Route6TeddiursaText:
	text "Cwa?"
	done

Route6_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 17,  9, ROUTE_6_UNDERGROUND_PATH_ENTRANCE, 1
	warp_event  6,  1, ROUTE_6_SAFFRON_GATE, 3

	def_coord_events

	def_bg_events
	bg_event 19, 11, BGEVENT_READ, Route6UndergroundPathSign

	def_object_events
	object_event 17, 10, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 2, Route6PokefanMScript, EVENT_ROUTE_5_6_POKEFAN_M_BLOCKS_UNDERGROUND_PATH
	object_event 10, 30, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerPokefanmRex, -1
	object_event 12, 30, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerPokefanmAllan, -1
	object_event  4, 17, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINCLOCKWISE, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 2, TrainerSuperNerdRuss, -1
	object_event  2, 26, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerAromaLadyRose, -1
	object_event 14, 16, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerPokerangerMCarlos, -1
	object_event 15, 16, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerPokerangerFAshlee, -1
	object_event  9, 30, SPRITE_PHANPY, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route6PhanpyScript, -1
	object_event 13, 30, SPRITE_TEDDIURSA, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, Route6TeddiursaScript, -1
	object_event  1, 31, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route6TMGrassKnot, EVENT_GOT_ROUTE_6_TM_GRASS_KNOT
