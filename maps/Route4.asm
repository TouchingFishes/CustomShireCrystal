	object_const_def
	const ROUTE4_YOUNGSTER
	const ROUTE4_LASS1
	const ROUTE4_LASS2
	const ROUTE4_POKE_BALL

Route4_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerBirdKeeperHank:
	trainer BIRD_KEEPER, HANK, EVENT_BEAT_BIRD_KEEPER_HANK, BirdKeeperHankSeenText, BirdKeeperHankBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BirdKeeperHankAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerHope:
	trainer PICNICKER, HOPE, EVENT_BEAT_PICNICKER_HOPE, PicnickerHopeSeenText, PicnickerHopeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerHopeAfterBattleText
	waitbutton
	closetext
	end

TrainerPicnickerSharon:
	trainer PICNICKER, SHARON, EVENT_BEAT_PICNICKER_SHARON, PicnickerSharonSeenText, PicnickerSharonBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext PicnickerSharonAfterBattleText
	waitbutton
	closetext
	end

Route4BlackbeltMegaPunchScript:
	faceplayer
	opentext
	writetext Route4MegaPunchIntroText
	yesorno
	iffalse .Refused

	setval MOVETUTOR_MEGA_PUNCH
	special MoveTutor
	ifequal FALSE, .Taught

	writetext Route4MegaPunchNopeText
	waitbutton
	closetext
	end

.Taught:
	writetext Route4MegaPunchAfterText
	waitbutton
	closetext
	end

.Refused:
	writetext Route4MegaPunchRefuseText
	waitbutton
	closetext
	end

Route4BlackbeltMegaKickScript:
	faceplayer
	opentext
	writetext Route4MegaKickIntroText
	yesorno
	iffalse .Refused

	setval MOVETUTOR_MEGA_KICK
	special MoveTutor
	ifequal FALSE, .Taught

	writetext Route4MegaKickNopeText
	waitbutton
	closetext
	end

.Taught:
	writetext Route4MegaKickAfterText
	waitbutton
	closetext
	end

.Refused:
	writetext Route4MegaKickRefuseText
	waitbutton
	closetext
	end

MtMoonSquareSign:
	jumptext MtMoonSquareSignText

Route4HPUp:
	itemball HP_UP

Route4HiddenWaterStone:
	hiddenitem WATER_STONE, EVENT_ROUTE_4_HIDDEN_WATER_STONE

Route4HiddenTMWaterPulse:
	hiddenitem TM_WATER_PULSE, EVENT_ROUTE_4_HIDDEN_TM_WATER_PULSE

BirdKeeperHankSeenText:
	text "I'm raising my"
	line "#MON. Want to"
	cont "battle with me?"
	done

BirdKeeperHankBeatenText:
	text "Ack! I lost that"
	line "one…"
	done

BirdKeeperHankAfterBattleText:
	text "If you have a"
	line "specific #MON"

	para "that you want to"
	line "raise, put it out"

	para "first, then switch"
	line "it right away."

	para "That's how to do"
	line "it."
	done

PicnickerHopeSeenText:
	text "I have a feeling"
	line "that I can win."

	para "Let's see if I'm"
	line "right!"
	done

PicnickerHopeBeatenText:
	text "Aww, you are too"
	line "strong."
	done

PicnickerHopeAfterBattleText:
	text "I heard CLEFAIRY"
	line "appear at MT.MOON."

	para "But where could"
	line "they be?"
	done

PicnickerSharonSeenText:
	text "Um…"
	line "I…"
	done

PicnickerSharonBeatenText:
	text "…"
	done

PicnickerSharonAfterBattleText:
	text "……I'll go train"
	line "some more…"
	done

Route4MegaPunchIntroText:
	text "I am a KARATE"
	line "MASTER!"

	para "I will teach your"
	line "#MON a powerful"
	cont "move!"

	para "MEGA PUNCH!"

	para "Want me to teach"
	line "it?"
	done

Route4MegaPunchAfterText:
	text "MEGA PUNCH is a"
	line "straightforward"
	cont "attack!"

	para "Train hard!"
	done

Route4MegaPunchRefuseText:
	text "Hah! Power fears"
	line "the hesitant!"
	done

Route4MegaPunchNopeText:
	text "That #MON lacks"
	line "the discipline!"
	done

Route4MegaKickIntroText:
	text "I am a KARATE"
	line "MASTER!"

	para "I will teach your"
	line "#MON a deadly"
	cont "move!"

	para "MEGA KICK!"

	para "Shall I teach it?"
	done

Route4MegaKickAfterText:
	text "MEGA KICK is"
	line "devastating!"

	para "But it demands"
	line "focus!"
	done

Route4MegaKickRefuseText:
	text "A true fighter"
	line "never hesitates!"
	done

Route4MegaKickNopeText:
	text "That #MON can't"
	line "handle the power!"
	done

MtMoonSquareSignText:
	text "MT.MOON SQUARE"

	para "Just go up the"
	line "stairs."
	done

Route4_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  5, MOUNT_MOON, 2

	def_coord_events

	def_bg_events
	bg_event  3,  7, BGEVENT_READ, MtMoonSquareSign
	bg_event 10,  3, BGEVENT_ITEM, Route4HiddenWaterStone
	bg_event 31, 14, BGEVENT_ITEM, Route4HiddenTMWaterPulse

	def_object_events
	object_event 16,  9, SPRITE_BIRD_KEEPER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerBirdKeeperHank, -1
	object_event  9,  8, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerPicnickerHope, -1
	object_event 27,  8, SPRITE_PICNICKER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 4, TrainerPicnickerSharon, -1
	object_event 43,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route4HPUp, EVENT_ROUTE_4_HP_UP
	object_event 22,  3, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route4BlackbeltMegaPunchScript, -1
	object_event 19,  3, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route4BlackbeltMegaKickScript, -1
