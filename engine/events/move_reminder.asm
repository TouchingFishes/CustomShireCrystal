MoveReminder_CheckPayment:
; Set wScriptVar to the MOVEREMINDER_* fees the player can pay.
	ld e, MOVEREMINDER_CANT_PAY
	ld bc, BIG_MUSHROOM
	call MoveReminder_CountItem
	and a
	jr z, .no_big_mushroom
	ld e, MOVEREMINDER_BIG_MUSHROOM
.no_big_mushroom
	ld bc, TINYMUSHROOM
	call MoveReminder_CountItem
	cp MOVEREMINDER_TINYMUSHROOM_PRICE
	jr c, .done
	ld a, e
	or MOVEREMINDER_TINYMUSHROOMS
	ld e, a
.done
	ld a, e
	ld [wScriptVar], a
	ret

MoveReminder_CountItem:
; Return in a how many of item index bc are in the item pocket, summed over
; all stacks and capped at 255. Clobbers d and hl.
	ld hl, wItems
	ld d, 0
.loop
	ld a, [hli]
	cp -1
	jr z, .done
	cp b
	jr nz, .skip_low
	ld a, [hli]
	cp c
	jr nz, .skip_quantity
	ld a, [hli]
	add d
	jr nc, .no_cap
	ld a, $ff
.no_cap
	ld d, a
	jr .loop

.skip_low
	inc hl
.skip_quantity
	inc hl
	jr .loop

.done
	ld a, d
	ret

MoveReminder:
; Teach a party mon a level-up move it forgot (or skipped).
; Input: wScriptVar = MOVEREMINDER_BIG_MUSHROOM or MOVEREMINDER_TINYMUSHROOMS.
; Output: wScriptVar = TRUE if a move was learned and the fee was taken.
	ld a, [wScriptVar]
	ld [wMoveReminderPayment], a
	xor a ; FALSE
	ld [wScriptVar], a

	ld hl, MoveReminderWhichMonText
	call PrintText
	farcall SelectMonFromParty
	ret c
	ld a, [wCurPartySpecies]
	cp EGG
	ld hl, MoveReminderEggText
	jmp z, PrintText
	call MoveReminder_BuildList
	ld hl, MoveReminderNoMovesText
	jmp z, PrintText

	call FadeToMenu
	farcall BlankScreen
	farcall LoadOW_BGPal7
	call FadePalettes
	call MoveReminder_ChooseMove
	jr c, .done
	ld [wPutativeTMHMMove], a
	ld [wNamedObjectIndex], a
	call GetMoveName
	call CopyName1
	predef LearnMove
	ld a, b
	and a
	jr z, .done
	call MoveReminder_TakePayment
	ld a, TRUE
	ld [wScriptVar], a
.done
	jmp CloseSubmenu

MoveReminder_BuildList:
; Fill wMoveReminderList with 1-based slots into wMoveReminderMoves, one for
; each level-up move of wCurPartyMon at or below its level that it doesn't
; know. Returns z if there are none.
	xor a
	ld [wMoveReminderCount], a
	dec a ; -1
	ld [wMoveReminderList], a
	ld a, MON_LEVEL
	call GetPartyParamLocation
	ld a, [hl]
	ld [wMoveReminderLevel], a

	ld a, [wCurPartySpecies]
	call GetPokemonIndexFromID
	ld b, h
	ld c, l
	ld hl, EvosAttacksPointers
	ld a, BANK(EvosAttacksPointers)
	call LoadDoubleIndirectPointer
	ld [wMoveReminderBank], a
	farcall SkipEvolutions

.loop
	call .GetByte
	and a
	jr z, .done
	ld b, a
	call .GetByte
	ld e, a
	call .GetByte
	ld d, a
	ld a, [wMoveReminderLevel]
	cp b
	jr c, .loop
	push hl
	call .CheckKnownOrListed
	call nc, .AddMove
	pop hl
	jr .loop

.done
	ld a, [wMoveReminderCount]
	and a
	ret

.GetByte:
	ld a, [wMoveReminderBank]
	call GetFarByte
	inc hl
	ret

.CheckKnownOrListed:
; Return carry if move index de is already known or already in the list.
	ld a, MON_MOVES
	call GetPartyParamLocation
	ld b, NUM_MOVES
.known_loop
	ld a, [hli]
	and a
	jr z, .check_list
	push hl
	call GetMoveIndexFromID
	ld a, l
	cp e
	jr nz, .next_known
	ld a, h
	cp d
.next_known
	pop hl
	scf
	ret z
	dec b
	jr nz, .known_loop

.check_list
	ld a, [wMoveReminderCount]
	and a
	ret z
	ld b, a
	ld hl, wMoveReminderMoves
