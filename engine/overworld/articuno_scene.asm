SECTION "Articuno Ice Encounter", ROMX

DEF ArticunoEffectFirstSprite EQU 24
DEF ArticunoIceTile EQU $c0
DEF ArticunoWingTile EQU $c8

PlayArticunoIceScene::
	ld a, 3
	ld [H_SPRITEINDEX], a
	xor a ; face down
	ldh [hSpriteFacingDirection], a
	call SetSpriteFacingDirection
	call UpdateSprites
	call Delay3
	ld a, [wUpdateSpritesEnabled]
	push af
	ld a, 2 ; keep the live player and NPC OAM entries
	ld [wUpdateSpritesEnabled], a
	ld de, ArticunoSceneWings + 12 * 16
	ld hl, vNPCSprites + ArticunoWingTile * 16
	lb bc, BANK(ArticunoSceneWings), 4
	call CopyVideoData
	call .OpenWings
	ld c, 18
	call DelayFrames
	ld a, ARTICUNO
	call PlayCry
	call WaitForSoundToFinish

	; Use Gen I's original battle sound engine for wind and freezing.
	ld a, [wAudioROMBank]
	push af
	ld a, [wFrequencyModifier]
	push af
	ld a, [wTempoModifier]
	push af
	ld a, $ff
	call PlaySound
	ld a, BANK(SFX_Battle_25)
	ld [wAudioROMBank], a
	ld a, $40
	ld [wFrequencyModifier], a
	ld a, $e0
	ld [wTempoModifier], a
	ld a, SFX_BATTLE_25
	call PlaySound
	call .CrystalWave
	call WaitForSoundToFinish
	ld a, SFX_BATTLE_25
	call PlaySound
	call .CrystalWave
	call WaitForSoundToFinish

	xor a
	ld hl, wOAMBuffer + ArticunoEffectFirstSprite * 4
	ld bc, 16 * 4
	call FillMemory
	call GBFadeOutToWhite
	ldh a, [hTilesetType]
	push af
	xor a
	ldh [hTilesetType], a ; stop water and current animation during the freeze
	call .FreezeWater
	ld de, ArticunoSceneRocks
	ld hl, vTileset + $02 * 16
	lb bc, BANK(ArticunoSceneRocks), 2
	call CopyVideoData
	ld de, ArticunoSceneRocks + 2 * 16
	ld hl, vTileset + $12 * 16
	lb bc, BANK(ArticunoSceneRocks), 2
	call CopyVideoData
	call GBFadeInFromWhite
	xor a
	ld [wFrequencyModifier], a
	ld a, $c0
	ld [wTempoModifier], a
	ld a, SFX_BATTLE_2B
	call PlaySound
	ld c, 60
	call DelayFrames
	call WaitForSoundToFinish
	pop af
	ldh [hTilesetType], a
	pop af
	ld [wTempoModifier], a
	pop af
	ld [wFrequencyModifier], a
	pop af
	ld [wAudioROMBank], a
	pop af
	ld [wUpdateSpritesEnabled], a
	ret

.OpenWings
	; Find Articuno's first entry by its live coordinates instead of assuming
	; where the two movable boulders fall in the OAM list.
	ld a, [Sprite03YPixels]
	add 16
	ld d, a
	ld a, [Sprite03XPixels]
	add 8
	ld e, a
	ld hl, wOAMBuffer + 4 * 4 ; skip the player
	ld b, 3 ; at most two boulders, then Articuno
.findBird
	ld a, [hli]
	cp d
	ld a, [hli]
	jr nz, .nextSprite
	cp e
	jr z, .birdFound
.nextSprite
	push de
	ld de, 14
	add hl, de
	pop de
	dec b
	jr nz, .findBird
	ret
.birdFound
	ld b, 4
	ld c, ArticunoWingTile
	ld de, 3
.copyWingTile
	ld a, c
	ld [hli], a
	ld a, $14 ; object palette 1 / CGB palette 4, tile bank 0
	ld [hl], a
	add hl, de
	inc c
	dec b
	jr nz, .copyWingTile
	ret

.CrystalWave
	ld de, ArticunoSceneSparks
	call .CopySparkTiles
	xor a
.sparkFrame
	push af
	call .DrawCrystals
	call DelayFrame
	pop af
	inc a
	cp 63
	ret z
	push af
	and 3
	jr nz, .noSparkle
	pop af
	push af
	and 4
	ld de, ArticunoSceneSparks
	jr z, .copy
	ld de, ArticunoSceneSparks + 4 * 16
.copy
	call .CopySparkTiles
.noSparkle
	pop af
	jr .sparkFrame

.CopySparkTiles
	ld hl, vNPCSprites + ArticunoIceTile * 16
	lb bc, BANK(ArticunoSceneSparks), 4
	jp CopyVideoData

.DrawCrystals
	; 16-by-16, two-pixel diagonals from Articuno, one crystal per quadrant.
	; Coordinates are recomputed from the frame so no hidden OAM sprite can
	; wrap onto the opposite edge. Each crystal has the upstream two frames.
	add a
	ld b, a
	ld hl, wOAMBuffer + ArticunoEffectFirstSprite * 4
	ld a, [Sprite03YPixels]
	add 16
	ld d, a
	ld a, [Sprite03XPixels]
	add 8
	ld e, a
	push bc
	push de
	ld a, d
	sub b
	ld d, a
	ld a, e
	sub b
	ld e, a
	call .Crystal
	pop de
	pop bc
	push bc
	push de
	ld a, d
	sub b
	ld d, a
	ld a, e
	add b
	ld e, a
	call .Crystal
	pop de
	pop bc
	push bc
	push de
	ld a, d
	add b
	ld d, a
	ld a, e
	sub b
	ld e, a
	call .Crystal
	pop de
	pop bc
	ld a, d
	add b
	ld d, a
	ld a, e
	add b
	ld e, a
.Crystal
	ld b, ArticunoIceTile
	call .CrystalTile
	ld a, e
	add 8
	ld e, a
	call .CrystalTile
	ld a, d
	add 8
	ld d, a
	ld a, e
	sub 8
	ld e, a
	call .CrystalTile
	ld a, e
	add 8
	ld e, a
.CrystalTile
	ld a, d
	cp 160
	jr c, .visibleY
	xor a
.visibleY
	ld [hli], a
	ld a, e
	cp 168
	jr c, .visibleX
	xor a
.visibleX
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, $14
	ld [hli], a
	inc b
	ret

.FreezeWater
	; Seafoam uses the usual water tile plus three current tile patterns.
	; Swap pixels only, not map/collision tiles or boulder state.
	ld hl, vTileset + $14 * 16
	call .FrozenTile
	ld hl, vTileset + $3b * 16
	call .FrozenTile
	ld hl, vTileset + $41 * 16
	call .FrozenTile
	ld hl, vTileset + $42 * 16
.FrozenTile
	ld de, ArticunoSceneWater
	lb bc, BANK(ArticunoSceneWater), 1
	jp CopyVideoData

ArticunoSceneWings:
	INCBIN "gfx/overworld/articuno_scene_wings.2bpp"
ArticunoSceneSparks:
	INCBIN "gfx/overworld/articuno_scene_sparks.2bpp"
ArticunoSceneRocks:
	INCBIN "gfx/overworld/articuno_scene_rocks.2bpp"
ArticunoSceneWater:
	INCBIN "gfx/overworld/articuno_scene_water.2bpp"
