RepelWoreOffScript::
	opentext
	writetext .RepelWoreOffText
	waitbutton
	closetext
	end

.RepelWoreOffText:
	text_far _RepelWoreOffText
	text_end

UseAnotherRepelScript::
; DoRepelStep: the PACK has another Repel of the kind that wore off
	opentext
	writetext .UseAnotherRepelText
	yesorno
	iffalse .done
	callasm UseAnotherRepel
.done
	closetext
	end

.UseAnotherRepelText:
	text_far _UseAnotherRepelText
	text_end

UseAnotherRepel:
	ld a, [wRepelType]
	ld l, a
	ld h, 0
	call GetItemIDFromIndex
	ld [wCurItem], a
	jmp DoItemEffect
