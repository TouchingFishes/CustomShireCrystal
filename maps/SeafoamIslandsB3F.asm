	object_const_def
	const SEAFOAMISLANDSB3F_POKE_BALL1
	const SEAFOAMISLANDSB3F_POKE_BALL2
	const SEAFOAMISLANDSB3F_POKE_BALL3

SeafoamIslandsB3F_MapScripts:
	def_scene_scripts

	def_callbacks

SeafoamIslandsB3FTMSheerCold:
	itemball TM_SHEER_COLD

SeafoamIslandsB3FFullRestore:
	itemball FULL_RESTORE

SeafoamIslandsB3FPearl:
	itemball PEARL

SeafoamIslandsB3FHiddenTMHail:
	hiddenitem TM_HAIL, EVENT_SEAFOAM_ISLANDS_B3F_HIDDEN_HAIL

SeafoamIslandsB3F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  3, SEAFOAM_ISLANDS_B2F, 4
	warp_event 11, 11, SEAFOAM_ISLANDS_B2F, 5
	warp_event 37,  9, SEAFOAM_ISLANDS_B2F, 6
	warp_event  5,  7, SEAFOAM_ISLANDS_B4F, 1
	warp_event 11,  3, SEAFOAM_ISLANDS_B4F, 2
	warp_event 21,  5, SEAFOAM_ISLANDS_B4F, 3
	warp_event 31, 11, SEAFOAM_ISLANDS_B4F, 4

	def_coord_events

	def_bg_events
	bg_event 24, 15, BGEVENT_ITEM, SeafoamIslandsB3FHiddenTMHail

	def_object_events
	object_event  6, 10, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB3FTMSheerCold, EVENT_GOT_TM_SHEER_COLD
	object_event 15, 11, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB3FFullRestore, EVENT_SEAFOAM_ISLANDS_B3F_FULL_RESTORE
	object_event 35,  2, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB3FPearl, EVENT_SEAFOAM_ISLANDS_B3F_PEARL
