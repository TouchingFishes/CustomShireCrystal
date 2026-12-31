BadgeBaseLevels:
; Base level for LEVEL_FROM_BADGES + n, by the number of badges owned
; (see AdjustLevelForBadges). Tuned to the gym leaders' aces.
	table_width 1
	db  5 ;  0 badges
	db 10 ;  1
	db 15 ;  2
	db 19 ;  3
	db 24 ;  4
	db 28 ;  5
	db 32 ;  6
	db 36 ;  7
	db 48 ;  8 (Kanto opens)
	db 51 ;  9
	db 53 ; 10
	db 55 ; 11
	db 57 ; 12
	db 59 ; 13
	db 61 ; 14
	db 63 ; 15
	db 66 ; 16
	assert_table_length NUM_BADGES + 1
