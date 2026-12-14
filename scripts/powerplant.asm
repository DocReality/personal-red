PowerPlantScript:
	call EnableAutoTextBoxDrawing
	ld hl, Voltorb0TrainerHeader
	ld de, .ScriptPointers
	ld a, [wPowerPlantCurScript]
	call ExecuteCurMapScriptInTable
	ld [wPowerPlantCurScript], a
	ret

.ScriptPointers
	dw CheckFightingMapTrainers
	dw DisplayEnemyTrainerTextAndStartBattle
	dw EndTrainerBattle

PowerPlantTextPointers:
	dw Voltorb0Text
	dw Voltorb1Text
	dw Voltorb2Text
	dw Voltorb3Text
	dw Voltorb4Text
	dw Voltorb5Text
	dw Voltorb6Text
	dw Voltorb7Text
	dw PickUpItemText
	dw PickUpItemText
	dw PickUpItemText
	dw PickUpItemText
	dw PickUpItemText
	dw PowerPlantConsole1
	dw PowerPlantConsole2
	dw PowerPlantConsole3
	dw PowerPlantConsole4
	dw PowerPlantMagnetText

Voltorb0TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_0
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_0
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

Voltorb1TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_1
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_1
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

Voltorb2TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_2
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_2
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

Voltorb3TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_3
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_3
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

Voltorb4TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_4
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_4
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

Voltorb5TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_5
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_5
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

Voltorb6TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_6
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_6
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

Voltorb7TrainerHeader:
	dbEventFlagBit EVENT_BEAT_POWER_PLANT_VOLTORB_7, 1
	db 0 ; view range
	dwEventFlagAddress EVENT_BEAT_POWER_PLANT_VOLTORB_7, 1
	dw VoltorbBattleText ; TextBeforeBattle
	dw VoltorbBattleText ; TextAfterBattle
	dw VoltorbBattleText ; TextEndBattle
	dw VoltorbBattleText ; TextEndBattle

	db $ff

InitVoltorbBattle:
	;make the shiny attract cheat work on static wild encounters
	push hl
	push bc
	callba ShinyAttractFunction
	pop bc
	pop hl

	call TalkToTrainer
	ld a, [wCurMapScript]
	ld [wPowerPlantCurScript], a
	jp TextScriptEnd

Voltorb0Text:
	TX_ASM
	ld hl, Voltorb0TrainerHeader
	jr InitVoltorbBattle

Voltorb1Text:
	TX_ASM
	ld hl, Voltorb1TrainerHeader
	jr InitVoltorbBattle

Voltorb2Text:
	TX_ASM
	ld hl, Voltorb2TrainerHeader
	jr InitVoltorbBattle

Voltorb3Text:
	TX_ASM
	ld hl, Voltorb3TrainerHeader
	jr InitVoltorbBattle

Voltorb4Text:
	TX_ASM
	ld hl, Voltorb4TrainerHeader
	jr InitVoltorbBattle

Voltorb5Text:
	TX_ASM
	ld hl, Voltorb5TrainerHeader
	jr InitVoltorbBattle

Voltorb6Text:
	TX_ASM
	ld hl, Voltorb6TrainerHeader
	jr InitVoltorbBattle

Voltorb7Text:
	TX_ASM
	ld hl, Voltorb7TrainerHeader
	jr InitVoltorbBattle

VoltorbBattleText:
	TX_FAR _VoltorbBattleText
	db "@"

; PureRGB's four console messages, restored after the rooftop encounter.
PowerPlantConsole1:
	TX_ASM
	ld hl, .Message
	jp PowerPlantReadConsole
.Message
	text "MAGNETIC RAIL"
	line "FULLY CHARGED"
	done

PowerPlantConsole2:
	TX_ASM
	ld hl, .Message
	jp PowerPlantReadConsole
.Message
	text "SUPERCONDUCTOR"
	line "COOLANT DEPLETED"
	done

PowerPlantConsole3:
	TX_ASM
	ld hl, .Message
	jp PowerPlantReadConsole
.Message
	text "POLARITY REVERSAL"
	line "CONTROL UNIT"
	done

PowerPlantConsole4:
	TX_ASM
	ld hl, .Message
	jp PowerPlantReadConsole
.Message
	text "RESONANCE MATCHER"
	done

PowerPlantReadConsole:
	CheckEvent EVENT_BEAT_ZAPDOS
	jp z, PowerPlantPowerOut
	ld a, SFX_SWITCH
	call PlaySound
	jp PowerPlantPrintReactorText

PowerPlantPowerOut:
	ld hl, .Message
	jp PowerPlantPrintReactorText
.Message
	text "It's not working"
	line "because of the"
	cont "power outage."
	done

PowerPlantMagnetText:
	TX_ASM
	CheckEvent EVENT_BEAT_ZAPDOS
	jp z, PowerPlantPowerOut
	CheckEvent EVENT_POWER_PLANT_MAGNET_USED
	ld hl, .Spent
	jp nz, PowerPlantPrintReactorText
	ld a, [wPartyCount]
	and a
	ld hl, .NoPokemon
	jp z, PowerPlantPrintReactorText
	xor a
	ld hl, wPartyMonNicks
	call GetPartyMonName
	ld de, wPartyMon1DVs
	callba ShinyDVsChecker2
	ld hl, .AlreadyShiny
	jp nz, PowerPlantPrintReactorText
	callba PowerPlantMakeLeadShiny
	SetEvent EVENT_POWER_PLANT_MAGNET_USED
	ld a, SFX_HEAL_AILMENT
	call PlaySound
	ld hl, .Energized
	jp PowerPlantPrintReactorText
.Spent
	text "The magnet has"
	line "spent its charge."
	done
.NoPokemon
	text "The magnet hums."
	line "There is no #mon"
	cont "in your party."
	done
.AlreadyShiny
	TX_RAM wcd6d
	text " doesn't"
	line "seem to react to"
	cont "the magnet."
	done
.Energized
	text "You feel a surge"
	line "of energy go"
	cont "through you."
	para "@"
	TX_RAM wcd6d
	text ""
	line "looks energized!"
	done

PowerPlantPrintReactorText:
	call PrintText
	jp TextScriptEnd