.list_loop
	ld a, [hli]
	cp e
	ld a, [hli]
	jr nz, .next_listed
	cp d
	scf
	ret z
.next_listed
	dec b
	jr nz, .list_loop
	and a
	ret

.AddMove:
; Append move index de to the list, unless it's full.
	ld a, [wMoveReminderCount]
	cp MAX_REMINDER_MOVES
	ret nc
	ld c, a
	ld b, 0
	inc a
	ld [wMoveReminderCount], a
	ld hl, wMoveReminderList
	add hl, bc
	ld [hli], a
	ld [hl], -1
	ld hl, wMoveReminderMoves
	add hl, bc
	add hl, bc
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

MoveReminder_ChooseMove:
; Return the chosen move's ID in a, or carry if cancelled.
	ld hl, .MenuHeader
	call CopyMenuHeader
	xor a
	ld [wMenuScrollPosition], a
	inc a
	ld [wMenuCursorPosition], a
	call ScrollingMenu
	call SpeechTextbox
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .cancel
	ld a, [wMenuSelection]
	cp -1
	jr z, .cancel
	call MoveReminder_GetMoveID
	and a
	ret

.cancel
	scf
	ret

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 1, 3, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db SCROLLINGMENU_DISPLAY_ARROWS | SCROLLINGMENU_ENABLE_FUNCTION3 ; flags
	db 4, SCREEN_WIDTH + 1 ; rows, function 2 offset (next line, one column in)
	db SCROLLINGMENU_ITEMS_NORMAL ; item format
	dbw 0, wMoveReminderCount
	dba MoveReminder_PrintMoveName
	dba MoveReminder_PrintTypeAndPower
	dba MoveReminder_PrintDescription

MoveReminder_GetMoveID:
; Return the move ID of 1-based list slot a. Clobbers bc and hl.
	dec a
	ld c, a
	ld b, 0
	ld hl, wMoveReminderMoves
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	jmp GetMoveIDFromIndex

MoveReminder_PrintMoveName:
; Function 1: the move's name at de.
	push de
	ld a, [wMenuSelection]
	call MoveReminder_GetMoveID
	ld [wNamedObjectIndex], a
	call GetMoveName
	pop hl
	jmp PlaceString

MoveReminder_PrintTypeAndPower:
; Function 2: the move's type and power at de, on the line below its name.
	push de
	ld a, [wMenuSelection]
	call MoveReminder_GetMoveID
	pop hl
	push af
	push hl
	ld b, a
	predef PrintMoveType
	pop hl
	ld bc, 9
	add hl, bc
	ld de, .PowerString
	rst PlaceString
	ld h, b
	ld l, c
	pop af
	push hl
	ld l, a
	ld a, MOVE_POWER
	call GetMoveAttribute
	pop hl
	cp 2
	jr c, .no_power
	ld [wTextDecimalByte], a
	ld de, wTextDecimalByte
	lb bc, 1, 3
	jmp PrintNum

.no_power
	ld de, .NoPowerString
	jmp PlaceString

.PowerString:
	db "PWR/@"

.NoPowerString:
	db "---@"

MoveReminder_PrintDescription:
; Function 3: the highlighted move's description.
	hlcoord 0, 12
	lb bc, 4, SCREEN_WIDTH - 2
	call Textbox
	ld a, [wMenuSelection]
	cp -1
	ret z
	call MoveReminder_GetMoveID
	ld [wCurSpecies], a
	hlcoord 1, 14
	predef_jump PrintMoveDescription

MoveReminder_TakePayment:
; Take the fee in wMoveReminderPayment, one item at a time so that it also
; works when the TinyMushrooms are split across stacks.
	ld a, [wMoveReminderPayment]
	cp MOVEREMINDER_BIG_MUSHROOM
	ld hl, BIG_MUSHROOM
	ld c, 1
	jr z, .got_fee
	ld hl, TINYMUSHROOM
	ld c, MOVEREMINDER_TINYMUSHROOM_PRICE
.got_fee
	call GetItemIDFromIndex
	ld [wCurItem], a
.loop
	ld a, 1
	ld [wItemQuantityChange], a
	ld a, -1
	ld [wCurItemQuantity], a
	ld hl, wNumItems
	call TossItem
	dec c
	jr nz, .loop
	ret

MoveReminderWhichMonText:
	text "Which #MON"
	line "should I help?"
	prompt

MoveReminderEggText:
	text "An EGG doesn't"
	line "know any moves!"
	prompt

MoveReminderNoMovesText:
	text "Hm… There's no"
	line "move I can make"
	cont "it remember."
	prompt
