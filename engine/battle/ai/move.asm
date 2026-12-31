AIChooseMove:
; Score each move of wEnemyMonMoves in wEnemyAIMoveScores. Lower is better.
; Pick the move with the lowest score.

	ld hl, wEnemyGen3Status
	res GEN3STATUS_AI_ESCAPE_ENCORE, [hl]

; Wildmons attack at random.
	ld a, [wBattleMode]
	dec a
	ret z

	ld a, [wLinkMode]
	and a
	ret nz

; No use picking a move if there's no choice.
	farcall CheckEnemyLockedIn
	ret nz

; The default score is 20. Unusable moves are given a score of 80.
	ld a, 20
	ld hl, wEnemyAIMoveScores
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a

; Don't pick disabled moves.
	ld a, [wEnemyDisabledMove]
	and a
	jr z, .CheckPP

	ld hl, wEnemyMonMoves
	ld c, 0
.CheckDisabledMove:
	cp [hl]
	jr z, .ScoreDisabledMove
	inc c
	inc hl
	jr .CheckDisabledMove
.ScoreDisabledMove:
	ld hl, wEnemyAIMoveScores
	ld b, 0
	add hl, bc
	ld [hl], 80

; Don't pick moves with 0 PP.
.CheckPP:
	ld hl, wEnemyAIMoveScores - 1
	ld de, wEnemyMonPP
	ld b, 0
.CheckMovePP:
	inc b
	ld a, b
	cp NUM_MOVES + 1
	jr z, .ApplyLayers
	inc hl
	ld a, [de]
	inc de
	and PP_MASK
	jr nz, .CheckMovePP
	ld [hl], 80
	jr .CheckMovePP

; Apply AI scoring layers depending on the trainer class.
.ApplyLayers:
	; Don't pick moves blocked by Taunt or Imprison.
	farcall AIDiscourageRestrictedMoves

	ld hl, TrainerClassAttributes + TRNATTR_AI_MOVE_WEIGHTS

	; If we have a battle in Battle Tower, just load the attributes of the first
	; trainer class in TrainerClassAttributes (Falkner), so we have always the
	; same AI, regardless of the loaded class of trainer.
	ld a, [wInBattleTowerBattle]
	bit IN_BATTLE_TOWER_BATTLE_F, a
	jr nz, .battle_tower_skip

	ld a, [wTrainerClass]
	dec a
	ld bc, NUM_TRAINER_ATTRIBUTES
	rst AddNTimes

.battle_tower_skip
	lb bc, CHECK_FLAG, 0
	push bc
	push hl

.CheckLayer:
	pop hl
	pop bc

	ld a, c
	cp 16 ; up to 16 scoring layers
	jr z, .ScoringDone

	push bc
	ld d, BANK(TrainerClassAttributes)
	predef SmallFarFlagAction
	ld d, c
	pop bc

	inc c
	push bc
	push hl

	ld a, d
	and a
	jr z, .CheckLayer

	ld hl, AIScoringPointers
	dec c
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, BANK(AIScoring)
	call FarCall_hl

	jr .CheckLayer

.ScoringDone:
	call AICheckEncoreEscape

; Decrement the scores of all moves one by one until one reaches 0.
.DecrementScores:
	ld hl, wEnemyAIMoveScores
	ld de, wEnemyMonMoves
	ld c, NUM_MOVES

.DecrementNextScore:
	; If the enemy has no moves, this will infinite.
	ld a, [de]
	inc de
	and a
	jr z, .DecrementScores

	; We are done whenever a score reaches 0
	dec [hl]
	jr z, .PickLowestScoreMoves

	; If we just decremented the fourth move's score, go back to the first move
	inc hl
	dec c
	jr z, .DecrementScores

	jr .DecrementNextScore

; In order to avoid bias towards the moves located first in memory, increment the scores
; that were decremented one more time than the rest (in case there was a tie).
; This means that the minimum score will be 1.
.PickLowestScoreMoves:
	ld a, c

.move_loop
	inc [hl]
	dec hl
	inc a
	cp NUM_MOVES + 1
	jr nz, .move_loop

	ld hl, wEnemyAIMoveScores
	ld de, wEnemyMonMoves
	ld c, NUM_MOVES

; Give a score of 0 to a blank move
.loop2
	ld a, [de]
	and a
	jr nz, .skip_load
	ld [hl], a

; Disregard the move if its score is not 1
.skip_load
	ld a, [hl]
	dec a
	jr z, .keep
	xor a
	ld [hli], a
	jr .after_toss

.keep
	ld a, [de]
	ld [hli], a
.after_toss
	inc de
	dec c
	jr nz, .loop2

; Randomly choose one of the moves with a score of 1
.ChooseMove:
	ld hl, wEnemyAIMoveScores
	call Random
	maskbits NUM_MOVES
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [hl]
	and a
	jr z, .ChooseMove

	ld [wCurEnemyMove], a
	ld a, c
	ld [wCurEnemyMoveNum], a

; An encored mon has to use its encored move (ParseEnemyAction loads it), so
; that's the slot whose PP it uses.
	call AIGetEncoredMoveSlot
	ret nc
	ld [wCurEnemyMoveNum], a
	ld a, [wLastEnemyMove]
	ld [wCurEnemyMove], a
	ret

AICheckEncoreEscape:
; polishedcrystal's AIChooseMove: if the enemy is encored into a move that isn't
; among its best ones, and that's a status move or one the AI dismissed as
; useless, CheckAbleToSwitch switches it out like with a perish count of 1.
	; b = the best score
	ld hl, wEnemyAIMoveScores
	ld de, wEnemyMonMoves
	lb bc, $ff, NUM_MOVES
.best_loop
	ld a, [de]
	inc de
	and a
	jr z, .got_best
	ld a, [hli]
	cp b
	jr nc, .next
	ld b, a
.next
	dec c
	jr nz, .best_loop
.got_best
	call AIGetEncoredMoveSlot
	ret nc
	ld e, a
	ld d, 0
	ld hl, wEnemyAIMoveScores
	add hl, de
	ld a, [hl]
	sub b
	ret z
	cp 10 ; AIDiscourageMove
	jr nc, .escape
	ld a, [wLastEnemyMove]
	ld l, a
	ld a, MOVE_POWER
	call GetMoveAttribute
	and a
	ret nz
.escape
	ld hl, wEnemyGen3Status
	set GEN3STATUS_AI_ESCAPE_ENCORE, [hl]
	ret

AIGetEncoredMoveSlot:
; If the enemy is encored, return carry and the slot of its encored move in a.
; Preserves bc.
	ld a, [wEnemySubStatus5]
	and 1 << SUBSTATUS_ENCORED
	ret z
	ld a, [wLastEnemyMove]
	ld d, a
	ld hl, wEnemyMonMoves
	ld e, 0
.loop
	ld a, [hli]
	cp d
	jr z, .found
	inc e
	ld a, e
	cp NUM_MOVES
	jr c, .loop
	ret

.found
	ld a, e
	scf
	ret

AIScoringPointers:
; entries correspond to AI_* constants
	dw AI_Basic
	dw AI_Setup
	dw AI_Types
	dw AI_Offensive
	dw AI_Smart
	dw AI_Opportunist
	dw AI_Aggressive
	dw AI_Cautious
	dw AI_Status
	dw AI_Risky
	dw DoNothing ; AI_None
	dw DoNothing ; AI_None
	dw DoNothing ; AI_None
	dw DoNothing ; AI_None
	dw DoNothing ; AI_None
	dw DoNothing ; AI_None
