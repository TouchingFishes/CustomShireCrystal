; Ability banner, ported from Polished Crystal's engine/battle/ability_gfx.asm.
; A banner with "<NICKNAME>'s" above the ability's name slides out over one
; side of the battle screen while that side's ability text is printed:
; the player's at (0, 8)-(10, 9), the enemy's at (9, 3)-(19, 4).
; The banner tiles live in VRAM1 (see ABILITY_BANNER_START_TILE). The tilemap
; and attributes it covers are backed up and put back by DismissAbilityBanner.
; Callers go through ShowUserAbilityBanner and friends in
; engine/abilities/battle_abilities.asm.

DEF ABILITY_BANNER_TEXT_WIDTH EQU (ABILITY_BANNER_WIDTH - 1) * TILE_WIDTH ; pixels
DEF ABILITY_BANNER_OVERLAP EQU 10 ; pixels

ShowAbilityBanner:
; Slide out hBattleTurn's banner for ability a, unless that side's banner is
; already shown. Dismisses the other side's banner first.
; Preserves all registers.
	push af
	push bc
	push de
	push hl
	ld b, a
	ld a, [wAbilityBannerShown]
	and a
	jr z, .show
	dec a
	ld c, a
	ldh a, [hBattleTurn]
	cp c
	jr z, .done
	call DismissAbilityBanner
.show
	call _ShowAbilityBanner
.done
	pop hl
	pop de
	pop bc
	pop af
	ret

_ShowAbilityBanner:
	call RunFunctionInWRA6
.Function:
	call .GetStrings
	ldh a, [hBattleTurn]
	call AbilityBanner_GetTilemapCoord
	ld de, wAbilityBannerTilemapBackup
	push hl
	call AbilityBanner_BackUpRows
	pop hl
	ld bc, wAttrmap - wTilemap
	add hl, bc
	ld de, wAbilityBannerAttrmapBackup
	call AbilityBanner_BackUpRows

	; Start from copies of the covered tiles, so nothing changes yet
	call .CopyTilesToWRAM
	call AbilityBanner_ApplyTiles
	call .WriteTilemap
	ldh a, [hBattleTurn]
	ld b, -1 ; keep each tile's palette
	call AbilityBanner_SetAttributes
	ld b, 0 ; no palette copy
	farcall _SafeCopyTilemapAtOnce
	ldh a, [hBattleTurn]
	inc a
	ld [wAbilityBannerShown], a

	ld de, SFX_ABILITYSLIDEOUT
	call WaitPlaySFX
	call .Slide
	ldh a, [hBattleTurn]
	ld b, PAL_BATTLE_BG_TEXT
	call AbilityBanner_SetAttributes
	ld b, 0 ; no palette copy
	farcall _SafeCopyTilemapAtOnce
	call .PlaceStrings
	jmp AbilityBanner_ApplyTiles

.GetStrings:
; wAbilityName = the name of ability b; wAbilityPkmn = "<NICKNAME>'s"
	ld de, wAbilityName
	farcall CopyAbilityName
	ld hl, wBattleMonNickname
	ldh a, [hBattleTurn]
	and a
	jr z, .got_nickname
	ld hl, wEnemyMonNickname
.got_nickname
	ld de, wAbilityPkmn
	ld c, MON_NAME_LENGTH - 1
.nickname_loop
	ld a, [hli]
	cp '@'
	jr z, .got_nickname_end
	ld [de], a
	inc de
	dec c
	jr nz, .nickname_loop
.got_nickname_end
	ld a, '\'s'
	ld [de], a
	inc de
	ld a, '@'
	ld [de], a
	ret

.CopyTilesToWRAM:
; Copy the BG tiles the banner covers from VRAM0 to wAbilityTiles.
	ldh a, [hBattleTurn]
	call AbilityBanner_GetTilemapCoord
	ld d, h
	ld e, l
	ld hl, wAbilityTiles
	ld b, 2
.copy_row_loop
	ld c, ABILITY_BANNER_WIDTH
.copy_tile_loop
	push bc
	ld a, [de]
	inc de
	push de
	; de = vTiles1 + (a ^ $80) tiles: tiles $80-$ff are at vTiles1, $00-$7f at vTiles2
	xor $80
	swap a
	ld d, a
	and $f0
	ld e, a
	xor d
	add HIGH(vTiles1)
	ld d, a
	call AbilityBanner_CopyTileFromVRAM
	pop de
	pop bc
	dec c
	jr nz, .copy_tile_loop
	push hl
	ld hl, SCREEN_WIDTH - ABILITY_BANNER_WIDTH
	add hl, de
	ld d, h
	ld e, l
	pop hl
	dec b
	jr nz, .copy_row_loop
	ret

