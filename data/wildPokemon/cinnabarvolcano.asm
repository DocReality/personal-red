CinnabarVolcanoMons:
	db $0A ; same encounter frequency as Victory Road 2F
	db 36, GRAVELER
	db 38, MAGMAR
	db 37, RHYHORN
	db 36, KOFFING
	db 39, ONIX
	db 41, MAGMAR
	db 40, WEEZING
	db 42, RHYDON
	; The wild data loader and Pokédex expect ten slots. The volcano
	; chance table only selects slots 0-7.
	db 42, RHYDON
	db 42, RHYDON
	db $00 ; no surfing encounters
