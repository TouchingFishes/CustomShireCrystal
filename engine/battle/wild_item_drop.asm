WildMonDropItem:
; After a won wild battle (from ExitBattle, after Pay Day): a wild mon that was
; knocked out drops its held item into the PACK. Knock Off, Thief and used
; berries have already cleared wEnemyMonItem.
	ld a, [wBattleMode]
	dec a ; WILD_BATTLE
	ret nz
	; a caught mon still has HP (and keeps its item)
	ld hl, wEnemyMonHP
	ld a, [hli]
	or [hl]
	ret nz
	ld a, [wEnemyMonItem]
	and a
	ret z
	ld [wCurItem], a
	ld [wNamedObjectIndex], a
	call GetItemName
	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
	ld hl, .DroppedItemText
	jr c, .print
	ld hl, .NoRoomText
.print
	jmp BattleTextbox

.DroppedItemText:
	text "Wild @"
	text_ram wEnemyMonNickname
	text_start
	line "dropped its item!"
	para "<PLAYER> got"
	line "@"
	text_ram wStringBuffer1
	text "!"
	prompt

.NoRoomText:
	text "Wild @"
	text_ram wEnemyMonNickname
	text_start
	line "dropped its item,"
	para "but the PACK is"
	line "full."
	prompt
