	object_const_def
	const OLIVINEBAY_RICH_BOY
	const OLIVINEBAY_FISHER
	const OLIVINEBAY_SWIMMER_GUY
	const OLIVINEBAY_BURGLAR

OlivineBay_MapScripts:
	def_scene_scripts

	def_callbacks

OlivineBayRichBoyBigPearlScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_BIG_PEARL_FROM_RICH_GUY
	iftrue .After

	writetext OlivineBayRichBoyBigPearlIntroText
	waitbutton
	verbosegiveitem BIG_PEARL
	iffalse .BagFull
	setevent EVENT_GOT_BIG_PEARL_FROM_RICH_GUY
	writetext OlivineBayRichBoyBigPearlAfterGiveText
	waitbutton
	closetext
	end

.BagFull:
	writetext OlivineBayRichBoyBigPearlBagFullText
	waitbutton
	closetext
	end

.After:
	writetext OlivineBayRichBoyBigPearlAfterText
	waitbutton
	closetext
	end

OlivineBayFisherScript:
	faceplayer
	opentext
	writetext OlivineBayFisherText
	waitbutton
	closetext
	end


TrainerSwimmerMTony:
	trainer SWIMMERM, TONY, EVENT_BEAT_SWIMMERM_TONY, SwimmerMTonySeenText, SwimmerMTonyBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext SwimmerMTonyAfterBattleText
	waitbutton
	closetext
	end

OlivineBayBurglarScript:
	faceplayer
	opentext
	writetext OlivineBayBurglarText
	waitbutton
	closetext
	end

OlivineBaySign:
	jumptext OlivineBaySignText

OlivineBayFisherText:
	text "Ahh… OLIVINE BAY."

	para "You see that"
	line "tower over there?"

	para "The LIGHTHOUSE."

	para "People think it's"
	line "just a building."

	para "Tall. Stone."
	line "Bright light."

	para "But it's more than"
	line "that."

	para "That light has"
	line "guided sailors for"
	cont "generations."

	para "Storms roll in"
	line "fast out here."

	para "Fog too."

	para "Real thick."

	para "When the sea turns"
	line "mean, that light"
	cont "is the only thing"
	cont "you can trust."

	para "I remember one"
	line "night…"

	para "Waves like walls."
	line "Wind screaming."

	para "Couldn't see my"
	line "own hands."

	para "But that light?"

	para "Never flickered."

	para "Not once."

	para "They say a #MON"
	line "keeps it shining."

	para "A gentle one."

	para "Doesn't battle."

	para "Just shines."

	para "Funny, huh?"

	para "Really impressive"
	line "actually."

	para "…"

	para "When you think"
	line "about it…"

	para "I mean really"
	line "think…"

	para "In a world full of"
	line "fighting, the most"
	cont "important #MON"
	cont "just helps."

	para "Some folks climb"
	line "all the way up."

	para "Step by step."

	para "Me?"

	para "I just sit here."

	para "Fish."

	para "Think."

	para "Watch the light."

	para "As long as it's"
	line "there…"

	para "I know we'll make"
	line "it home."
	done

SwimmerMTonySeenText:
	text "The water's calm."

	para "Feels like I've"
	line "been here before…"
	done

SwimmerMTonyBeatenText:
	text "Guess it wasn't"
	line "my turn."
	done

SwimmerMTonyAfterBattleText:
	text "Sometimes the sea"
	line "just stares back."

	para "Still… I keep"
	line "coming back."
	done

OlivineBayRichBoyBigPearlIntroText:
	text "Sigh…"

	para "I bought this"
	line "BIG PEARL for"
	cont "my date."

	para "She said she'd be"
	line "here on time."

	para "She hasn't shown"
	line "up at all."
	done

OlivineBayRichBoyBigPearlAfterGiveText:
	text "Go on."

	para "Maybe it'll bring"
	line "you better luck"
	cont "than it did me."
	done

OlivineBayRichBoyBigPearlBagFullText:
	text "Oh?"

	para "Your BAG's full."

	para "I suppose even"
	line "heartbreak has to"
	cont "wait."
	done

OlivineBayRichBoyBigPearlAfterText:
	text "I'll wait a bit"
	line "longer."

	para "She wouldn't miss"
	line "this…"

	para "Right?"
	done

OlivineBayBurglarText:
	text "Hey!"

	para "This place is"
	line "off-limits."

	para "Private business."

	para "Nothing for a kid"
	line "like you to see."

	para "Go enjoy the sea"
	line "or something."
	done

OlivineBaySignText:
	text "OLIVINE BAY"

	para "A secretive"
	line "retreat."
	done

OlivineBay_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  9,  5, OLIVINE_CITY, 7

	def_coord_events

	def_bg_events
	bg_event  8, 32, BGEVENT_READ, OlivineBaySign

	def_object_events
	object_event 10, 45, SPRITE_RICH_BOY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, OlivineBayRichBoyBigPearlScript, -1
	object_event  6, 24, SPRITE_SWIMMER_GUY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 1, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 0, TrainerSwimmerMTony, -1
	object_event  8, 19, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, OlivineBayFisherScript, -1
	object_event  9,  6, SPRITE_BURGLAR, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, OlivineBayBurglarScript, -1
