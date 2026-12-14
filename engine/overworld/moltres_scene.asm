SECTION "Moltres volcano scene", ROMX

; PureRGB's fire orbit and lava surge, projected onto Personal Red's perch.
; OAM uses four player entries and four bird entries. Leave the game's base
; bird graphics in place; take the spread pose from that same bird sheet.
AnimateVolcanoMoltresEncounter::
	ld a, MOLTRES
	call PlayCry
	call WaitForSoundToFinish
	call GBPalWhiteOut
	call DelayFrame
	call LoadGBPal

	ld de, BirdSprite + 12 * $10
	ld hl, vSprites + $c0 * $10
	lb bc, BANK(BirdSprite), 4
	call CopyVideoData
	ld de, MoltresFireOrbitGFX
	ld hl, vSprites + $c4 * $10
	lb bc, BANK(MoltresFireOrbitGFX), 8
	call CopyVideoData
	call UpdateSprites
	call Delay3
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, 2 ; freeze both OAM sprites in place
	ld [wUpdateSpritesEnabled], a

	ld hl, wOAMBuffer + 4 * 4 + 2
	ld a, $c0
	ld de, 4
.OpenWings
	ld [hl], a
	add hl, de
	inc a
	cp $c4
	jr nz, .OpenWings

	ld a, [wAudioROMBank]
	push af
	ld a, [wFrequencyModifier]
	push af
	ld a, [wTempoModifier]
	push af
	ld a, $ff
	call PlaySound
	ld b, 1
.Orbit
	push bc
	ld a, BANK(SFX_Battle_19)
	ld [wAudioROMBank], a
	ld a, $21
	ld [wFrequencyModifier], a
	ld a, $e0
	ld [wTempoModifier], a
	ld a, SFX_BATTLE_19 ; Flamethrower noise, without adding audio IDs
	call PlaySound
	pop bc
	ld hl, MoltresCircleOffsets
	ld c, 16
.OrbitPoint
	push bc
	ld a, [hli]
	call MoltresScaleByRadius
	ld e, a
	ld a, [wOAMBuffer + 4 * 4]
	add e
	ld d, a
	ld a, [hli]
	call MoltresScaleByRadius
	ld b, a
	ld a, [wOAMBuffer + 4 * 4 + 1]
	add b
	ld e, a
	ld a, c
	and 2
	add a
	add $c4
	ld b, a
	push hl
	ld hl, wOAMBuffer + 8 * 4
	ld c, 2
.DrawFireRow
	ld [hl], d
	inc hl
	ld [hl], e
	inc hl
	ld [hl], b
	inc b
	inc hl
	xor a ; match Moltres's warm OBJ palette
	ld [hli], a
	ld [hl], d
	inc hl
	ld a, e
	add 8
	ld [hli], a
	ld [hl], b
	inc b
	inc hl
	xor a
	ld [hli], a
	ld a, d
	add 8
	ld d, a
	dec c
	jr nz, .DrawFireRow
	call Delay3
	pop hl
	pop bc
	dec c
	jr nz, .OrbitPoint
	inc b
	ld a, b
	cp 5
	jr nz, .Orbit

MoltresVolcanoLavaSurge::
	ld hl, wOAMBuffer + 8 * 4
	ld bc, 4 * 4
	xor a
	call FillMemory
	call GBFadeOutToWhite

	; Temporarily flood three visible portions of the approach. Preserve the
	; real map blocks on the stack, then restore them before invoking battle.
	DEF PerchStride EQU CINNABAR_VOLCANO_WIDTH + 6
	DEF PerchLavaOffset EQU PerchStride * (3 + 6) + 3 + 2
	ld hl, wOverworldMap + PerchLavaOffset
	ld de, PerchStride
	ld a, [hl]
	push af
	ld [hl], $06 ; solid lava metatile
	add hl, de
	ld a, [hl]
	push af
	ld [hl], $06
	add hl, de
	ld a, [hl]
	push af
	ld [hl], $06
	callba RedrawMapView
	call GBFadeInFromWhite
	ld c, 36
	call DelayFrames
	ld hl, wOverworldMap + PerchLavaOffset + PerchStride * 2
	ld de, -PerchStride
	pop af
	ld [hl], a
	add hl, de
	pop af
	ld [hl], a
	add hl, de
	pop af
	ld [hl], a
	pop af
	ld [wTempoModifier], a
	pop af
	ld [wFrequencyModifier], a
	pop af
	ld [wAudioROMBank], a
	pop af
	ld [wUpdateSpritesEnabled], a
	ret

MoltresScaleByRadius:
	push bc
	ld c, a
	xor a
.Repeat
	add c
	dec b
	jr nz, .Repeat
	pop bc
	ret

MoltresCircleOffsets:
	db -16,0, -12,4, -8,8, -4,12, 0,16, 4,12, 8,8, 12,4
	db 16,0, 12,-4, 8,-8, 4,-12, 0,-16, -4,-12, -8,-8, -12,-4

; Original PureRGB BurningAnimation, alternating its two 16x16 frames.
MoltresFireOrbitGFX:
	INCBIN "gfx/overworld/moltres_fire.2bpp"
