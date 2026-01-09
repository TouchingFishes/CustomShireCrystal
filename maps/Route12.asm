	object_const_def
	const ROUTE12_FISHER1
	const ROUTE12_FISHER2
	const ROUTE12_FISHER3
	const ROUTE12_FISHER4
	const ROUTE12_FISHER5
	const ROUTE12_FISHER6
	const ROUTE12_HEX_MANIAC
	const ROUTE12_CAMPER
	const ROUTE12_SWIMMMERM
	const ROUTE12_COOLTRAINER_F
	const ROUTE12_POKE_BALL1
	const ROUTE12_POKE_BALL2

Route12_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerFisherKyle:
	trainer FISHER, KYLE, EVENT_BEAT_FISHER_KYLE, FisherKyleSeenText, FisherKyleBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherKyleAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherMartin:
	trainer FISHER, MARTIN, EVENT_BEAT_FISHER_MARTIN, FisherMartinSeenText, FisherMartinBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherMartinAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherStephen:
	trainer FISHER, STEPHEN, EVENT_BEAT_FISHER_STEPHEN, FisherStephenSeenText, FisherStephenBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherStephenAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherBarney:
	trainer FISHER, BARNEY, EVENT_BEAT_FISHER_BARNEY, FisherBarneySeenText, FisherBarneyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherBarneyAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherZachary:
	trainer FISHER, ZACHARY, EVENT_BEAT_FISHER_BARNEY, FisherZacharySeenText, FisherZacharyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherZacharyAfterBattleText
	waitbutton
	closetext
	end

TrainerFisherTravis:
	trainer FISHER, TRAVIS, EVENT_BEAT_FISHER_BARNEY, FisherTravisSeenText, FisherTravisBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext FisherTravisAfterBattleText
	waitbutton
	closetext
	end

TrainerHexManiacTasha:
	trainer HEX_MANIAC, TASHA, EVENT_BEAT_HEX_MANIAC_TASHA, HexManiacTashaSeenText, HexManiacTashaBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext HexManiacTashaAfterBattleText
	waitbutton
	closetext
	end

TrainerCamperThomas:
	trainer CAMPER, THOMAS, EVENT_BEAT_CAMPER_THOMAS, CamperThomasSeenText, CamperThomasBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperThomasAfterBattleText
	waitbutton
	closetext
	end

TrainerSwimmerMDaryl:
	trainer SWIMMERM, DARYL, EVENT_BEAT_SWIMMERM_DARYL, SwimmerMDarylSeenText, SwimmerMDarylBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerMDarylAfterBattleText
	waitbutton
	closetext
	end

TrainerGuitaristMomo:
	trainer GUITARIST, MOMO, EVENT_BEAT_GUITARIST_MOMO, GuitaristMomoSeenText, GuitaristMomoBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext GuitaristMomoAfterBattleText
	waitbutton
	closetext
	end

Route12Sign:
	jumptext Route12SignText

FishingSpotSign:
	jumptext FishingSpotSignText

Route12Calcium:
	itemball CALCIUM

Route12TMSludgeBomb:
	itemball TM_SLUDGE_BOMB

Route12HiddenElixer:
	hiddenitem ELIXIR, EVENT_ROUTE_12_HIDDEN_ELIXER

FisherMartinSeenText:
	text "Patience is the"
	line "key to both fish-"
	cont "ing and #MON."
	done

FisherMartinBeatenText:
	text "Gwaaah!"
	done

FisherMartinAfterBattleText:
	text "I'm too impatient"
	line "for fishing…"
	done

FisherStephenSeenText:
	text "I feel so content,"
	line "fishing while lis-"
	cont "tening to some"
	cont "tunes on my radio."
	done

FisherStephenBeatenText:
	text "My stupid radio"
	line "distracted me!"
	done

FisherStephenAfterBattleText:
	text "Have you checked"
	line "out KANTO's radio"

	para "programs? We get a"
	line "good variety here."
	done

FisherBarneySeenText:
	text "What's most impor-"
	line "tant in our every-"
	cont "day lives?"
	done

FisherBarneyBeatenText:
	text "The answer is"
	line "coming up next!"
	done

