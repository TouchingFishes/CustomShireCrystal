BattleCommand_PerishSong:
; pokefirered's Cmd_trysetperishsong: Soundproof mons and mons already under
; Perish Song aren't affected, and the move fails if neither mon is.
	ld b, 0 ; bit 0: the player's mon is affected, bit 1: the enemy's is
	ld a, [wPlayerSubStatus1]
	bit SUBSTATUS_PERISH, a
	jr nz, .player_done
	ld a, [wPlayerAbility]
	cp SOUNDPROOF
	jr z, .player_done
	set 0, b
.player_done
	ld a, [wEnemySubStatus1]
	bit SUBSTATUS_PERISH, a
	jr nz, .enemy_done
	ld a, [wEnemyAbility]
	cp SOUNDPROOF
	jr z, .enemy_done
	set 1, b
.enemy_done
	ld a, b
	and a
	jr z, .failed

	bit 0, b
	jr z, .enemy
	ld hl, wPlayerSubStatus1
	set SUBSTATUS_PERISH, [hl]
	ld a, 4
	ld [wPlayerPerishCount], a

.enemy
	bit 1, b
	jr z, .done
	ld hl, wEnemySubStatus1
	set SUBSTATUS_PERISH, [hl]
	ld a, 4
	ld [wEnemyPerishCount], a

.done
	ld hl, StartPerishText
	farcall AnimateCurrentMoveText
	farjp PerishSongSoundproofText

.failed
	farjp BattleEffect_ButItFailed
