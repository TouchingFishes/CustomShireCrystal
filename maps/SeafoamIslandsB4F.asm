	object_const_def
	const SEAFOAMISLANDSB4F_POKE_BALL1
	const SEAFOAMISLANDSB4F_POKE_BALL2
	const SEAFOAMISLANDSB4F_POKE_BALL3
	const SEAFOAMISLANDSB4F_ARTICUNO

SeafoamIslandsB4F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_OBJECTS, SeafoamIslandsB4FArticunoCallback

SeafoamIslandsB4FArticunoCallback:
; The three birds share one object flag, so each map shows or hides its own
; bird whenever it loads: it's there after Lugia until the player fights it.
	checkevent EVENT_FOUGHT_ARTICUNO
	iftrue .NoAppear
	checkevent EVENT_FOUGHT_LUGIA
	iffalse .NoAppear
	appear SEAFOAMISLANDSB4F_ARTICUNO
	endcallback

.NoAppear:
	disappear SEAFOAMISLANDSB4F_ARTICUNO
	endcallback

SeafoamIslandsB4FArticuno:
	faceplayer
	opentext
	writetext ArticunoText
	cry ARTICUNO
	pause 15
	closetext
	setevent EVENT_FOUGHT_ARTICUNO
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCEITEM
	loadwildmon ARTICUNO, 60
	startbattle
	disappear SEAFOAMISLANDSB4F_ARTICUNO
	reloadmapafterbattle
	end

SeafoamIslandsB4FBigPearl:
	itemball BIG_PEARL

SeafoamIslandsB4FMMaxRevive:
	itemball MAX_REVIVE

SeafoamIslandsB4FProtein:
	itemball PROTEIN

SeafoamIslandsB4FHiddenTMBlizzard:
	hiddenitem TM_BLIZZARD, EVENT_SEAFOAM_ISLANDS_B4F_HIDDEN_BLIZZARD

SeafoamIslandsB4FHiddenWaterStone:
	hiddenitem WATER_STONE, EVENT_SEAFOAM_ISLANDS_B4F_HIDDEN_WATER_STONE

ArticunoText:
	text "Kyyaaaaaaah!"
	done

SeafoamIslandsB4F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  5,  5, SEAFOAM_ISLANDS_B3F, 4
	warp_event 11,  3, SEAFOAM_ISLANDS_B3F, 5
	warp_event 21,  5, SEAFOAM_ISLANDS_B3F, 6
	warp_event 31, 11, SEAFOAM_ISLANDS_B3F, 7

	def_coord_events

	def_bg_events
	bg_event 27,  2, BGEVENT_ITEM, SeafoamIslandsB4FHiddenTMBlizzard
	bg_event 35, 10, BGEVENT_ITEM, SeafoamIslandsB4FHiddenWaterStone

	def_object_events
	object_event 32,  3, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB4FBigPearl, EVENT_SEAFOAM_ISLANDS_B4F_BIG_PEARL
	object_event 12,  9, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB4FMMaxRevive, EVENT_SEAFOAM_ISLANDS_B4F_MAX_REVIVE
	object_event 12,  1, SPRITE_POKE_BALL, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, SeafoamIslandsB4FProtein, EVENT_SEAFOAM_ISLANDS_B4F_PROTEIN
	object_event 16, 10, SPRITE_ARTICUNO, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, SeafoamIslandsB4FArticuno, EVENT_BIRDS_VISIBLE