.WriteTilemap:
; Point the covered tilemap at the banner tiles.
	ldh a, [hBattleTurn]
	and a
	ld b, ABILITY_BANNER_START_TILE + ABILITY_BANNER_WIDTH * 2
	jr z, .got_first_tile
	ld b, ABILITY_BANNER_START_TILE
.got_first_tile
	call AbilityBanner_GetTilemapCoord
	call .tilemap_row
	ld de, SCREEN_WIDTH - ABILITY_BANNER_WIDTH
	add hl, de
.tilemap_row
	ld c, ABILITY_BANNER_WIDTH
.tilemap_loop
	ld [hl], b ; no-optimize *hl++|*hl-- = b|c|d|e
	inc hl
	inc b
	dec c
	jr nz, .tilemap_loop
	ret

.Slide:
; Slide the banner out from the screen edge, one tile column per frame.
	ldh a, [hBattleTurn]
	and a
	; start at the bottom row of the upper leftmost tile
	ld hl, wAbilityTiles + 7 * 2 + 1
	ld bc, 2 tiles
	jr z, .got_start
	; start at the bottom row of the upper rightmost tile
	ld hl, wAbilityTiles + 7 * 2 + 1 + (ABILITY_BANNER_WIDTH - 1) tiles
	ld bc, 0 tiles
.got_start
	ld d, ABILITY_BANNER_WIDTH
	push bc
	jr .handle_slide_loop

.slide_loop
	call .FillColumn
	pop bc
	add hl, bc
	push bc
.handle_slide_loop
	push bc
	push de
	call .SlideColumn
	pop de
	pop bc
	call DelayFrame
	dec d
	jr nz, .slide_loop
	pop bc
	ret

.FillColumn:
; Fill the lower tile ending at hl and the upper tile above it with color 3.
	dec hl
	call .fill_tile
	ld bc, -(ABILITY_BANNER_WIDTH - 1) tiles
	add hl, bc
.fill_tile
	ld c, 1 tiles
	ld a, -1
.fill_loop
	ld [hld], a
	dec c
	jr nz, .fill_loop
	ret

.SlideColumn:
; Draw the banner's slanted edge into the column whose upper tile ends at hl.
	lb bc, -1, TILE_HEIGHT
	push bc
.upper_loop
	ld a, [hl]
	or b
	ld [hld], a
	ld a, [hl]
	or b
	ld [hld], a
	call .ShiftB
	dec c
	jr nz, .upper_loop
	ld bc, ABILITY_BANNER_WIDTH tiles + 1
	add hl, bc
	pop bc
.lower_loop
	ld a, [hl]
	or b
	ld [hli], a
	ld a, [hl]
	or b
	ld [hli], a
	call .ShiftB
	dec c
	jr nz, .lower_loop
	push hl
	call AbilityBanner_ApplyTiles
	pop hl
	ret

.ShiftB:
	ldh a, [hBattleTurn]
	and a
	jr nz, .shift_enemy
	sla b
	ret

.shift_enemy
	srl b
	ret

.PlaceStrings:
; Write the nickname (left-aligned) and the ability name (right-aligned) in
; the variable-width font. If both fit, center them with some overlap.
	ld de, wAbilityPkmn
	call GetVWFLength
	ld b, a
	ld de, wAbilityName
	call GetVWFLength
	ld c, a
	add b
	sub ABILITY_BANNER_OVERLAP
	cp ABILITY_BANNER_TEXT_WIDTH
	jr c, .center_text
	lb bc, 0, ABILITY_BANNER_TEXT_WIDTH ; left and right edges
	jr .got_offsets

.center_text
	ld c, a
	srl c
	ld a, ABILITY_BANNER_TEXT_WIDTH / 2
	add c
	ld c, a ; no-optimize a = N - a
	ld a, ABILITY_BANNER_TEXT_WIDTH
	sub c
	ld b, a

.got_offsets
	; leave room for the slanted edge on the enemy's banner
	ldh a, [hBattleTurn]
	and a
	ld a, 1
	jr z, .got_extra_offset
	ld a, TILE_WIDTH
.got_extra_offset
	push af
	add b
	ld b, a
	pop af
	add c
	ld c, a

	ld de, wAbilityPkmn
	ld hl, wAbilityTiles
	push bc
	ld c, b
	call AbilityBanner_PlaceString
	ld de, wAbilityName
	call GetVWFLength
	pop bc
	ld h, a
	ld a, c
	sub h
	ld c, a
	ld hl, wAbilityTiles + ABILITY_BANNER_WIDTH tiles
	; fallthrough

