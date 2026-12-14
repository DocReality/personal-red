; Rooftop layout, Zapdos art and storm tiles adapted from PureRGB v2.7.8.
; Use Personal Red's existing Zapdos encounter flag, hide flag and battle path.
PowerPlantRoofScript:
	call EnableAutoTextBoxDrawing
	ld hl, PowerPlantRoofZapdosHeader
	ld de, .Scripts
	ld a, [wPowerPlantCurScript]
	call ExecuteCurMapScriptInTable
	ld [wPowerPlantCurScript], a
	ret
.Scripts
	dw PowerPlantRoofWeather
	dw DisplayEnemyTrainerTextAndStartBattle
	dw PowerPlantRoofEndZapdosBattle
	dw PowerPlantRoofBeginEncounter

PowerPlantRoofWeather:
	; Darken the approach as the player rounds the transformers.
	CheckEvent EVENT_BEAT_ZAPDOS
	jr nz, .clear
	ld a, [wYCoord]
	cp 8
	jr c, .clear
	ld a, [wXCoord]
	cp 8
	jr c, .clear
	cp 22
	jr nc, .clear
	ld b, 3
	jr .apply
.clear
	ld b, 0
.apply
	ld a, [wMapPalOffset]
	cp b
	ret z
	ld a, b
	ld [wMapPalOffset], a
	jp LoadGBPal

PowerPlantRoofTextPointers:
	dw PowerPlantRoofZapdosText
	dw PowerPlantRoofWarningText

PowerPlantRoofZapdosHeader:
	dbEventFlagBit EVENT_BEAT_ZAPDOS
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_ZAPDOS
	dw PowerPlantRoofZapdosCry
	dw PowerPlantRoofZapdosCry
	dw PowerPlantRoofZapdosCry
	dw PowerPlantRoofZapdosCry
	db $ff

PowerPlantRoofZapdosText:
	TX_ASM
	; Let the overworld finish closing its dialogue window before staging
	; the storm, so the entire screen and both sprites remain visible.
	ld a, 3
	ld [wPowerPlantCurScript], a
	ld a, 1
	ld [wDoNotWaitForButtonPressAfterDisplayingText], a
	jp TextScriptEnd

PowerPlantRoofBeginEncounter:
	CheckEvent EVENT_BEAT_ZAPDOS
	jp nz, ResetButtonPressedAndMapScript
	call PowerPlantRoofLightning
	ld a, ZAPDOS
	call PlayCry
	call WaitForSoundToFinish
	ld a, 1
	ld [wSpriteIndex], a
	ldh [hSpriteIndexOrTextID], a
	call EngageMapTrainer
	xor a
	call ReadTrainerHeaderInfo ; cache the encounter flag bit for EndTrainerBattle
	callba ShinyAttractFunction
	ld hl, PowerPlantRoofZapdosCry
	ld d, h
	ld e, l
	call SaveEndBattleTextPointers
	ld a, 1
	ld [wCurMapScript], a ; StartTrainerBattle advances to EndTrainerBattle
	jp StartTrainerBattle

PowerPlantRoofEndZapdosBattle:
	; Escape does not restore power. A successful capture or victory sets
	; the existing flag in battle, before the generic hide-and-reset step.
	CheckEvent EVENT_BEAT_ZAPDOS
	jp nz, EndTrainerBattle
	ld hl, wCurrentMapScriptFlags
	set 5, [hl]
	set 6, [hl]
	ld hl, wd72d
	res 7, [hl]
	ld hl, wFlags_0xcd60
	res 0, [hl]
	jp ResetButtonPressedAndMapScript

PowerPlantRoofZapdosCry:
	TX_FAR _ZapdosBattleText
	TX_ASM
	ld a, ZAPDOS
	call PlayCry
	call WaitForSoundToFinish
	jp TextScriptEnd

PowerPlantRoofWarningText:
	TX_ASM
	ld hl, .Warning
	call PrintText
	jp TextScriptEnd
.Warning
	text "Beware of voltage"
	line "hazards from roof"
	cont "transformers."
	done

