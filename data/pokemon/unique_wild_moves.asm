MACRO unique_wild_move
; landmark, species, move, chance (100 percent: always)
	db \1
	dw \2, \3
	db \4
ENDM

UniqueWildMoves:
	unique_wild_move LANDMARK_SLOWPOKE_WELL, SLOWPOKE,   FUTURE_SIGHT, 50 percent
	unique_wild_move LANDMARK_DIGLETTS_CAVE, DIGLETT,    PURSUIT,      50 percent
	unique_wild_move LANDMARK_BURNED_TOWER,  KOFFING,    DESTINY_BOND, 50 percent
	unique_wild_move LANDMARK_ILEX_FOREST,   PARAS,      FALSE_SWIPE,  50 percent
	unique_wild_move LANDMARK_DARK_CAVE,     TEDDIURSA,  SEISMIC_TOSS, 50 percent
	unique_wild_move LANDMARK_MT_MORTAR,     MACHOP,     ROLLING_KICK, 50 percent
	unique_wild_move LANDMARK_ICE_PATH,      SWINUB,     ICICLE_SPEAR, 50 percent
	unique_wild_move LANDMARK_ICE_PATH,      DELIBIRD,   QUICK_ATTACK, 50 percent
	unique_wild_move LANDMARK_WHIRL_ISLANDS, CORSOLA,    MIRROR_COAT,  50 percent
	unique_wild_move LANDMARK_DRAGONS_DEN,   DRATINI,    EXTREMESPEED,  5 percent
	unique_wild_move LANDMARK_SILVER_CAVE,   PUPITAR,    OUTRAGE,      10 percent
	unique_wild_move LANDMARK_SILVER_CAVE,   TYRANITAR,  DRAGON_DANCE, 100 percent ; the Item Rooms Tyranitar
	unique_wild_move LANDMARK_ROUTE_10,      ELECTABUZZ, CROSS_CHOP,   50 percent
	unique_wild_move LANDMARK_ROCK_TUNNEL,   CUBONE,     PERISH_SONG,  50 percent
	db -1 ; end
