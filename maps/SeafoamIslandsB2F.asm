	object_const_def
	const SEAFOAMISLANDSB2F_SUPER_NERD
	const SEAFOAMISLANDSB2F_ACE_TRAINER_M
	const SEAFOAMISLANDSB2F_POKE_BALL1
	const SEAFOAMISLANDSB2F_POKE_BALL2

SeafoamIslandsB2F_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerCollectorBrady:
	trainer COLLECTOR, BRADY, EVENT_BEAT_COLLECTOR_BRADY, CollectorBradySeenText, CollectorBradyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CollectorBradyAfterText
	waitbutton
	closetext
	end

TrainerAceTrainerMSteve:
	trainer ACE_TRAINERM, STEVE, EVENT_BEAT_ACE_TRAINERM_STEVE, AceTrainerMSteveSeenText, AceTrainerMSteveBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext AceTrainerMSteveAfterText
	waitbutton
	closetext
	end

SeafoamIslandsB2FWaterStone:
	itemball WATER_STONE

SeafoamIslandsB2FNugget:
	itemball NUGGET

CollectorBradySeenText:
	text "Hold it!"

	para "You didn't come"
	line "here for the ice,"
	cont "did you?"

	para "I'm tracking a"
	line "legendary #MON."

	para "ARTICUNO."
	done

CollectorBradyBeatenText:
	text "So much for my"
	line "perfect theory…"
	done

CollectorBradyAfterText:
	text "ARTICUNO won't"
	line "appear just for"
	cont "anyone."

	para "This place listens"
	line "to the seas."

	para "And the seas obey"
	line "a greater bird."

	para "A vast, silver"
	line "shadow…"

	para "The guardian of"
	line "the deep."

	para "Until that one is"
	line "found…"

	para "The ice remains"
	line "silent."
	done

AceTrainerMSteveSeenText:
	text "This place is like"
	line "a frozen laby-"
	cont "rinth!"
	done

AceTrainerMSteveBeatenText:
	text "Hah…"
	line "I think I'm lost…"
	done

AceTrainerMSteveAfterText:
	text "This may be the"
	line "wrong way…"
	done

SeafoamIslandsB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13, 13, SEAFOAM_ISLANDS_B1F, 3
	warp_event 19,  7, SEAFOAM_ISLANDS_B1F, 4
	warp_event 33,  3, SEAFOAM_ISLANDS_B1F, 5
	warp_event  5,  3, SEAFOAM_ISLANDS_B3F, 1
	warp_event 11, 11, SEAFOAM_ISLANDS_B3F, 2
	warp_event 37,  9, SEAFOAM_ISLANDS_B3F, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerCollectorBrady, -1
	object_event 29,  8, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerAceTrainerMSteve, -1
	object_event  2, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB2FWaterStone, EVENT_SEAFOAM_ISLANDS_B2F_WATER_STONE
	object_event 15, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB2FNugget, EVENT_SEAFOAM_ISLANDS_B2F_NUGGET
