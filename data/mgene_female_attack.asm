; Maximum female Attack DV, by original Gen I internal species index.
; Gold/Silver uses (Attack << 4 | Speed) <= the species' gender threshold.
; Mixed ratios have a low nibble of $F ($1F, $3F, $7F, $BF), so the
; Speed nibble does not affect the result. $FF here means no female exists.
; Data source: pret/pokegold data/pokemon/base_stats.asm and base_stats/*.asm.
MGeneFemaleAttackCaps:
	db 7 ; RHYDON
	db 15 ; KANGASKHAN
	db $FF ; NIDORAN_M
	db 11 ; CLEFAIRY
	db 7 ; SPEAROW
	db $FF ; VOLTORB
	db $FF ; NIDOKING
	db 7 ; SLOWBRO
	db 1 ; IVYSAUR
	db 7 ; EXEGGUTOR
	db 7 ; LICKITUNG
	db 7 ; EXEGGCUTE
	db 7 ; GRIMER
	db 7 ; GENGAR
	db 15 ; NIDORAN_F
	db 15 ; NIDOQUEEN
	db 7 ; CUBONE
	db 7 ; RHYHORN
	db 7 ; LAPRAS
	db 3 ; ARCANINE
	db $FF ; MEW
	db 7 ; GYARADOS
	db 7 ; SHELLDER
	db 7 ; TENTACOOL
	db 7 ; GASTLY
	db 7 ; SCYTHER
	db $FF ; STARYU
	db 1 ; BLASTOISE
	db 7 ; PINSIR
	db 7 ; TANGELA
	db $FF ; unused species
	db $FF ; unused species
	db 3 ; GROWLITHE
	db 7 ; ONIX
	db 7 ; FEAROW
	db 7 ; PIDGEY
	db 7 ; SLOWPOKE
	db 3 ; KADABRA
	db 7 ; GRAVELER
	db 15 ; CHANSEY
	db 3 ; MACHOKE
	db 7 ; MR_MIME
	db $FF ; HITMONLEE
	db $FF ; HITMONCHAN
	db 7 ; ARBOK
	db 7 ; PARASECT
	db 7 ; PSYDUCK
	db 7 ; DROWZEE
	db 7 ; GOLEM
	db $FF ; unused species
	db 3 ; MAGMAR
	db $FF ; unused species
	db 3 ; ELECTABUZZ
	db $FF ; MAGNETON
	db 7 ; KOFFING
	db $FF ; unused species
	db 7 ; MANKEY
	db 7 ; SEEL
	db 7 ; DIGLETT
	db $FF ; TAUROS
	db $FF ; unused species
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; FARFETCHD
	db 7 ; VENONAT
	db 7 ; DRAGONITE
	db $FF ; unused species
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; DODUO
	db 7 ; POLIWAG
	db 15 ; JYNX
	db $FF ; MOLTRES
	db $FF ; ARTICUNO
	db $FF ; ZAPDOS
	db $FF ; DITTO
	db 7 ; MEOWTH
	db 7 ; KRABBY
	db $FF ; unused species
	db $FF ; unused species
	db $FF ; unused species
	db 11 ; VULPIX
	db 11 ; NINETALES
	db 7 ; PIKACHU
	db 7 ; RAICHU
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; DRATINI
	db 7 ; DRAGONAIR
	db 1 ; KABUTO
	db 1 ; KABUTOPS
	db 7 ; HORSEA
	db 7 ; SEADRA
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; SANDSHREW
	db 7 ; SANDSLASH
	db 1 ; OMANYTE
	db 1 ; OMASTAR
	db 11 ; JIGGLYPUFF
	db 11 ; WIGGLYTUFF
	db 1 ; EEVEE
	db 1 ; FLAREON
	db 1 ; JOLTEON
	db 1 ; VAPOREON
	db 3 ; MACHOP
	db 7 ; ZUBAT
	db 7 ; EKANS
	db 7 ; PARAS
	db 7 ; POLIWHIRL
	db 7 ; POLIWRATH
	db 7 ; WEEDLE
	db 7 ; KAKUNA
	db 7 ; BEEDRILL
	db $FF ; unused species
	db 7 ; DODRIO
	db 7 ; PRIMEAPE
	db 7 ; DUGTRIO
	db 7 ; VENOMOTH
	db 7 ; DEWGONG
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; CATERPIE
	db 7 ; METAPOD
	db 7 ; BUTTERFREE
	db 3 ; MACHAMP
	db $FF ; unused species
	db 7 ; GOLDUCK
	db 7 ; HYPNO
	db 7 ; GOLBAT
	db $FF ; MEWTWO
	db 1 ; SNORLAX
	db 7 ; MAGIKARP
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; MUK
	db $FF ; unused species
	db 7 ; KINGLER
	db 7 ; CLOYSTER
	db $FF ; unused species
	db $FF ; ELECTRODE
	db 11 ; CLEFABLE
	db 7 ; WEEZING
	db 7 ; PERSIAN
	db 7 ; MAROWAK
	db $FF ; unused species
	db 7 ; HAUNTER
	db 3 ; ABRA
	db 3 ; ALAKAZAM
	db 7 ; PIDGEOTTO
	db 7 ; PIDGEOT
	db $FF ; STARMIE
	db 1 ; BULBASAUR
	db 1 ; VENUSAUR
	db 7 ; TENTACRUEL
	db $FF ; unused species
	db 7 ; GOLDEEN
	db 7 ; SEAKING
	db $FF ; unused species
	db $FF ; unused species
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; PONYTA
	db 7 ; RAPIDASH
	db 7 ; RATTATA
	db 7 ; RATICATE
	db $FF ; NIDORINO
	db 15 ; NIDORINA
	db 7 ; GEODUDE
	db $FF ; PORYGON
	db 1 ; AERODACTYL
	db $FF ; unused species
	db $FF ; MAGNEMITE
	db $FF ; unused species
	db $FF ; unused species
	db 1 ; CHARMANDER
	db 1 ; SQUIRTLE
	db 1 ; CHARMELEON
	db 1 ; WARTORTLE
	db 1 ; CHARIZARD
	db $FF ; unused species
	db $FF ; unused species
	db $FF ; unused species
	db $FF ; unused species
	db 7 ; ODDISH
	db 7 ; GLOOM
	db 7 ; VILEPLUME
	db 7 ; BELLSPROUT
	db 7 ; WEEPINBELL
	db 7 ; VICTREEBEL
MGeneFemaleAttackCapsEnd:
