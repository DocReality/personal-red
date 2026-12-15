CinnabarVolcanoWestScript:
	jp EnableAutoTextBoxDrawing

CinnabarVolcanoWestTextPointers:
	REPT 5
	dw MagmarBathText
	ENDR

MagmarBathText:
	TX_ASM
	ld a, MAGMAR
	call PlayCry
	call WaitForSoundToFinish
	CheckEvent EVENT_MAGMAR_BATH_USED
	ld hl, .resting
	jr nz, .print
	ld hl, wPartySpecies
	ld de, 1
	ld a, MAGMAR
	call IsInArray
	ld hl, .hint
	jr nc, .print
	ld hl, .offer
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .done
	lb bc, PP_UP, 1
	call GiveItem
	ld hl, .full
	jr nc, .print
	SetEvent EVENT_MAGMAR_BATH_USED
	ld hl, .bath
	call PrintText
	ld a, MAGMAR
	call PlayCry
	call WaitForSoundToFinish
	ld hl, .reward
.print
	call PrintText
.done
	jp TextScriptEnd

.hint
	text "Wild Magmar bathe"
	line "in the lava."
	para "There's room for"
	line "one more Magmar!"
	done

.offer
	text "Let your Magmar"
	line "bathe in the lava?"
	done

.bath
	text "Magmar dives in!"
	para "It comes back"
	line "holding something!"
	done

.reward
	text "<PLAYER> received"
	line "@"
	TX_RAM wcf4b ; item name supplied by GiveItem
	text "!@"
	TX_SFX_ITEM_1
	db "@"

.resting
	text "Magmar is taking"
	line "a break."
	para "Come back for"
	line "another bath!"
	done

.full
	text "Make room in your"
	line "Bag first!"
	done
