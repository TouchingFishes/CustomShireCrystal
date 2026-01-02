	object_const_def
	const ROCKTUNNELB1F_POKE_BALL1
	const ROCKTUNNELB1F_POKE_BALL2
	const ROCKTUNNELB1F_POKE_BALL3
	const ROCKTUNNELB1F_PICNICKER
	const ROCKTUNNELB1F_POKEMANIAC
	const ROCKTUNNELB1F_CAMPER

RockTunnelB1F_MapScripts:
	def_scene_scripts

	def_callbacks

RockTunnelB1FIron:
	itemball IRON

RockTunnelB1FPPUp:
	itemball PP_UP

RockTunnelB1FRevive:
	itemball REVIVE

TrainerPokerangerFNora:
	trainer POKERANGER_F, NORA, EVENT_BEAT_POKERANGER_F_NORA, PokerangerFNoraSeenText, PokerangerFNoraBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokerangerFNoraAfterBattleText
	waitbutton
	closetext
	end

TrainerPokemaniacRon:
	trainer POKEMANIAC, RON, EVENT_BEAT_POKEMANIAC_RON, PokemaniacRonSeenText, PokemaniacRonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokemaniacRonAfterBattleText
	waitbutton
	closetext
	end

TrainerCamperDale:
	trainer CAMPER, DALE, EVENT_BEAT_CAMPER_DALE, CamperDaleSeenText, CamperDaleBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperDaleAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerLenny:
	trainer HIKER, LENNY, EVENT_BEAT_HIKER_LENNY, HikerLennySeenText, HikerLennyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerLennyAfterBattleText
	waitbutton
	closetext
	end

RockTunnelB1FHiddenMaxPotion:
	hiddenitem MAX_POTION, EVENT_ROCK_TUNNEL_B1F_HIDDEN_MAX_POTION

RockTunnelB1FHiddenTMEarthquake:
	hiddenitem TM_EARTHQUAKE, EVENT_ROCK_TUNNEL_B1F_HIDDEN_TM_EARTHQUAKE

PokerangerFNoraSeenText:
	text "I keep watch so"
	line "no one gets lost."
	done

PokerangerFNoraBeatenText:
	text "Good awareness."
	done

PokerangerFNoraAfterBattleText:
	text "Keep going. You"
	line "almost made it to"
	line "LAVENDER."
	done

PokemaniacRonSeenText:
	text "Heh… hear that?"

	para "Footsteps echo"
	line "different in here."

	para "Perfect place for"
	line "rare #MON!"
	done

PokemaniacRonBeatenText:
	text "Wha-already?!"
	done

PokemaniacRonAfterBattleText:
	text "Caves bring out"
	line "the strangest"

	para "and strongest"
	line "#MON."

	para "I'm not leaving"
	line "until I find them!"
	done

CamperDaleSeenText:
	text "I thought camping"
	line "would toughen me"
	cont "up…"

	para "But caves are a"
	line "whole different"
	cont "story."
	done

CamperDaleBeatenText:
	text "Guess I still"
	line "need practice…"
	done

CamperDaleAfterBattleText:
	text "Once I'm through"
	line "here, the rest of"
	cont "KANTO can't scare"
	cont "me anymore."
	done

HikerLennySeenText:
	text "These tunnels go"
	line "on longer than"
	cont "they should."

	para "Rock TUNNEL tests"
	line "your legs as much"
	cont "as your nerves."
	done

HikerLennyBeatenText:
	text "Whew… you've got"
	line "staying power."
	done

HikerLennyAfterBattleText:
	text "Once you see the"
	line "light at the end,"

	para "you'll never take"
	line "daylight for"
	cont "granted again."
	done

RockTunnelB1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  3, ROCK_TUNNEL_1F, 6
	warp_event 17,  9, ROCK_TUNNEL_1F, 8
	warp_event 23,  3, ROCK_TUNNEL_1F, 3
	warp_event 25, 23, ROCK_TUNNEL_B1F, 5
	warp_event 21, 33, ROCK_TUNNEL_B1F, 4
	warp_event 37,  3, ROCK_TUNNEL_1F, 5

	def_coord_events

	def_bg_events
	bg_event  4, 14, BGEVENT_ITEM, RockTunnelB1FHiddenMaxPotion
	bg_event 32, 30, BGEVENT_ITEM, RockTunnelB1FHiddenTMEarthquake

	def_object_events
	object_event  7, 25, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, RockTunnelB1FIron, EVENT_ROCK_TUNNEL_B1F_IRON
	object_event  6, 17, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, RockTunnelB1FPPUp, EVENT_ROCK_TUNNEL_B1F_PP_UP
	object_event 15,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, RockTunnelB1FRevive, EVENT_ROCK_TUNNEL_B1F_REVIVE
	object_event  6,  8, SPRITE_PICNICKER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerPokerangerFNora, -1
	object_event 34, 25, SPRITE_POKEMANIAC, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 3, TrainerPokemaniacRon, -1
	object_event 16, 22, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 2, TrainerCamperDale, -1
	object_event 25, 14, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerHikerLenny, -1
