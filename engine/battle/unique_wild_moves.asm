CheckUniqueWildMove:
; Some wild species know a special move in certain places (polishedcrystal's
; unique wild moves). Runs on wEnemyMonMoves right after FillMoves. The move
; goes into the first empty slot, or replaces the first (oldest) move.
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	call GetWorldMapLocation
	ld e, a
	ld a, [wCurPartySpecies]
	call GetPokemonIndexFromID
	ld b, h
	ld c, l
	ld hl, UniqueWildMoves
.loop
	ld a, [hli] ; landmark
	cp -1
	ret z
	cp e
	jr nz, .skip_species
	ld a, [hli] ; species
	cp c
	jr nz, .skip_species_high
	ld a, [hli]
	cp b
	jr z, .found
	jr .skip_move

.skip_species
	inc hl
.skip_species_high
	inc hl
.skip_move
	inc hl
	inc hl
	inc hl ; chance
	jr .loop

.found
	ld a, [hli] ; move
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hl] ; chance
	cp 100 percent
	jr z, .teach
	ld b, a
	call BattleRandom
	cp b
	ret nc

.teach
	ld h, d
	ld l, e
	call GetMoveIDFromIndex
	ld b, a
	ld hl, wEnemyMonMoves
	ld c, NUM_MOVES
.check_known
	ld a, [hli]
	cp b
	ret z
	dec c
	jr nz, .check_known

	ld hl, wEnemyMonMoves
	ld c, NUM_MOVES
.find_empty
	ld a, [hl]
	and a
	jr z, .got_slot
	inc hl
	dec c
	jr nz, .find_empty
	ld hl, wEnemyMonMoves
.got_slot
	ld [hl], b
	ret

INCLUDE "data/pokemon/unique_wild_moves.asm"
