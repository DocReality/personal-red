CinnabarVolcanoWestObject:
	db $03 ; border block

	db 1 ; warps
	warp 28, 0, 9, CINNABAR_VOLCANO

	db 0 ; signs

	db 5 ; bathing Magmar
	object SPRITE_SLOWBRO, 4, 3, STAY, DOWN, 1
	object SPRITE_SLOWBRO, 8, 3, STAY, DOWN, 2
	object SPRITE_SLOWBRO, 7, 4, STAY, DOWN, 3
	object SPRITE_SLOWBRO, 1, 3, STAY, DOWN, 4
	object SPRITE_SLOWBRO, 2, 4, STAY, DOWN, 5

	warp_to 28, 0, CINNABAR_VOLCANO_WEST_WIDTH
