	object_const_def
	const ROUTE11ROUTE12GATE_OFFICER

Route11Route12Gate_MapScripts:
	def_scene_scripts

	def_callbacks

Route11Route12GateNoopScene:
	end

Route11Route12GateOfficerScript:
	jumptextfaceplayer Route11Route12GateOfficerText

Route11Route12GateJugglerScript:
    jumptextfaceplayer Route11Route12GateJugglerText

Route11Route12GateOfficerText:
	text "ROUTE 11 is busy"
	line "and open."

	para "ROUTE 12 is calm,"
	line "with the sea close"
	cont "by."

	para "Two roads, two"
	line "very different"
	cont "paces."
	done

Route11Route12GateJugglerText:
    text "A while back the"
	line "governor of KANTO"
    cont "decided to decom-"
    cont "mission gates."

	para "I'm happy that"
	line "this one is still"
	cont "standing."
	done

Route11Route12Gate_MapEvents:
	db 0, 0 ; filler

	def_warp_events
	warp_event  0,  4, ROUTE_11, 1
	warp_event  0,  5, ROUTE_11, 2
	warp_event  9,  4, ROUTE_12, 2
	warp_event  9,  5, ROUTE_12, 3

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  2, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route11Route12GateOfficerScript, -1
    object_event  1,  7, SPRITE_JUGGLER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route11Route12GateJugglerScript, -1
