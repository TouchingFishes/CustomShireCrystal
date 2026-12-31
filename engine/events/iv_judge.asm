IVJudge:
; Battle Tower lobby IV judge, with Gen 7's per-stat ratings and
; Gen 4-7's overall rating from the IV total.
	ld hl, IVJudgeIntroText
	call PrintText
	call YesNoBox
	jr c, .done

.loop
	ld hl, IVJudgeWhichMonText
	call PrintText
	farcall SelectMonFromParty
	jr c, .done
	ld a, [wCurPartySpecies]
	cp EGG
	jr z, .egg
	call IVJudge_ShowIVs
	jr .another

.egg
	ld hl, IVJudgeEggText
	call PrintText

.another
	ld hl, IVJudgeAnotherText
	call PrintText
	call YesNoBox
	jr nc, .loop

.done
	ld hl, IVJudgeComeAgainText
	jmp PrintText

IVJudge_ShowIVs:
	ld a, [wCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname

; Read the IVs in display order into wStringBuffer2
	ld a, MON_IVS
	call GetPartyParamLocation
	ld de, wStringBuffer2
	call GetHPIV
	ld [de], a
	inc de
	call GetAttackIV
	ld [de], a
	inc de
	call GetDefenseIV
	ld [de], a
	inc de
	call GetSpecialAttackIV
	ld [de], a
	inc de
	call GetSpecialDefenseIV
	ld [de], a
	inc de
	call GetSpeedIV
	ld [de], a

; Draw the box
	ld hl, .BoxMenuHeader
	call LoadMenuHeader
	xor a
	ldh [hBGMapMode], a
	call MenuBox
	call UpdateSprites
	hlcoord 1, 4
	ld de, wStringBuffer1
	rst PlaceString
	hlcoord 1, 5
	ld de, .StatNames
	rst PlaceString

; One rating per stat; c = IV total
	hlcoord 8, 5
	ld de, wStringBuffer2
	lb bc, NUM_STATS, 0
.stat_loop
	ld a, [de]
	inc de
	push af
	add c
	ld c, a
	pop af
	push de
	push bc
	push hl
	call .GetRating
	rst PlaceString
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	pop de
	dec b
	jr nz, .stat_loop

; Overall rating
	ld a, c
	ld hl, IVJudgeDecentText
	cp 91
	jr c, .got_overall
	ld hl, IVJudgeAboveAverageText
	cp 121
	jr c, .got_overall
	ld hl, IVJudgeRelativelySuperiorText
	cp 151
	jr c, .got_overall
	ld hl, IVJudgeOutstandingText
.got_overall
	call PrintText
	jmp ExitMenu

.GetRating:
; Gen 7 rating of IV a in de
	ld de, .Best
	cp 31
	ret z
	ld de, .Fantastic
	cp 30
	ret z
	ld de, .VeryGood
	cp 26
	ret nc
	ld de, .PrettyGood
	cp 16
	ret nc
	ld de, .Decent
	and a
	ret nz
	ld de, .NoGood
	ret

.BoxMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 3, SCREEN_WIDTH - 1, 11
	dw NULL
	db 1 ; default option

.StatNames:
	db   "HP"
	db "<LF>ATK"
	db "<LF>DEF"
	db "<LF>SP.ATK"
	db "<LF>SP.DEF"
	db "<LF>SPEED@"

.Best:       db "Best@"
.Fantastic:  db "Fantastic@"
.VeryGood:   db "Very Good@"
.PrettyGood: db "Pretty Good@"
.Decent:     db "Decent@"
.NoGood:     db "No Good@"

IVJudgeIntroText:
	text "I'm the IV JUDGE."

	para "I can tell how"
	line "much potential a"
	cont "#MON was born"
	cont "with."

	para "Shall I judge one"
	line "of yours?"
	done

IVJudgeWhichMonText:
	text "Which #MON"
	line "should I judge?"
	prompt

IVJudgeEggText:
	text "That's an EGG!"

	para "It has to hatch"
	line "before I can"
	cont "judge it."
	prompt

IVJudgeAnotherText:
	text "Shall I judge"
	line "another #MON?"
	done

IVJudgeComeAgainText:
	text "Come back any"
	line "time!"
	done

IVJudgeDecentText:
	text_ram wStringBuffer1
	text "'s"
	line "potential is"
	cont "decent all around."
	prompt

IVJudgeAboveAverageText:
	text_ram wStringBuffer1
	text "'s"
	line "potential is"
	cont "above average"
	cont "overall."
	prompt

IVJudgeRelativelySuperiorText:
	text_ram wStringBuffer1
	text "'s"
	line "potential is"
	cont "relatively"
	cont "superior overall."
	prompt

IVJudgeOutstandingText:
	text_ram wStringBuffer1
	text "'s"
	line "potential is"
	cont "outstanding"
	cont "overall!"
	prompt
