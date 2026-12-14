PowerPlantRoofObject:
	db $09 ; border block

	db 2 ; warps
	warp 2, 3, 8, POWER_PLANT
	warp 28, 1, 10, POWER_PLANT

	db 1 ; sign
	sign 3, 3, 2

	db 1 ; object
	object SPRITE_ROOF_ZAPDOS, 15, 9, STAY, DOWN, 1, ZAPDOS, 50

	warp_to 2, 3, POWER_PLANT_ROOF_WIDTH
	warp_to 28, 1, POWER_PLANT_ROOF_WIDTH
