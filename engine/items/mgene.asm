; DE points to the selected party Pokémon. Sets carry if nothing changes.
MGeneSetFemaleAttack:
	ld a, [de]
	dec a
	cp MGeneFemaleAttackCapsEnd - MGeneFemaleAttackCaps
	jr nc, .noEffect
	ld c, a
	ld b, 0
	ld hl, MGeneFemaleAttackCaps
	add hl, bc
	ld a, [hl]
	cp $ff
	jr z, .noEffect
	ld c, a ; highest female Attack DV

	ld hl, wPartyMon1DVs - wPartyMon1
	add hl, de
	ld a, [hli]
	ld b, a ; original Attack and Defense DVs
	and $0f
	cp $0a
	jr nz, .apply
	ld a, [hl]
	cp $aa
	jr nz, .apply

	; Defense, Speed and Special are all 10. Attack bit 1 then
	; decides whether the Pokémon is shiny. Preserve that bit.
	ld a, b
	and $20
	swap a
	ld d, a
.findAttack
	ld a, c
	and $02
	cp d
	jr z, .apply
	dec c
	jr nz, .findAttack
	ld a, d
	and a ; 0 is only legal for a non-shiny in this branch
	jr nz, .noEffect
.apply
	ld a, c
	swap a
	ld c, a
	ld a, b
	and $0f
	or c
	cp b
	jr z, .noEffect
	dec hl
	ld [hl], a
	and a
	ret
.noEffect
	scf
	ret

; CalcStats uses the selected mon's header and level loaded by ItemUseMedicine.
; Leave current HP as-is unless a lower derived HP DV reduces its maximum.
RecalculateMGeneStats:
	push de
	ld hl, wPartyMon1Exp + 2 - wPartyMon1
	add hl, de
	push hl
	ld hl, wPartyMon1Stats - wPartyMon1
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld b, 1
	call CalcStats
	pop de

	ld hl, wPartyMon1MaxHP - wPartyMon1
	add hl, de
	inc de ; current HP follows species
	ld a, [de]
	cp [hl]
	ret c
	jr nz, .clamp
	inc de
	inc hl
	ld a, [de]
	cp [hl]
	ret c
	ret z
	dec de
	dec hl
.clamp
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ret

INCLUDE "data/mgene_female_attack.asm"
