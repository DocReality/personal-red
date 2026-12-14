DisplayElevatorFloorMenu:
	call GetCurrentElevatorFloorName
	ld hl, WhichFloorText
	call PrintText
	ld hl, wItemList
	ld a, l
	ld [wListPointer], a
	ld a, h
	ld [wListPointer + 1], a
	ld a, [wListScrollOffset]
	push af
	xor a
	ld [wCurrentMenuItem], a
	ld [wListScrollOffset], a
	ld [wPrintItemPrices], a
	ld a, SPECIALLISTMENU
	ld [wListMenuID], a
	call DisplayListMenuID
	pop bc
	ld a, b
	ld [wListScrollOffset], a
	ret c
	ld hl, wCurrentMapScriptFlags
	set 7, [hl]
	ld hl, wElevatorWarpMaps
	ld a, [wWhichPokemon]
	add a
	ld d, 0
	ld e, a
	add hl, de
	ld a, [hli]
	ld b, a
	ld a, [hl]
	ld c, a
	ld hl, wWarpEntries
	call .UpdateWarp

.UpdateWarp
	inc hl
	inc hl
	ld a, b
	ld [hli], a ; destination warp ID
	ld a, c
	ld [hli], a ; destination map ID
	ret

; Look up the current destination, not the map we entered from: it changes
; as soon as we ride the elevator, even before leaving the car.
GetCurrentElevatorFloorName:
	ld a, [wWarpEntries + 3]
	ld d, a
	ld a, [wItemList]
	ld b, a
	ld hl, wElevatorWarpMaps + 1
	ld c, 0
.loop
	ld a, [hli]
	inc hl
	cp d
	jr z, .foundFloor
	inc c
	dec b
	jr nz, .loop
	ld hl, wcd6d
	ld a, "?"
	ld [hli], a
	ld [hl], "@"
	ret
.foundFloor
	ld b, 0
	ld hl, wItemList + 1
	add hl, bc
	ld a, [hl]
	ld [wd11e], a
	jp GetItemName

WhichFloorText:
	TX_FAR _WhichFloorText
	db "@"
