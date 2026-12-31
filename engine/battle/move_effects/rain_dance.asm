BattleCommand_StartRain:
; Gen 3: fails if it's already raining (including permanent rain from Drizzle)
	ld a, [wBattleWeather]
	cp WEATHER_RAIN
	jmp z, BattleEffect_ButItFailed

	ld a, WEATHER_RAIN
	ld [wBattleWeather], a
	ld b, a
	farcall WeatherRockDuration
	ld [wWeatherCount], a
	ld hl, DownpourText
	jmp AnimateCurrentMoveText
