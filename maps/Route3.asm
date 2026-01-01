	object_const_def
	const ROUTE3_FIREBREATHER
	const ROUTE3_YOUNGSTER1
	const ROUTE3_YOUNGSTER2
	const ROUTE3_HIKER
	const ROUTE3_ENGINEER
	const ROUTE3_CAMPER
	const ROUTE3_BEAUTY

Route3_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerFirebreatherOtis:
	trainer FIREBREATHER, OTIS, EVENT_BEAT_FIREBREATHER_OTIS, FirebreatherOtisSeenText, FirebreatherOtisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FirebreatherOtisAfterBattleText
	waitbutton
	closetext
	end

TrainerYoungsterWarren:
	trainer YOUNGSTER, WARREN, EVENT_BEAT_YOUNGSTER_WARREN, YoungsterWarrenSeenText, YoungsterWarrenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterWarrenAfterBattleText
	waitbutton
	closetext
	end

TrainerYoungsterJimmy:
	trainer YOUNGSTER, JIMMY, EVENT_BEAT_YOUNGSTER_JIMMY, YoungsterJimmySeenText, YoungsterJimmyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext YoungsterJimmyAfterBattleText
	waitbutton
	closetext
	end

TrainerHikerClark:
	trainer HIKER, CLARK, EVENT_BEAT_HIKER_CLARK, HikerClarkSeenText, HikerClarkBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HikerClarkAfterBattleText
	waitbutton
	closetext
	end

TrainerEngineerFlint:
	trainer ENGINEER, FLINT, EVENT_BEAT_ENGINEER_FLINT, EngineerFlintSeenText, EngineerFlintBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext EngineerFlintAfterBattleText
	waitbutton
	closetext
	end

TrainerPokerangerMAlain:
	trainer POKERANGER_M, ALAIN, EVENT_BEAT_POKERANGER_M_ALAIN, PokerangerMAlainSeenText, PokerangerMAlainBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PokerangerMAlainAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautyVeronica:
	trainer BEAUTY, VERONICA, EVENT_BEAT_BEAUTY_VERONICA, BeautyVeronicaSeenText, BeautyVeronicaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyVeronicaAfterBattleText
	waitbutton
	closetext
	end

MtMoonOldLadyScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TM_GYRO_BALL_FROM_MT_MOON_LADY
	iftrue .AfterGift
	writetext MtMoonOldLadyIntroText
	promptbutton
	verbosegiveitem TM_GYRO_BALL
	setevent EVENT_GOT_TM_GYRO_BALL_FROM_MT_MOON_LADY
	closetext
	end

.AfterGift:
	writetext MtMoonOldLadyAfterText
	waitbutton
	closetext
	end

Route3MtMoonSquareSign:
	jumptext Route3MtMoonSquareSignText

FirebreatherOtisSeenText:
	text "Ah! The weather's"
	line "as fine as ever."
	done

FirebreatherOtisBeatenText:
	text "It's sunny, but"
	line "I'm all wet…"
	done

FirebreatherOtisAfterBattleText:
	text "When it rains,"
	line "it's hard to get"
	cont "ignition…"
	done

YoungsterWarrenSeenText:
	text "Hmmm… I don't know"
	line "what to do…"
	done

YoungsterWarrenBeatenText:
	text "I knew I'd lose…"
	done

YoungsterWarrenAfterBattleText:
	text "You looked strong."

	para "I was afraid to"
	line "take you on…"
	done

YoungsterJimmySeenText:
	text "I can run like the"
	line "wind!"
	done

YoungsterJimmyBeatenText:
	text "Blown away!"
	done

YoungsterJimmyAfterBattleText:
	text "I wear shorts the"
	line "whole year round."

	para "That's my fashion"
	line "policy."
	done

HikerClarkSeenText:
	text "MT.MOON's just"
	line "ahead."

	para "The trail gets"
	line "rocky fast,"

	para "so I'm warming up"
	line "out here first."
	done