PowerPlantRoofLightning:
	ld a, [wMapPalOffset]
	push af
	ld a, 3
	ld [wMapPalOffset], a
	call LoadGBPal

	; Draw the rain and bolt with spare OAM entries, leaving player and bird
	; entries intact. The only NPC in this map uses the first four-tile NPC slot.
	ld de, RoofStormTiles
	ld hl, vSprites + $c0 * $10
	lb bc, BANK(RoofStormTiles), 15
	call CopyVideoData
	call UpdateSprites
	call Delay3
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, 2 ; freeze OAM; 0 requests one pass that hides all sprites
	ld [wUpdateSpritesEnabled], a
	ld a, [wAudioROMBank]
	push af
	ld a, [wFrequencyModifier]
	push af
	ld a, [wTempoModifier]
	push af
	ld a, $ff ; stop the roof music before changing sound banks
	call PlaySound
	ld a, BANK(SFX_Battle_25)
	ld [wAudioROMBank], a
	ld a, $48
	ld [wFrequencyModifier], a
	ld a, $ff
	ld [wTempoModifier], a
	ld a, SFX_BATTLE_25
	call PlaySound

	ld hl, wOAMBuffer + 8 * 4
	ld b, 18
.SeedRain
	push bc
	push hl
	call Random
	pop hl
	and $7f
	add 8
	ld [hli], a
	push hl
	call Random
	pop hl
	and $7f
	add 24
	ld [hli], a
	ld a, $ce ; PureRGB rain tile
	ld [hli], a
	ld a, $14 ; use OBJ palette 1 (CGB palette 4)
	ld [hli], a
	pop bc
	dec b
	jr nz, .SeedRain
	ld a, 42
	call .RainForFrames

	; Lift Zapdos's wings just before the bolt hits.
	ld de, RoofZapdosSprite + $c0
	ld hl, vSprites + $780
	lb bc, BANK(RoofZapdosSprite), 4
	call CopyVideoData
	ld a, [wOAMBuffer + 4 * 4] ; top of Zapdos in OAM
	sub 50
	ld b, a
	ld a, [wOAMBuffer + 4 * 4 + 1]
	ld c, a
	ld hl, wOAMBuffer + 26 * 4
	ld d, $c0
.DrawBolt
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, d
	ld [hli], a
	ld a, $14
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, c
	add 8
	ld [hli], a
	inc d
	ld a, d
	ld [hli], a
	ld a, $14
	ld [hli], a
	ld a, b
	add 8
	ld b, a
	inc d
	ld a, d
	cp $ce
	jr nz, .DrawBolt
.Strike
	xor a
	ld [wFrequencyModifier], a
	ld a, $80
	ld [wTempoModifier], a
	ld a, SFX_BATTLE_26
	call PlaySound
	call GBPalWhiteOut
	call DelayFrame
	call LoadGBPal
	ld a, %11100000 ; light bolt core against the darkened roof
	ldh [rOBP1], a
	call UpdateGBCPal_OBP1
	ld a, 12
	call .RainForFrames
	ld hl, wOAMBuffer + 26 * 4
	ld bc, 14 * 4
	xor a
	call FillMemory
	ld a, 24
	call .RainForFrames

	ld hl, wOAMBuffer + 8 * 4
	ld bc, 32 * 4
	xor a
	call FillMemory
	ld de, RoofZapdosSprite
	ld hl, vSprites + $780
	lb bc, BANK(RoofZapdosSprite), 4
	call CopyVideoData
	call WaitForSoundToFinish
	pop af
	ld [wTempoModifier], a
	pop af
	ld [wFrequencyModifier], a
	pop af
	ld [wAudioROMBank], a
	pop af
	ld [wUpdateSpritesEnabled], a
	pop af
	ld [wMapPalOffset], a
	call LoadGBPal
	jp Delay3

.RainForFrames
	ld c, a
.NextRainFrame
	push bc
	ld hl, wOAMBuffer + 8 * 4
	ld b, 18
.MoveDrop
	ld a, [hl]
	add 4
	cp 159
	jr c, .KeepY
	ld a, 3
.KeepY
	ld [hli], a
	ld a, [hl]
	sub 2
	cp 8
	jr nc, .KeepX
	ld a, 168
.KeepX
	ld [hli], a
	inc hl
	inc hl
	dec b
	jr nz, .MoveDrop
	call DelayFrame
	pop bc
	dec c
	jr nz, .NextRainFrame
	ret