AbilityBanner_PlaceString:
; Place string de into the tiles at hl from pixel offset c, one character per
; frame.
	ld b, VWF_SINGLE | VWF_INVERT | VWF_OPAQUE
.loop
	call PlaceVWFString
	ret z
	push bc
	push de
	push hl
	call AbilityBanner_ApplyTiles
	call DelayFrame
	pop hl
	pop de
	pop bc
	jr .loop

DismissAbilityBanner:
; Put back the tiles under the ability banner, if one is shown.
; Preserves all registers.
	push af
	ld a, [wAbilityBannerShown]
	and a
	jr z, .done
	push bc
	push de
	push hl
	call _DismissAbilityBanner
	pop hl
	pop de
	pop bc
.done
	pop af
	ret

_DismissAbilityBanner:
	call RunFunctionInWRA6
.Function:
	ld a, [wAbilityBannerShown]
	dec a
	call AbilityBanner_GetTilemapCoord
	ld d, h
	ld e, l
	push de
	ld hl, wAbilityBannerTilemapBackup
	call AbilityBanner_RestoreRows
	pop hl
	ld bc, wAttrmap - wTilemap
	add hl, bc
	ld d, h
	ld e, l
	ld hl, wAbilityBannerAttrmapBackup
	call AbilityBanner_RestoreRows
	xor a
	ld [wAbilityBannerShown], a
	ld b, a ; no palette copy
	farjp _SafeCopyTilemapAtOnce

AbilityBanner_GetTilemapCoord:
; Return the wTilemap address of side a's banner (0 = player, 1 = enemy).
	and a
	hlcoord 0, 8
	ret z
	hlcoord 9, 3
	ret

AbilityBanner_BackUpRows:
; Copy the banner's 2 rows from the screen at hl to the buffer at de.
	call .row
.row
	ld bc, ABILITY_BANNER_WIDTH
	rst CopyBytes
	ld bc, SCREEN_WIDTH - ABILITY_BANNER_WIDTH
	add hl, bc
	ret

AbilityBanner_RestoreRows:
; Copy the banner's 2 rows from the buffer at hl to the screen at de.
	call .row
.row
	ld bc, ABILITY_BANNER_WIDTH
	rst CopyBytes
	ld a, e
	add SCREEN_WIDTH - ABILITY_BANNER_WIDTH
	ld e, a
	ret nc
	inc d
	ret

AbilityBanner_SetAttributes:
; Make side a's banner tiles use VRAM1 and BG priority, with palette b
; (or -1 to keep each tile's own palette and flips).
	call AbilityBanner_GetTilemapCoord
	ld de, wAttrmap - wTilemap
	add hl, de
	call .row
	ld de, SCREEN_WIDTH - ABILITY_BANNER_WIDTH
	add hl, de
.row
	ld c, ABILITY_BANNER_WIDTH
.loop
	ld a, b
	inc a
	jr z, .keep_palette
	ld [hl], b
.keep_palette
	ld a, [hl]
	or OAM_BANK1 | OAM_PRIO
	ld [hli], a
	dec c
	jr nz, .loop
	ret

AbilityBanner_ApplyTiles:
; Copy wAbilityTiles to hBattleTurn's banner tiles in VRAM1.
	ldh a, [hBattleTurn]
	and a
	ld hl, vTiles3 tile (ABILITY_BANNER_START_TILE + ABILITY_BANNER_WIDTH * 2)
	jr z, .got_tiles
	ld hl, vTiles3 tile ABILITY_BANNER_START_TILE
.got_tiles
	ld a, 1
	ldh [rVBK], a
	ld de, wAbilityTiles
	lb bc, BANK(@), ABILITY_BANNER_WIDTH * 2
	call Get2bpp
	xor a
	ldh [rVBK], a
	ret

AbilityBanner_CopyTileFromVRAM:
; Copy the tile at VRAM de to hl, 4 bytes per HBlank since VRAM can't be read
; while the PPU draws a line. Advances de and hl; clobbers b.
	ld b, TILE_SIZE / 4
.loop
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr z, .copy ; VRAM is always readable while the LCD is off
	di
.wait_not_hblank
	ldh a, [rSTAT]
	and STAT_MODE
	jr z, .wait_not_hblank
.wait_hblank
	ldh a, [rSTAT]
	and STAT_MODE
	jr nz, .wait_hblank
.copy
	rept 4
	ld a, [de]
	inc de
	ld [hli], a
	endr
	ei
	dec b
	jr nz, .loop
	ret
