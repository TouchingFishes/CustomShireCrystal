	object_const_def
	const MOVEDELETERSHOUSE_SUPER_NERD
	const MOVEDELETERSHOUSE_GRAMPS

MoveDeletersHouse_MapScripts:
	def_scene_scripts

	def_callbacks

MoveDeleter:
	faceplayer
	opentext
	special MoveDeletion
	waitbutton
	closetext
	end

MoveReminderScript:
	faceplayer
	opentext
	writetext MoveReminderIntroText
	yesorno
	iffalse .Refused
	special MoveReminder_CheckPayment
	ifequal MOVEREMINDER_CANT_PAY, .CantPay
	ifnotequal MOVEREMINDER_EITHER, .Remind
	writetext MoveReminderHowToPayText
	loadmenu .PaymentMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .BigMushroom
	ifequal 2, .TinyMushrooms
	sjump .Refused

.BigMushroom:
	setval MOVEREMINDER_BIG_MUSHROOM
	sjump .Remind

.TinyMushrooms:
	setval MOVEREMINDER_TINYMUSHROOMS
.Remind:
	special MoveReminder
	iffalse .Refused
	writetext MoveReminderThanksText
	waitbutton
	closetext
	end

.CantPay:
	writetext MoveReminderCantPayText
	waitbutton
	closetext
	end

.Refused:
	writetext MoveReminderRefusedText
	waitbutton
	closetext
	end

.PaymentMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 4, 17, TEXTBOX_Y - 1
	dw .PaymentMenuData
	db 1 ; default option

.PaymentMenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "BIG MUSHROOM@"
	db "5 TINYMUSHROOMS@"
	db "CANCEL@"

MoveDeletersHouseBookshelf:
	jumpstd DifficultBookshelfScript

MoveReminderIntroText:
	text "I'm the MOVE"
	line "REMINDER."

	para "I can make a"
	line "#MON remember a"
	cont "move it forgot."

	para "My fee is one BIG"
	line "MUSHROOM or five"
	cont "TINYMUSHROOMS."

	para "Shall I help one"
	line "of your #MON?"
	done

MoveReminderHowToPayText:
	text "How would you like"
	line "to pay?"
	done

MoveReminderCantPayText:
	text "Hm? You don't have"
	line "my fee."

	para "Bring me one BIG"
	line "MUSHROOM or five"
	cont "TINYMUSHROOMS."
	done

MoveReminderThanksText:
	text "Thank you for the"
	line "fee!"

	para "Come back if"
	line "another move slips"
	cont "its mind!"
	done

MoveReminderRefusedText:
	text "Come back if a"
	line "#MON needs to"
	cont "remember a move."
	done

MoveDeletersHouse_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  2,  7, ECRUTEAK_CITY, 16
	warp_event  3,  7, ECRUTEAK_CITY, 16

	def_coord_events

	def_bg_events
	bg_event  0,  1, BGEVENT_READ, MoveDeletersHouseBookshelf
	bg_event  1,  1, BGEVENT_READ, MoveDeletersHouseBookshelf

	def_object_events
	object_event  2,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MoveDeleter, -1
	object_event  5,  3, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MoveReminderScript, -1
