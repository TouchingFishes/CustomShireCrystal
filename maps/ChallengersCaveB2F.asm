	object_const_def
	const CHALLENGERSCAVEB2F_ROCK1
	const CHALLENGERSCAVEB2F_ROCK2
	const CHALLENGERSCAVEB2F_POKE_BALL1
	const CHALLENGERSCAVEB2F_POKE_BALL2
	const CHALLENGERSCAVEB2F_CAMPER
	const CHALLENGERSCAVEB2F_BEAUTY
	const CHALLENGERSCAVEB2F_DRAGON_TAMER
	const CHALLENGERSCAVEB2F_RICH_BOY
	const CHALLENGERSCAVEB2F_GRANNY
	const CHALLENGERSCAVEB2F_ACE_TRAINER_M
	const CHALLENGERSCAVEB2F_SUPER_NERD
	const CHALLENGERSCAVEB2F_VETERAN_M

ChallengersCaveB2F_MapScripts:
	def_scene_scripts

	def_callbacks


ChallengersCaveb2fKingsRock:
	itemball KINGS_ROCK

ChallengersCaveb2fSubstitute:
	itemball TM_SUBSTITUTE

ChallengersCaveb2fRock:
	jumpstd SmashRockScript

ChallengersCaveb2fHiddenElixer:
	hiddenitem ELIXIR, EVENT_DARK_CAVE_VIOLET_ENTRANCE_HIDDEN_ELIXER

TrainerCamperGeorgie:
	trainer CAMPER, GEORGIE, EVENT_BEAT_CAMPER_GEORGIE, CamperGeorgieSeenText, CamperGeorgieBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CamperGeorgieAfterBattleText
	waitbutton
	closetext
	end

TrainerBeautyCaroline:
	trainer BEAUTY, CAROLINE, EVENT_BEAT_BEAUTY_CAROLINE, BeautyCarolineSeenText, BeautyCarolineBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext BeautyCarolineAfterBattleText
	waitbutton
	closetext
	end

TrainerDragonTamerZed:
	trainer DRAGON_TAMER, ZED, EVENT_BEAT_DRAGON_TAMER_ZED, DragonTamerZedSeenText, DragonTamerZedBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext DragonTamerZedAfterBattleText
	waitbutton
	closetext
	end

TrainerRichBoyDamian:
	trainer RICH_BOY, DAMIAN, EVENT_BEAT_RICH_BOY_DAMIAN, RichBoyDamianSeenText, RichBoyDamianBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext RichBoyDamianAfterBattleText
	waitbutton
	closetext
	end

TrainerMediumBethany:
	trainer MEDIUM, BETHANY, EVENT_BEAT_MEDIUM_BETHANY, MediumBethanySeenText, MediumBethanyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext MediumBethanyAfterBattleText
	waitbutton
	closetext
	end

TrainerAceTrainerMErick:
	trainer ACE_TRAINERM, ERICK, EVENT_BEAT_ACE_TRAINERM_ERICK, AceTrainerMErickSeenText, AceTrainerMErickBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext AceTrainerMErickAfterBattleText
	waitbutton
	closetext
	end

TrainerCollectorMinty:
	trainer COLLECTOR, MINTY, EVENT_BEAT_COLLECTOR_MINTY, CollectorMintySeenText, CollectorMintyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext CollectorMintyAfterBattleText
	waitbutton
	closetext
	end

TrainerVeteranMShaun:
	trainer VETERAN_M, SHAUN, EVENT_BEAT_VETERAN_M_SHAUN, VeteranMShaunSeenText, VeteranMShaunBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext VeteranMShaunAfterBattleText
	waitbutton
	closetext
	end

CamperGeorgieSeenText:
	text "Hey… can you feel"
	line "that?"

	para "This cave gets"
	line "quiet in a way"
	cont "I don't like."

	para "Still, I'm not"
	line "turning back."

	para "If something's"
	line "waiting down here,"
	cont "I'll face it."
	done

CamperGeorgieBeatenText:
	text "Hah… guess I"
	line "should've listened"
	cont "to that feeling."
	done

CamperGeorgieAfterBattleText:
	text "Down here, it"
	line "feels like things"
	cont "watch you."

	para "But fear only wins"
	line "if you run."

	para "You're not scared,"
	line "are you?"
	done

BeautyCarolineSeenText:
	text "I didn't come all"
	line "this way for looks."

	para "This cave tests"
	line "more than style."
	done

