BattleCommand_LowKick:
; Low Kick, Grass Knot: the heavier the target, the higher the power. This comes
; before damagestats, so the power goes in the move struct and the abilities
; that raise a move's power still apply.
	ldh a, [hBattleTurn]
	and a
	ld hl, wBattleMonSpecies
	jr nz, .got_opp_species
	ld hl, wEnemyMonSpecies
.got_opp_species
	ld a, [hl]
	call GetPokemonIndexFromID
	farcall GetSpeciesWeight
	ld d, h
	ld e, l

	ld hl, LowKickPowerByWeight
.loop2
	ld a, [hli]
	ld c, a
	ld a, [hli]
	sub e
	ld a, [hli]
	sbc d
	jr nc, .loop2
	ld a, BATTLE_VARS_MOVE_POWER
	call GetBattleVarAddr
	ld [hl], c
	ret

INCLUDE "data/moves/low_kick_power.asm"
