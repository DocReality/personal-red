CinnabarVolcano_h:
	db VOLCANO
	db CINNABAR_VOLCANO_HEIGHT, CINNABAR_VOLCANO_WIDTH
	dw CinnabarVolcanoBlocks, CinnabarVolcanoTextPointers, CinnabarVolcanoScript
	db 0 ; connections
	dw CinnabarVolcanoObject
