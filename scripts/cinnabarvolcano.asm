CinnabarVolcanoScript:
	; The main chamber is the only way into the baths.
	ResetEvent EVENT_MAGMAR_BATH_USED
	call EnableAutoTextBoxDrawing
	ld hl, MoltresTrainerHeader
	ld de, .ScriptPointers
	ld a, [wCinnabarVolcanoCurScript]
	call ExecuteCurMapScriptInTable
	ld [wCinnabarVolcanoCurScript], a
	ret

.ScriptPointers:
	dw CheckFightingMapTrainers
	dw DisplayEnemyTrainerTextAndStartBattle
	dw EndTrainerBattle
	dw MoltresBeginVolcanoEncounter

CinnabarVolcanoTextPointers:
	dw MoltresText

MoltresTrainerHeader:
	dbEventFlagBit EVENT_BEAT_MOLTRES
	db ($0 << 4) ; trainer's view range
	dwEventFlagAddress EVENT_BEAT_MOLTRES
	dw MoltresBattleText ; TextBeforeBattle
	dw MoltresBattleText ; TextAfterBattle
	dw MoltresBattleText ; TextEndBattle
	dw MoltresBattleText ; TextEndBattle

	db $ff

MoltresText:
	TX_ASM
	CheckEvent EVENT_BEAT_MOLTRES
	jr nz, .alreadyBattled
	; Run the cutscene only after the dialogue window has closed.
	ld a, 3
	ld [wCinnabarVolcanoCurScript], a
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	jp TextScriptEnd
.alreadyBattled
	ld hl, MoltresTrainerHeader
	call TalkToTrainer
	jp TextScriptEnd

MoltresBeginVolcanoEncounter:
	CheckEvent EVENT_BEAT_MOLTRES
	jp nz, ResetButtonPressedAndMapScript
	callba AnimateVolcanoMoltresEncounter
	ld a, 1
	ld [wSpriteIndex], a
	ldh [hSpriteIndexOrTextID], a
	call EngageMapTrainer
	xor a
	call ReadTrainerHeaderInfo
	callba ShinyAttractFunction
	ld hl, MoltresBattleText
	ld d, h
	ld e, l
	call SaveEndBattleTextPointers
	ld a, 1
	ld [wCurMapScript], a
	jp StartTrainerBattle

MoltresBattleText:
	TX_FAR _MoltresBattleText
	TX_ASM
	ld a, MOLTRES
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd
