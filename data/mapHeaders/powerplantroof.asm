PowerPlantRoof_h:
	db REACTOR_ROOF
	db POWER_PLANT_ROOF_HEIGHT, POWER_PLANT_ROOF_WIDTH
	dw PowerPlantRoofBlocks, PowerPlantRoofTextPointers, PowerPlantRoofScript
	db 0 ; connections
	dw PowerPlantRoofObject
