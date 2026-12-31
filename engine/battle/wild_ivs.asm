GenerateWildIVs:
; Fill wTempIVs with random IVs for the wild mon wTempEnemyMonSpecies.
; In a wild battle, a legendary #MON (LegendaryMons) also gets MAX_IV in
; three different random stats. Gift mons sent to the box (no battle) don't.
	ld hl, wTempIVs + 3
	call BattleRandom
	ld [hld], a
	call BattleRandom
	ld [hld], a
	call BattleRandom
	ld [hld], a
	call BattleRandom
	ld [hl], a

	ld a, [wBattleMode]
	and a
	ret z
	ld a, [wTempEnemyMonSpecies]
	call GetPokemonIndexFromID
	ld b, h
	ld c, l
	ld hl, LegendaryMons
	ld de, 2
	call IsInWordArray
	ret nc

	ld de, 3 ; d = one bit per stat that is already maxed, e = stats left to max
.pick_stat
	call BattleRandom
	and %111
	cp (.MaxIVMasksEnd - .MaxIVMasks) / 4
	jr nc, .pick_stat
	ld c, a
	ld b, 1
	inc a
.stat_bit
	dec a
	jr z, .got_stat_bit
	sla b
	jr .stat_bit

.got_stat_bit
	ld a, d
	and b
	jr nz, .pick_stat ; this stat is maxed already
	ld a, d
	or b
	ld d, a

	ld a, c
	add a
	add a
	add LOW(.MaxIVMasks)
	ld l, a
	adc HIGH(.MaxIVMasks)
	sub l
	ld h, a
	push de
	ld de, wTempIVs
	ld c, 4
.or_mask
	ld a, [de]
	or [hl]
	ld [de], a
	inc de
	inc hl
	dec c
	jr nz, .or_mask
	pop de
	dec e
	jr nz, .pick_stat
	ret

.MaxIVMasks:
; MAX_IV in the packed IV bytes %0SSa_aaaa, %sssd_dddd, %0HHt_tttt, %hhhf_ffff
	db %00000000, %00000000, %01100000, %11100000 ; HP
	db %00011111, %00000000, %00000000, %00000000 ; Attack
	db %00000000, %00011111, %00000000, %00000000 ; Defense
	db %01100000, %11100000, %00000000, %00000000 ; Speed
	db %00000000, %00000000, %00011111, %00000000 ; Sp.Atk
	db %00000000, %00000000, %00000000, %00011111 ; Sp.Def
.MaxIVMasksEnd:
	assert MAX_IV == %11111, "GenerateWildIVs.MaxIVMasks assume 5-bit IVs"

LegendaryMons:
	dw ARTICUNO
	dw ZAPDOS
	dw MOLTRES
	dw MEWTWO
	dw MEW
	dw RAIKOU
	dw ENTEI
	dw SUICUNE
	dw LUGIA
	dw HO_OH
	dw CELEBI
	dw LATIAS
	dw LATIOS
	dw KYOGRE
	dw GROUDON
	dw RAYQUAZA
	dw JIRACHI
	dw DEOXYS
	dw -1 ; end
