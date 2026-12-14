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

PowerPlantMakeLeadShiny::
	; Use the native Gen II-compatible shiny DV pattern: the Attack
	; DV's bit 1 is set, while Defense, Speed and Special are all 10.
	; Preserve the other Attack bits; HP DV is derived as usual.
	ld hl, wPartyMon1DVs
	ld a, [hl]
	and $f0
	or $2a
	ld [hli], a
	ld [hl], $aa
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

	; Preserve missing HP even if the new maximum falls. A healthy
	; Pokémon cannot faint from the DV change; a fainted one stays at 0.
	ld hl, wPartyMon1HP + 1
	ld a, [hld]
	ld e, a
	ld d, [hl]
	or d
	jr z, .done
	ld a, c
	sub e
	ld c, a
	ld a, b
	sbc d
	ld b, a
	jr nc, .haveDamage
	ld bc, 0 ; guard against stale HP already above the old maximum
.haveDamage
	ld hl, wPartyMon1MaxHP + 1
	ld a, [hld]
	sub c
	ld e, a
	ld a, [hl]
	sbc b
	ld d, a
	jr c, .leaveAlive
	or e
	jr nz, .writeHP
.leaveAlive
	ld de, 1
.writeHP
	ld a, d
	ld [wPartyMon1HP], a
	ld a, e
	ld [wPartyMon1HP + 1], a
.done
	pop af
	ld [wCurEnemyLVL], a
	pop af
	ld [wd0b5], a
	ret
