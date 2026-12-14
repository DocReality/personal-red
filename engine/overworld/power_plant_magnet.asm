SECTION "Power Plant reactor interactions", ROMX

; Runs only at confirmed victory and capture call sites. Link battles never
; touch this event; use the existing event so older completed saves work.
MarkPowerPlantZapdosResolved::
	ld a, [wLinkState]
	and a
	ret nz
	ld a, [wCurMap]
	cp POWER_PLANT_ROOF
	ret nz
	ld a, [wEnemyMonSpecies]
	cp ZAPDOS
	ret nz
	SetEvent EVENT_BEAT_ZAPDOS
	ret

PowerPlantMaxLeadDVs::
	; Keep the same species, level and stat experience. All four stored
	; DVs at 15 also give 15 HP DV from their low bits.
	ld a, $ff
	ld [wPartyMon1DVs], a
	ld [wPartyMon1DVs + 1], a
	ld a, [wd0b5]
	push af
	ld a, [wCurEnemyLVL]
	push af
	ld a, [wPartyMon1Species]
	ld [wd0b5], a
	ld a, [wPartyMon1Level]
	ld [wCurEnemyLVL], a
	call GetMonHeader

	ld hl, wPartyMon1MaxHP
	ld a, [hli]
	ld b, a
	ld c, [hl]
	push bc
	ld hl, wPartyMon1HPExp - 1
	ld de, wPartyMon1Stats
	ld b, 1 ; include existing stat experience
	call CalcStats
	pop bc

	; Like a vitamin, keep missing HP constant. Do not revive fainted
	; Pokémon, and guard against any stale max HP in old debug saves.
	ld hl, wPartyMon1HP
	ld a, [hli]
	or [hl]
	jr z, .done
	ld hl, wPartyMon1MaxHP + 1
	ld a, [hld]
	sub c
	ld c, a
	ld a, [hl]
	sbc b
	ld b, a
	jr c, .clamp
	ld hl, wPartyMon1HP + 1
	ld a, [hl]
	add c
	ld [hld], a
	ld a, [hl]
	adc b
	ld [hl], a
.clamp
	ld hl, wPartyMon1HP + 1
	ld a, [hld]
	ld b, [hl]
	ld c, a
	ld hl, wPartyMon1MaxHP + 1
	ld a, [hld]
	sub c
	ld a, [hl]
	sbc b
	jr nc, .done
	ld a, [hli]
	ld [wPartyMon1HP], a
	ld a, [hl]
	ld [wPartyMon1HP + 1], a
.done
	pop af
	ld [wCurEnemyLVL], a
	pop af
	ld [wd0b5], a
	ret