HikerClarkBeatenText:
	text "Ha! Good footing"
	line "wins again!"
	done

HikerClarkAfterBattleText:
	text "GOLBAT swarm the"
	line "cave once you're"
	cont "inside."

	para "Bring plenty of"
	line "light and CAUTION."
	done

EngineerFlintSeenText:
	text "You heading toward"
	line "MT.MOON?"

	para "Used to be solid"
	line "rock all through"
	cont "there."
	done

EngineerFlintBeatenText:
	text "Heh, figures."
	done

EngineerFlintAfterBattleText:
	text "All that digging"
	line "for MOON STONES…"

	para "Changed the cave's"
	line "layout completely."

	para "You can still see"
	line "the scars if you"
	cont "know where to look."
	done

PokerangerMAlainSeenText:
	text "I patrol the paths"
	line "most trainers rush"
	cont "through."

	para "Places like this"
	line "need someone who"
	cont "pays attention."
	done

PokerangerMAlainBeatenText:
	text "Good instincts."
	done

PokerangerMAlainAfterBattleText:
	text "You notice your"
	line "surroundings."

	para "That keeps both"
	line "you and your"
	cont "#MON safe."
	done

BeautyVeronicaSeenText:
	text "See my NIDOQUEEN?"

	para "I searched MT.MOON"
	line "myself for the"
	cont "MOON STONE."

	para "That makes all the"
	line "difference."
	done

BeautyVeronicaBeatenText:
	text "…So you earned"
	line "yours too."
	done

BeautyVeronicaAfterBattleText:
	text "Power feels better"
	line "when you work for"
	cont "it."

	para "My NIDOQUEEN and I"
	line "proved that."
	done

MtMoonOldLadyIntroText:
	text "Oh… MT.MOON."

	para "It used to be so"
	line "quiet here."

	para "Just the sound of"
	line "steps on stone,"
	cont "and the moonlight"
	cont "above."

	para "Now everyone is in"
	line "such a hurry."

	para "Battling, rushing,"
	line "trying to be"
	cont "faster than the"
	cont "world."

	para "I never liked"
	line "that."

	para "There's strength"
	line "in taking things"
	cont "slow."

	para "In letting others"
	line "rush ahead…"

	para "And striking when"
	line "they least expect"
	cont "it."

	para "This TM teaches"
	line "GYRO BALL."

	para "The slower the"
	line "#MON, the"
	cont "harder it hits."

	para "It suits me."

	para "I hope it suits"
	line "you, too."
	done

MtMoonOldLadyAfterText:
	text "MT.MOON hasn't"
	line "really changed."

	para "People have."

	para "Don't be afraid"
	line "to move at your"
	cont "own pace."

	para "The world will"
	line "wait."
	done


Route3MtMoonSquareSignText:
	text "MT.MOON SQUARE"

	para "Just go up the"
	line "stairs."
	done

Route3_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 64,  3, MOUNT_MOON, 1
	warp_event 57,  7, MOUNT_MOON_POKECENTER_1F, 1

	def_coord_events

	def_bg_events
	bg_event 55, 17, BGEVENT_READ, Route3MtMoonSquareSign

	def_object_events
	object_event 26, 30, SPRITE_FIREBREATHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerFirebreatherOtis, -1
	object_event 10, 25, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerYoungsterWarren, -1
	object_event 16, 21, SPRITE_YOUNGSTER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerYoungsterJimmy, -1
	object_event 47, 31, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 2, TrainerHikerClark, -1
	object_event 59, 18, SPRITE_ENGINEER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_YELLOW, OBJECTTYPE_TRAINER, 1, TrainerEngineerFlint, -1
	object_event 52, 23, SPRITE_CAMPER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 3, TrainerPokerangerMAlain, -1
	object_event 38, 25, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBeautyVeronica, -1
	object_event 60,  9, SPRITE_GRANNY, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MtMoonOldLadyScript, -1
