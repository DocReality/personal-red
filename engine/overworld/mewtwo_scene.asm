PUSHS
SECTION "Mewtwo psychic encounter", ROMX

; The primary scrolling map is never touched. Show PureRGB's eye on the
; secondary background with sprites/window masked, then recover the scene.
MewtwoPsychicScene::
	ldh a, [hSCX]
	push af
	ldh a, [hSCY]
	push af
	ldh a, [rLCDC]
	push af
	ld a, [H_AUTOBGTRANSFERENABLED]
	push af
	xor a
	ld [H_AUTOBGTRANSFERENABLED], a
	ld a, [hFlagsFFFA]
	push af
	set 1, a ; stop the VBlank map/tile writes during the effect
	ld [hFlagsFFFA], a
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, 2
	ld [wUpdateSpritesEnabled], a
	call DisableLCD
	call MewtwoSaveSecondaryMap
	xor a
	ldh [rVBK], a
	ld hl, $97f0 ; tile $7f in the signed BG tile range
	ld de, wOAMBuffer + 144 ; unused final four sprite slots in this room
	ld bc, 16
	call CopyData
	ld hl, MewtwoPsychicEye
	ld de, $97f0
	ld bc, 16
	call CopyData
	ld a, $7f
	ld hl, vBGMap1
	ld bc, $400
	call FillMemory
	ldh a, [hGBC]
	and a
	jr z, .display
	ld a, 1
	ldh [rVBK], a
	ld a, 7 ; palette 7, bank 0, no flips/priority
	ld hl, vBGMap1
	ld bc, $400
	call FillMemory
	xor a
	ldh [rVBK], a
	call MewtwoSetPsychicPalette
.display
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	ldh [rSCX], a
	ldh [rSCY], a
	ldh a, [rLCDC]
	and %11000101 ; signed tiles, no window or objects
	or %00001001 ; secondary BG map, BG on
	ldh [rLCDC], a
	call EnableLCD

	ld a, [wAudioROMBank]
	push af
	ld a, [wFrequencyModifier]
	push af
	ld a, [wTempoModifier]
	push af
	ld a, $ff
	call PlaySound
	ld a, BANK(SFX_Psychic_M)
	ld [wAudioROMBank], a
	xor a
	ld [wFrequencyModifier], a
	ld a, $80
	ld [wTempoModifier], a
	ld a, SFX_PSYCHIC_M
	call PlaySound

MewtwoPsychicRipple::
	ld b, 88
	ld c, 0
.frame
	ld a, c
	ld hl, MewtwoRippleOffsets
	ld e, a
	ld d, 0
	add hl, de
.waitVBlank
	ldh a, [rLY]
	cp 144
	jr c, .waitVBlank
.waitTop
	ldh a, [rLY]
	and a
	jr nz, .waitTop
	ld e, $ff
.scanline
	ldh a, [rLY]
	cp 144
	jr nc, .doneFrame
	cp e
	jr z, .scanline
	ld e, a
.hblank
	ldh a, [rSTAT]
	and 3
	jr nz, .hblank
	ld a, [hli]
	ldh [rSCX], a
	ld a, [hl]
	cp $80
	jr nz, .scanline
	ld hl, MewtwoRippleOffsets
	jr .scanline
.doneFrame
	inc c
	ld a, c
	and 15
	ld c, a
	dec b
	jr nz, .frame

	call DisableLCD
	call MewtwoRestoreSecondaryMap
	call MewtwoRestorePalette
	ld hl, wOAMBuffer + 144
	ld de, $97f0
	ld bc, 16
	call CopyData
	ld hl, wOAMBuffer + 132
	ld bc, 28
	xor a
	call FillMemory
	pop af
	ld [wTempoModifier], a
	pop af
	ld [wFrequencyModifier], a
	pop af
	ld [wAudioROMBank], a
	pop af
	ld [wUpdateSpritesEnabled], a
	pop af
	ld [hFlagsFFFA], a
	pop af
	ld [H_AUTOBGTRANSFERENABLED], a
	pop af
	ld b, a
	pop af
	ldh [hSCY], a
	ldh [rSCY], a
	pop af
	ldh [hSCX], a
	ldh [rSCX], a
	ld a, b
	ldh [rLCDC], a
	jp Delay3

	; Bank 7 is spare CGB WRAM. Never touch the stack while it is selected.
	; On DMG the secondary tile map is disposable: the normal dialogue
	; and battle loaders populate it before making the window visible.
MewtwoSaveSecondaryMap:
	ld de, vBGMap1
	ld hl, $d000
	jr MewtwoSecondaryMapTransfer
MewtwoRestoreSecondaryMap:
	ld de, $d000
	ld hl, vBGMap1
MewtwoSecondaryMapTransfer:
	ldh a, [hGBC]
	and a
	ret z
	di
	ldh a, [rSVBK]
	ld [wOAMBuffer + 135], a
	ld a, 7
	ldh [rSVBK], a
	xor a
	ldh [rVBK], a
	ld bc, $400
.firstBank
	ld a, [de]
	inc de
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .firstBank
	ld a, 1
	ldh [rVBK], a
	; Wrap the VRAM pointer; the WRAM pointer advances to $d400.
	ld a, h
	cp $a0
	jr nz, .sourceIsVRAM
	ld h, HIGH(vBGMap1)
	jr .secondBankReady
.sourceIsVRAM
	ld d, HIGH(vBGMap1)
.secondBankReady
	ld bc, $400
.secondBank
	ld a, [de]
	inc de
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .secondBank
	ld a, [wOAMBuffer + 135]
	ldh [rSVBK], a
	xor a
	ldh [rVBK], a
	ei
	ret

MewtwoSetPsychicPalette:
	ld hl, wOAMBuffer + 136
	ld c, $38
.save
	ld a, c
	ldh [rBGPI], a
	ldh a, [rBGPD]
	ld [hli], a
	inc c
	ld a, c
	cp $40
	jr nz, .save
	ld hl, MewtwoLavenderColors
	jr MewtwoWritePalette

MewtwoRestorePalette:
	ldh a, [hGBC]
	and a
	ret z
	ld hl, wOAMBuffer + 136
MewtwoWritePalette:
	ld a, $b8
	ldh [rBGPI], a
	ld b, 8
.loop
	ld a, [hli]
	ldh [rBGPD], a
	dec b
	jr nz, .loop
	ret

MewtwoLavenderColors:
	; Light lilac, lavender, mauve and a dark purple outline (BGR555).
	dw $7bdf, $6a7e, $44f4, $1c49

MewtwoRippleOffsets:
	db 0, 1, 3, 4, 5, 4, 3, 1, 0, -1, -3, -4, -5, -4, -3, -1, $80

MewtwoPsychicEye:
	INCBIN "gfx/mewtwo_psychic_eye.2bpp"
POPS
