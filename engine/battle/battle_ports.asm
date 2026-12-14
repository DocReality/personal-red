SECTION "Battle port helpers", ROMX

; Z when every party member other than the active battler has fainted.
HasUsableReserve:
	ld hl, wPartyMon1HP
	ld bc, wPartyMon2 - wPartyMon1 - 1
	ld a, [wPlayerMonNumber]
	ld d, a
	ld a, [wPartyCount]
	ld e, a
.loop
	ld a, [hli]
	or [hl]
	jr z, .next
	ld a, d
	and a
	jr z, .next
	or 1
	ret
.next
	add hl, bc
	dec d
	dec e
	jr nz, .loop
	xor a
	ret

; Toss PureRGB's Clefairy doll sprite toward the opponent on a short arc.
TossPokeDoll:
	ld hl, vSprites + $3B0
	ld de, PokeDollTiles
	lb bc, BANK(PokeDollTiles), 4
	call CopyVideoData
	ld a, SFX_BALL_TOSS
	call PlaySound
	ld hl, .path
.loop
	ld a, [hli]
	and a
	jr z, .done
	ld b, a
	ld a, [hli]
	ld c, a
	push hl
	ld hl, wOAMBuffer
	ld d, $3B
	call .drawRow
	ld a, b
	add 8
	ld b, a
	call .drawRow
	ld c, 3
	call DelayFrames
	pop hl
	jr .loop
.done
	ld c, 20
	call DelayFrames
	jp ClearSprites
.drawRow
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, d
	inc d
	ld [hli], a
	xor a
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, c
	add 8
	ld [hli], a
	ld a, d
	inc d
	ld [hli], a
	xor a
	ld [hli], a
	ret
.path
	db 88,40, 76,52, 65,64, 57,76, 53,88, 54,100, 58,108, 0
PokeDollTiles:
	INCBIN "gfx/battle/poke_doll.2bpp"


; Only offline in-game battles use the modern relationships. Keep the
; preexisting array exactly as it was for all Cable Club states.
GetBattleTypeChart:
	ld hl, TypeEffects
	ld a, [wLinkState]
	and a
	ret nz
	ld hl, ModernTypeEffects
	ret

FarTypeXEffectiveness:
	ld c, e
	ld a, [wMoveType]
	ld b, a
	call GetBattleTypeChart
.loop
	ld a, [hli] ; a = "attacking type" of the current type pair
	cp $ff
	jr z, .done
	cp b ; does move type match "attacking type"?
	jr nz, .nextTypePair
	ld a, [hl] ; a = "defending type" of the current type pair
	cp c ; does type 1 or 2 of defender match "defending type"?
	jr z, .matchingPairFound
.nextTypePair
	inc hl
	inc hl
	jr .loop
.matchingPairFound
	inc hl
	ld a, [wDamageMultipliers]
	and $80
	ld b, a		;b will hold the STAB bit
	ld a, [wDamageMultipliers]
	and $7F
	ld c, a		;c will hold the current multiplier
	ld a, [hl]	;a = effectiveness multiplier of the current type pair (05, 20, or 00)
	and a
	jr z, .negate
	cp 20
	jr z, .double
	cp 05
	jr z, .halve
	jr .done	;don't do anything for invalid multiplier
.halve
	srl c
	jr .update_multiplier
.double
	ld a, c
	sla a
	and $7F
	ld c, a
	jr .update_multiplier
.negate
	xor a
	ld c, a
.update_multiplier
	ld a, b
	or c
	ld [wDamageMultipliers], a
.done
	ret

FarAIGetTypeEffectiveness:
;joenote - if type-effectiveness bit is set, then do wPlayerMoveType and wEnemyMonType
;		-also changed neutral value from $10 to $0A since it makes more sense
;		-and modifying this to take into account both types
	ld a, [wUnusedC000]
	bit 3, a
	jr z, .enemyMove
	ld a, [wPlayerMoveType]
	ld d, a                    ; d = type of player move
	ld hl, wEnemyMonType
	ld b, [hl]                 ; b = type 1 of enemy's pokemon
	inc hl
	ld c, [hl]                 ; c = type 2 of enemy's pokemon
	ld a, $0A
	ld [wTypeEffectiveness], a ; initialize to neutral effectiveness
	call GetBattleTypeChart
	jr .loop
.enemyMove
	ld a, [wEnemyMoveType]
	ld d, a                    ; d = type of enemy move
	ld hl, wBattleMonType
	ld b, [hl]                 ; b = type 1 of player's pokemon
	inc hl
	ld c, [hl]                 ; c = type 2 of player's pokemon
	ld a, $0A
	ld [wTypeEffectiveness], a ; initialize to neutral effectiveness
	call GetBattleTypeChart
.loop
	ld a, [hli]
	cp $ff
	ret z
	cp d                      ; match the type of the move
	jr nz, .nextTypePair1
	ld a, [hli]
	cp b                      ; match with type 1 of pokemon
	jr z, .AImatchingPairFound
	cp c                      ; or match with type 2 of pokemon
	jr z, .AImatchingPairFound
	jr .nextTypePair2
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.AImatchingPairFound
	ld a, [hl]	;get damage multiplier
	cp $05	;is it halved?
	jr nz, .AInothalf	;jump down of not half
	ld a, [wTypeEffectiveness]	;else get the effectiveness multiplier
	srl a	;halve the multiplier
	ld [wTypeEffectiveness], a ; store damage multiplier
	jr .nextTypePair2	;get next pair in list
.AInothalf
	cp $14	;is it double?
	jr nz, .AImustbezero	;if not double either, it must be zero so skip ahead
	ld a, [wTypeEffectiveness]	;else get the effectiveness multiplier
	sla a	;double the multiplier
	ld [wTypeEffectiveness], a ; store damage multiplier
	jr .nextTypePair2	;get next pair in list
.AImustbezero
	ld a, [wTypeEffectiveness]	;else get the effectiveness multiplier
	xor a	;clear a to 00
	jr .done
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.nextTypePair1
	inc hl
.nextTypePair2
	inc hl
	jr .loop
.done
	;joenote - removed		ld a, [hl]
	ld [wTypeEffectiveness], a ; store damage multiplier
	ret

INCLUDE "data/type_effects.asm"
