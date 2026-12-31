BadgeMartItems:
; Common stock of the MARTTYPE_BADGE marts (see ReadBadgeMart).
; An item is sold while the badge count is between its two values
; (inclusive); the mart's own list from data/items/marts.asm follows.
; At most 11 items are sold at once, which leaves room for 5 own items.
	;    fewest, most badges, item
	dbbw 0, NUM_BADGES, POKE_BALL
	dbbw 2, NUM_BADGES, GREAT_BALL
	dbbw 5, NUM_BADGES, ULTRA_BALL
	dbbw 0,          2, POTION
	dbbw 1,          5, SUPER_POTION
	dbbw 4, NUM_BADGES, HYPER_POTION
	dbbw 7, NUM_BADGES, MAX_POTION
	dbbw 8, NUM_BADGES, FULL_RESTORE
	dbbw 0,          3, ANTIDOTE
	dbbw 0,          3, PARLYZ_HEAL
	dbbw 0,          3, AWAKENING
	dbbw 2,          3, BURN_HEAL
	dbbw 2,          3, ICE_HEAL
	dbbw 4, NUM_BADGES, FULL_HEAL
	dbbw 3, NUM_BADGES, REVIVE
	dbbw 0, NUM_BADGES, ESCAPE_ROPE
	dbbw 0,          2, REPEL
	dbbw 3,          5, SUPER_REPEL
	dbbw 6, NUM_BADGES, MAX_REPEL
	db -1 ; end
