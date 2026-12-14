UnknownDungeon3Script:
	call EnableAutoTextBoxDrawing
	ld hl, MewtwoTrainerHeader
	ld de, .ScriptPointers
	ld a, [wUnknownDungeon3CurScript]
	call ExecuteCurMapScriptInTable
	ld [wUnknownDungeon3CurScript], a
	and a
	ret nz ; let the encounter or post-battle script run before notifying

	CheckEvent EVENT_90B	
	ret z	;return if you don't have diploma
	CheckEvent EVENT_8C2	
	ret nz	;return if mew notification is deactivated
	ld a, $3
	ld [wUnknownDungeon3CurScript], a

	ret

.ScriptPointers
	dw CheckFightingMapTrainers
	dw DisplayEnemyTrainerTextAndStartBattle
	dw EndTrainerBattle
	dw MewNotifyScript
	dw MewtwoBeginEncounter

UnknownDungeon3TextPointers:
	dw MewtwoText
	dw PickUpItemText
	dw PickUpItemText

MewtwoTrainerHeader:
	dbEventFlagBit EVENT_BEAT_MEWTWO
	db ($0 << 4) ; trainer's view range
	dwEventFlagAddress EVENT_BEAT_MEWTWO
	dw MewtwoBattleText ; TextBeforeBattle
	dw MewtwoBattleText ; TextAfterBattle
	dw MewtwoBattleText ; TextEndBattle
	dw MewtwoBattleText ; TextEndBattle

	db $ff

MewtwoText:
	TX_ASM
	CheckEvent EVENT_BEAT_MEWTWO
	jr nz, .alreadyBattled
	; Stage the effect after the standard overworld text window closes.
	ld a, 4
	ld [wUnknownDungeon3CurScript], a
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	jp TextScriptEnd
.alreadyBattled
	ld hl, MewtwoTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

MewtwoBeginEncounter:
	CheckEvent EVENT_BEAT_MEWTWO
	jp nz, ResetButtonPressedAndMapScript
	ld a, 1
	ld [wSpriteIndex], a
	ldh [hSpriteIndexOrTextID], a
	ld a, MEWTWO
	call PlayCry
	call WaitForSoundToFinish
	callba AnimateMewtwoEncounter
	callba MewtwoPsychicScene
	ld a, 1
	ld [wSpriteIndex], a
	ldh [hSpriteIndexOrTextID], a
	ld hl, MewtwoTrainerHeader
	call EngageMapTrainer
	xor a
	call ReadTrainerHeaderInfo
	callba ShinyAttractFunction
	ld hl, MewtwoBattleText
	ld d, h
	ld e, l
	call SaveEndBattleTextPointers
	ld a, 1
	ld [wCurMapScript], a
	jp StartTrainerBattle

MewtwoBattleText:
	TX_FAR _MewtwoBattleText
	TX_ASM
	ld a, MEWTWO
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd

;joenote - mew notifications
MewNotifyScript:
	push bc
	;initialize a text box without drawing anything special
	ld a, 1
	ld [wAutoTextBoxDrawingControl], a
	callba DisplayTextIDInit
	pop bc
	
	ld hl, MewUnavailableText
	CheckEvent EVENT_8C0	;has mew been encountered before?
	jr nz, .print
	ld hl, MewAvailableText
.print
	call PrintText
	;use $ff value loaded into hSpriteIndexOrTextID to make DisplayTextID display nothing and close any text
	ld a, $FF
	ld [hSpriteIndexOrTextID], a
	call DisplayTextID
	
	SetEvent EVENT_8C2	;deactivate mew notification
	xor a
	ld [wCurMapScript], a
	ret
MewAvailableText:
	TX_FAR _MewAvailableText
	db "@"
MewUnavailableText:
	TX_FAR _MewUnavailableText
	db "@"