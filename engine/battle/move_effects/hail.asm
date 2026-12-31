BattleCommand_StartHail:
; fails if it's already hailing (including permanent hail from Snow Warning)
	ld a, [wBattleWeather]
	cp WEATHER_HAIL
	jmp z, BattleEffect_ButItFailed

	ld a, WEATHER_HAIL
	ld [wBattleWeather], a
	ld b, a
	farcall WeatherRockDuration
	ld [wWeatherCount], a
	ld hl, ItStartedToHailText
	jmp AnimateCurrentMoveText