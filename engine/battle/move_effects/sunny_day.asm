BattleCommand_StartSun:
; Gen 3: fails if it's already sunny (including permanent sun from Drought)
	ld a, [wBattleWeather]
	cp WEATHER_SUN
	jmp z, BattleEffect_ButItFailed

	ld a, WEATHER_SUN
	ld [wBattleWeather], a
	ld b, a
	farcall WeatherRockDuration
	ld [wWeatherCount], a
	ld hl, SunGotBrightText
	jmp AnimateCurrentMoveText