FisherBarneyAfterBattleText:
	text "I think electric-"
	line "ity is the most"

	para "important thing in"
	line "our daily lives."

	para "If it weren't,"
	line "people wouldn't"

	para "have made such a"
	line "fuss when the"

	para "POWER PLANT went"
	line "out of commission."
	done

FisherKyleSeenText:
	text "Do you remember?"
	done

FisherKyleBeatenText:
	text "You do remember?"
	done

FisherKyleAfterBattleText:
	text "The tug you feel"
	line "on the ROD when"

	para "you hook a #-"
	line "MON…"

	para "That's the best"
	line "feeling ever for"
	cont "an angler like me."
	done

FisherZacharySeenText:
	text "Ever seen a"
	line "MANTINE glide?"

	para "That's why I fish."
	done

FisherZacharyBeatenText:
	text "Still beautiful."
	done

FisherZacharyAfterBattleText:
	text "Someday, I'll"
	line "catch even more."
	done

FisherTravisSeenText:
	text "This one is rare."

	para "I reeled in a"
	line "RELICANTH."
	done

FisherTravisBeatenText:
	text "Heh."
	done

FisherTravisAfterBattleText:
	text "Ancient, patient,"
	line "and tough."
	done

HexManiacTashaSeenText:
	text "The sea whispers."

	para "It calls to me at"
	line "night."
	done


HexManiacTashaBeatenText:
	text "Ah… it went"
	line "silent."
	done


HexManiacTashaAfterBattleText:
	text "The waves still"
	line "sing."

	para "You just have to"
	line "listen."

	para "I'm bedazzled…"
	done

CamperThomasSeenText:
	text "I like places"
	line "where you can see"
	cont "the sea."

	para "Watching the waves"
	line "helps me slow"
	cont "down."
	done

CamperThomasBeatenText:
	text "Guess I drifted"
	line "off for a moment."
	done

CamperThomasAfterBattleText:
	text "No matter how far"
	line "I travel,"

	para "I always end up"
	line "back by the water."
	done

SwimmerMDarylSeenText:
	text "The sea keeps me"
	line "moving."
	done

SwimmerMDarylBeatenText:
	text "Still learning."
	done

SwimmerMDarylAfterBattleText:
	text "I'll swim farther"
	line "next time."
	done

GuitaristMomoSeenText:
	text "Feel the rhythm!"

	para "When I dance, my"
	line "dog dances too!"
	done

GuitaristMomoBeatenText:
	text "Whew! Missed a"
	line "step!"
	done

GuitaristMomoAfterBattleText:
	text "ARCANINE and I"
	line "never stop moving!"
	done

Route12SignText:
	text "ROUTE 12"

	para "NORTH TO LAVENDER"
	line "TOWN"
	done

FishingSpotSignText:
	text "FISHING SPOT"
	done

Route12_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9, 71, ROUTE_12_SUPER_ROD_HOUSE, 1
	warp_event  4, 60, ROUTE_11_ROUTE_12_GATE, 3
	warp_event  4, 61, ROUTE_11_ROUTE_12_GATE, 4

	def_coord_events

	def_bg_events
	bg_event  5, 25, BGEVENT_READ, Route12Sign
	bg_event  9,  9, BGEVENT_READ, FishingSpotSign
	bg_event 14, 16, BGEVENT_ITEM, Route12HiddenElixer

	def_object_events
	object_event 15, 10, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherMartin, -1
	object_event 15, 67, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherStephen, -1
	object_event  8, 43, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherBarney, -1
	object_event  5, 15, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherKyle, -1
	object_event  6,  7, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherZachary, -1
	object_event 17, 32, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerFisherTravis, -1
	object_event 10, 28, SPRITE_HEX_MANIAC, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 1, TrainerHexManiacTasha, -1
	object_event 13, 55, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerCamperThomas, -1
	object_event 16, 59, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerSwimmerMDaryl, -1
	object_event 12, 81, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 1, TrainerGuitaristMomo, -1
	object_event  4, 68, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route12Calcium, EVENT_ROUTE_12_CALCIUM
	object_event  4, 89, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route12TMSludgeBomb, EVENT_ROUTE_12_TM_SLUDGE_BOMB
