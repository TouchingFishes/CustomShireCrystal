	object_const_def
	const MOUNTMOONPOKECENTER1F_NURSE
	const MOUNTMOONPOKECENTER1F_HIKER
	const MOUNTMOONPOKECENTER1F_SUPER_NERD

MountMoonPokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks

MountMoonPokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

MountMoonPokecenter1FHikerScript:
	jumptextfaceplayer MountMoonPokecenter1FHikerText

MountMoonPokecenter1FSuperNerdScript:
	jumptextfaceplayer MountMoonPokecenter1FSuperNerdText

MountMoonPokecenter1FHikerText:
	text "MT.MOON's tunnels"
	line "wear you down."

	para "Doesn't matter how"
	line "tough you are."

	para "Stone is patient."
	done

MountMoonPokecenter1FSuperNerdText:
	text "You hear about"
	line "CHALLENGERS"
	cont "CAVE?"

	para "Some crazy old guy"
	line "made it."

	para "Said he was"
	line "waiting for a"
	cont "trainer strong"
	cont "enough to awaken"
	cont "his ancient"
	cont "heirloom #MON."

	para "If it finds the"
	line "right trainer…"

	para "They say it can"
	line "unleash royal"
	line "power."
	done


MountMoonPokecenter1F_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  3,  7, ROUTE_3, 2
	warp_event  4,  7, ROUTE_3, 2
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  3,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MountMoonPokecenter1FNurseScript, -1
	object_event  8,  3, SPRITE_HIKER, SPRITEMOVEDATA_WANDER, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, MountMoonPokecenter1FHikerScript, -1
	object_event  2,  5, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, MountMoonPokecenter1FSuperNerdScript, -1
