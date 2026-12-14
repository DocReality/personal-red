PowerPlantObject:
	db $2e ; border block

	db 15 ; warps
	warp 4, 35, 3, -1
	warp 5, 35, 3, -1
	warp 1, 10, 3, POWER_PLANT
	warp 45, 2, 2, POWER_PLANT
	warp 45, 1, 5, POWER_PLANT
	warp 45, 10, 4, POWER_PLANT
	warp 45, 9, 7, POWER_PLANT
	warp 45, 34, 6, POWER_PLANT
	warp 46, 35, 0, POWER_PLANT_ROOF
	warp 47, 35, 0, POWER_PLANT_ROOF
	warp 55, 1, 1, POWER_PLANT_ROOF
	warp 55, 2, 12, POWER_PLANT
	warp 55, 9, 11, POWER_PLANT
	warp 55, 10, 14, POWER_PLANT
	warp 55, 26, 13, POWER_PLANT

	db 5 ; signs
	sign 46, 23, 14 ; magnetic rail console
	sign 47, 23, 15 ; superconductor console
	sign 53, 23, 16 ; polarity reversal console
	sign 54, 23, 17 ; resonance matcher console
	sign 50, 17, 18 ; reactor magnet

	db 13 ; objects
	object SPRITE_BALL, 9, 20, STAY, NONE, 1, VOLTORB, 40
	object SPRITE_BALL, 32, 18, STAY, NONE, 2, VOLTORB, 40
	object SPRITE_BALL, 21, 25, STAY, NONE, 3, VOLTORB, 40
	object SPRITE_BALL, 25, 18, STAY, NONE, 4, ELECTRODE, 43
	object SPRITE_BALL, 23, 34, STAY, NONE, 5, VOLTORB, 40
	object SPRITE_BALL, 26, 28, STAY, NONE, 6, VOLTORB, 40
	object SPRITE_BALL, 21, 14, STAY, NONE, 7, ELECTRODE, 43
	object SPRITE_BALL, 37, 32, STAY, NONE, 8, VOLTORB, 40
	object SPRITE_BALL, 7, 25, STAY, NONE, 9, CARBOS
	object SPRITE_BALL, 28, 3, STAY, NONE, 10, HP_UP
	object SPRITE_BALL, 34, 3, STAY, NONE, 11, RARE_CANDY
	object SPRITE_BALL, 26, 32, STAY, NONE, 12, TM_25
	object SPRITE_BALL, 20, 32, STAY, NONE, 13, TM_33

	; warp-to
	warp_to 4, 35, POWER_PLANT_WIDTH
	warp_to 5, 35, POWER_PLANT_WIDTH
	warp_to 1, 10, POWER_PLANT_WIDTH
	warp_to 45, 2, POWER_PLANT_WIDTH
	warp_to 45, 1, POWER_PLANT_WIDTH
	warp_to 45, 10, POWER_PLANT_WIDTH
	warp_to 45, 9, POWER_PLANT_WIDTH
	warp_to 45, 34, POWER_PLANT_WIDTH
	warp_to 46, 35, POWER_PLANT_WIDTH
	warp_to 47, 35, POWER_PLANT_WIDTH
	warp_to 55, 1, POWER_PLANT_WIDTH
	warp_to 55, 2, POWER_PLANT_WIDTH
	warp_to 55, 9, POWER_PLANT_WIDTH
	warp_to 55, 10, POWER_PLANT_WIDTH
	warp_to 55, 26, POWER_PLANT_WIDTH