BeautyCarolineBeatenText:
	text "So… you noticed."
	done

BeautyCarolineAfterBattleText:
	text "True beauty holds"
	line "up under pressure."

	para "You passed."
	done

DragonTamerZedSeenText:
	text "You've come far."

	para "This is where"
	line "most challengers"
	cont "lose their nerve."

	para "Dragons don't."

	para "If you wish to go"
	line "on, prove you can"
	cont "stand your ground."
	done

DragonTamerZedBeatenText:
	text "…Impressive."

	para "Your spirit does"
	line "not waver."
	done

DragonTamerZedAfterBattleText:
	text "Beyond me waits"
	line "the final trial."

	para "Dragons respect"
	line "those who endure."

	para "Go."
	done

RichBoyDamianSeenText:
	text "They told me not"
	line "to come here."

	para "Said this place"
	line "was… unlucky."

	para "But some of us"
	line "are born to win,"
	cont "no matter what."
	done

RichBoyDamianBeatenText:
	text "…Impossible."
	done

RichBoyDamianAfterBattleText:
	text "Hmph."

	para "Even fate doesn't"
	line "always go as"
	cont "planned."
	done

MediumBethanySeenText:
	text "…You're not alone"
	line "in this cave."

	para "So many echoes."
	line "Battles long"
	cont "finished…"
	done

MediumBethanyBeatenText:
	text "The voices…"
	line "they grow quiet."
	done

MediumBethanyAfterBattleText:
	text "One presence"
	line "remains ahead."

	para "It burns brighter"
	line "than the rest."
	done

AceTrainerMErickSeenText:
	text "This cave weeds"
	line "out hesitation."

	para "Only trainers who"
	line "trust their teams"
	cont "make it this far."

	para "Show me yours."
	done

AceTrainerMErickBeatenText:
	text "No doubts."
	line "That was clean."
	done

AceTrainerMErickAfterBattleText:
	text "You didn't flinch."

	para "That's what it"
	line "takes from here on."
	done

CollectorMintySeenText:
	text "Every step in here"
	line "filters trainers"
	cont "out."

	para "I collect the ones"
	line "who make it this"
	cont "far."
	done

CollectorMintyBeatenText:
	text "Heh another rare"
	line "loss for me."
	done

CollectorMintyAfterBattleText:
	text "Strong battles are"
	line "the best keepsakes."

	para "Yours is one I'll"
	line "remember."
	done

VeteranMShaunSeenText:
	text "So."

	para "You made it."

	para "Every battle here"
	line "was meant to wear"
	cont "you down."

	para "I'm the one who"
	line "waits for whoever"
	cont "endures."

	para "Let's see if your"
	line "strength still"
	cont "remains."
	done

VeteranMShaunBeatenText:
	text "…It does."

	para "You never broke."
	done

VeteranMShaunAfterBattleText:
	text "This cave wasn't"
	line "about victory."

	para "It was about"
	line "resolve."

	para "Remember this"
	line "feeling."

	para "You've earned"
	line "what comes next."
	done



ChallengersCaveB2F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event 13, 29, CHALLENGERS_CAVE_B1F, 2

	def_coord_events

	def_bg_events
	;bg_event 16, 11, BGEVENT_ITEM, ChallengersCaveb2fHiddenElixer

	def_object_events
	object_event  5, 30, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ChallengersCaveb2fRock, -1
	object_event  2, 20, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ChallengersCaveb2fRock, -1
	object_event  2, 18, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ChallengersCaveb2fSubstitute, EVENT_GOT_TM_SUBSTITUTE
	object_event  7, 33, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, ChallengersCaveb2fKingsRock, EVENT_CHALLENGERS_CAVE_B2F_KINGS_ROCK
	object_event 16, 19, SPRITE_CAMPER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerCamperGeorgie, -1
	object_event 11, 22, SPRITE_BEAUTY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerBeautyCaroline, -1
	object_event 14,  8, SPRITE_DRAGON_TAMER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_TRAINER, 2, TrainerDragonTamerZed, -1
	object_event  7, 14, SPRITE_RICH_BOY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerRichBoyDamian, -1
	object_event  3, 28, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerMediumBethany, -1
	object_event 10,  7, SPRITE_ACE_TRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerAceTrainerMErick, -1
	object_event  2, 33, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerCollectorMinty, -1
	object_event 16,  2, SPRITE_VETERAN_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerVeteranMShaun, -1
