; PureRGB v2.7.8 extended Safari Zone score, adapted to Personal Red.
; Phrases and finite repeats are expanded to resolve per-channel state.
; Intro and infinite loop boundaries, pitches, envelopes, and drums are retained.

MACRO safari_drum
	db $b0 | (\2 - 1)
	db \1
ENDM


Music_SafariZoneExtended_Ch0:
	tempo 132
	volume 7, 7
	vibrato 6, 3, 4
	toggleperfectpitch
	duty 2
	notetype 12, 9, 2
	octave 3
	pitchbend 1, 4, a_
	C_ 1
	pitchbend 1, 4, a_
	G_ 1
	pitchbend 1, 4, a_
	C_ 1
	pitchbend 1, 4, a_
	G_ 1
	rest 12
	tempo 150
	duty 3
	notetype 12, 10, 2
	octave 3
	C_ 4
	G_ 4
	C_ 4
	G_ 4
	C_ 4
	G_ 4
	C_ 4
	notetype 12, 10, 4
	F# 4
	notetype 12, 10, 2
	octave 3
	C_ 4
	G_ 4
	C_ 4
	G_ 4
	C_ 4
	G_ 4
	C_ 4
	notetype 12, 10, 4
	F# 2
	tempo 75
.loop
	notetype 12, 10, 4
	notetype 12, 10, 7
	octave 4
	C_ 2
	D_ 2
	D# 1
	E_ 7
	D_ 4
	F_ 8
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	C_ 4
	octave 3
	G_ 8
	rest 8
	notetype 12, 8, 7
	rest 4
	octave 3
	F_ 8
	C_ 4
	F_ 8
	rest 12
	G_ 8
	E_ 4
	G_ 8
	rest 8
	notetype 12, 10, 7
	octave 4
	A_ 2
	B_ 2
	octave 5
	C_ 8
	rest 4
	octave 4
	B_ 1
	octave 5
	C_ 7
	octave 4
	B_ 4
	A_ 4
	octave 5
	C_ 4
	octave 4
	A# 1
	B_ 7
	G_ 4
	C_ 8
	rest 8
	notetype 12, 8, 7
	rest 4
	octave 4
	C_ 8
	rest 4
	C_ 8
	rest 12
	octave 3
	G_ 8
	rest 4
	B_ 8
	rest 8
	notetype 12, 10, 7
	octave 4
	C_ 2
	D_ 2
	D# 1
	E_ 7
	D_ 4
	F_ 8
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	C_ 4
	octave 3
	G_ 8
	rest 8
	notetype 12, 8, 7
	rest 4
	octave 3
	F_ 8
	C_ 4
	F_ 8
	rest 12
	G_ 8
	E_ 4
	G_ 8
	rest 8
	notetype 12, 10, 7
	octave 4
	A_ 2
	B_ 2
	octave 5
	C_ 8
	rest 4
	octave 4
	B_ 1
	octave 5
	C_ 7
	octave 4
	B_ 4
	A_ 4
	octave 5
	C_ 4
	octave 4
	A# 1
	B_ 7
	G_ 4
	C_ 8
	rest 8
	notetype 12, 8, 7
	rest 4
	octave 4
	C_ 8
	rest 4
	C_ 8
	rest 12
	octave 3
	G_ 8
	rest 4
	B_ 8
	rest 8
	octave 3
	C_ 2
	D_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	E_ 2
	G_ 2
	F# 2
	G_ 2
	B_ 2
	octave 4
	C_ 8
	rest 4
	duty 2
	notetype 12, 9, 15
	octave 4
	A_ 2
	B_ 2
	octave 5
	C_ 8
	rest 4
	octave 4
	B_ 1
	octave 5
	C_ 7
	octave 4
	B_ 4
	A_ 4
	octave 5
	C_ 4
	octave 4
	A# 1
	B_ 7
	G_ 4
	C_ 8
	rest 8
	notetype 12, 3, 7
	octave 5
	G_ 2
	E_ 2
	C_ 2
	E_ 2
	G_ 2
	A_ 2
	B_ 2
	A_ 2
	G_ 2
	E_ 2
	C_ 2
	E_ 2
	G_ 2
	A_ 2
	B_ 2
	A_ 2
	G_ 2
	E_ 2
	octave 8
	C_ 2
	octave 7
	B_ 2
	G_ 2
	E_ 2
	C_ 2
	octave 6
	B_ 2
	G_ 2
	E_ 2
	C_ 2
	octave 5
	B_ 2
	G_ 2
	E_ 2
	C_ 2
	octave 4
	B_ 2
	duty 2
	notetype 12, 9, 15
	octave 4
	A_ 2
	B_ 2
	octave 5
	C_ 8
	rest 4
	octave 4
	B_ 1
	octave 5
	C_ 7
	octave 4
	B_ 4
	A_ 4
	octave 5
	C_ 4
	octave 4
	A# 1
	B_ 7
	G_ 4
	C_ 8
	rest 8
	duty 3
	notetype 12, 12, 7
	octave 4
	C_ 2
	D_ 2
	E_ 10
	rest 2
	E_ 1
	F_ 7
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	F_ 2
	E_ 2
	D_ 8
	rest 8
	notetype 12, 10, 7
	octave 4
	C_ 2
	D_ 2
	D# 1
	E_ 7
	D_ 4
	F_ 8
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	C_ 4
	octave 3
	G_ 8
	rest 8
	octave 3
	G_ 2
	G# 2
	A_ 8
	octave 4
	C_ 4
	C# 1
	D_ 7
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	C_ 8
	octave 3
	G_ 4
	octave 4
	G_ 8
	rest 8
	octave 4
	A_ 2
	B_ 2
	octave 5
	C_ 8
	rest 4
	octave 4
	B_ 1
	octave 5
	C_ 7
	octave 4
	B_ 4
	A_ 4
	octave 5
	C_ 4
	octave 4
	A# 1
	B_ 7
	G_ 4
	C_ 8
	rest 8
	octave 4
	C_ 2
	D_ 2
	E_ 10
	rest 2
	E_ 1
	F_ 7
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	F_ 2
	E_ 2
	D_ 8
	rest 8
	octave 4
	C_ 2
	D_ 2
	D# 1
	E_ 7
	D_ 4
	F_ 8
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	C_ 4
	octave 3
	G_ 8
	rest 8
	octave 3
	G_ 2
	G# 2
	A_ 8
	octave 4
	C_ 4
	C# 1
	D_ 7
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	C_ 8
	octave 3
	G_ 4
	octave 4
	G_ 8
	rest 8
	octave 4
	A_ 2
	B_ 2
	octave 5
	C_ 8
	rest 4
	octave 4
	B_ 1
	octave 5
	C_ 7
	octave 4
	B_ 4
	A_ 4
	octave 5
	C_ 4
	octave 4
	A# 1
	B_ 7
	G_ 4
	C_ 8
	rest 8
	octave 4
	C_ 2
	D_ 2
	E_ 10
	rest 2
	E_ 1
	F_ 7
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	F_ 2
	E_ 2
	D_ 8
	rest 8
	octave 3
	C_ 2
	D_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	D_ 2
	rest 2
	D_ 4
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	E_ 2
	G_ 2
	F# 2
	G_ 2
	B_ 2
	octave 4
	C_ 8
	rest 4
	rest 16
	rest 16
	rest 16
	rest 16
	loopchannel 0, .loop

Music_SafariZoneExtended_Ch1:
	duty 2
	vibrato 8, 2, 5
	notetype 12, 10, 2
	octave 4
	G_ 1
	D_ 1
	G_ 1
	D_ 1
	rest 12
	duty 3
	notetype 12, 11, 2
	octave 3
	G_ 4
	D_ 4
	G_ 4
	D_ 4
	G_ 4
	D_ 4
	G_ 4
	notetype 12, 11, 5
	A_ 4
	notetype 12, 11, 2
	octave 3
	G_ 4
	D_ 4
	G_ 4
	D_ 4
	G_ 4
	D_ 4
	G_ 4
	notetype 12, 11, 5
	B_ 2
.loop
	notetype 12, 11, 5
	notetype 12, 8, 7
	rest 4
	octave 3
	G_ 8
	C_ 4
	G_ 8
	rest 12
	G_ 8
	E_ 4
	G_ 8
	rest 8
	notetype 12, 10, 7
	octave 3
	G_ 2
	G# 2
	A_ 8
	octave 4
	C_ 4
	C# 1
	D_ 7
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	C_ 8
	octave 3
	G_ 4
	octave 4
	G_ 8
	rest 8
	notetype 12, 8, 7
	rest 4
	octave 4
	A_ 8
	rest 4
	A_ 8
	rest 12
	G_ 8
	rest 4
	E_ 8
	rest 8
	notetype 12, 10, 7
	octave 4
	C_ 2
	D_ 2
	E_ 10
	rest 2
	E_ 1
	F_ 7
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	F_ 2
	E_ 2
	D_ 8
	rest 8
	notetype 12, 8, 7
	rest 4
	octave 3
	G_ 8
	C_ 4
	G_ 8
	rest 12
	G_ 8
	E_ 4
	G_ 8
	rest 8
	notetype 12, 10, 7
	octave 3
	G_ 2
	G# 2
	A_ 8
	octave 4
	C_ 4
	C# 1
	D_ 7
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	C_ 8
	octave 3
	G_ 4
	octave 4
	G_ 8
	rest 8
	notetype 12, 8, 7
	rest 4
	octave 4
	A_ 8
	rest 4
	A_ 8
	rest 12
	G_ 8
	rest 4
	E_ 8
	rest 8
	notetype 12, 10, 7
	octave 4
	C_ 2
	D_ 2
	E_ 10
	rest 2
	E_ 1
	F_ 7
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	F_ 2
	E_ 2
	D_ 8
	rest 8
	rest 4
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	F_ 2
	rest 2
	F_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	G_ 2
	rest 2
	G_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	F_ 2
	rest 2
	F_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	F_ 2
	rest 2
	F_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 4
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 8
	rest 8
	duty 2
	notetype 12, 5, 7
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	G_ 2
	E_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	G_ 2
	E_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	G_ 2
	E_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	notetype 12, 9, 15
	octave 4
	C_ 2
	D_ 2
	E_ 10
	rest 2
	E_ 1
	F_ 7
	E_ 4
	D_ 4
	F_ 4
	D# 1
	E_ 7
	F_ 2
	E_ 2
	D_ 8
	rest 8
	duty 2
	notetype 12, 5, 7
	G_ 2
	E_ 2
	duty 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	G_ 2
	E_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	G_ 2
	E_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	G_ 2
	E_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 2
	octave 5
	B_ 2
	duty 3
	notetype 12, 10, 7
	octave 4
	E_ 2
	F_ 2
	F# 1
	G_ 7
	rest 4
	A_ 8
	G_ 4
	F_ 4
	A_ 4
	G_ 8
	F# 1
	G_ 3
	G_ 8
	rest 8
	octave 3
	G_ 2
	B_ 2
	octave 4
	C_ 8
	octave 3
	B_ 4
	octave 4
	D_ 8
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	octave 3
	B_ 1
	octave 4
	C_ 7
	octave 3
	A_ 4
	C_ 4
	notetype 12, 12, 7
	octave 5
	C_ 2
	octave 4
	B_ 2
	G_ 2
	E_ 2
	C_ 2
	E_ 2
	notetype 12, 10, 7
	octave 3
	D_ 2
	E_ 2
	F_ 8
	A_ 4
	A# 1
	B_ 7
	A_ 4
	G_ 4
	B_ 4
	G_ 8
	E_ 4
	octave 4
	E_ 4
	notetype 12, 12, 7
	octave 4
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 5
	C_ 2
	E_ 2
	notetype 12, 10, 7
	octave 4
	F_ 2
	G_ 2
	A_ 8
	rest 4
	G# 1
	A_ 7
	G_ 4
	F_ 4
	A_ 4
	F# 1
	G_ 7
	E_ 4
	octave 3
	G_ 4
	notetype 12, 12, 7
	octave 6
	C_ 2
	octave 5
	C_ 1
	rest 1
	C_ 2
	octave 6
	C_ 2
	octave 5
	C_ 1
	rest 1
	C_ 2
	notetype 12, 10, 7
	octave 3
	A_ 2
	B_ 2
	octave 4
	C_ 10
	rest 2
	C# 1
	D_ 7
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	octave 3
	B_ 1
	octave 4
	C_ 7
	D_ 2
	C_ 2
	octave 3
	G_ 4
	notetype 12, 12, 7
	octave 4
	B_ 2
	G_ 2
	D_ 2
	B_ 2
	G_ 2
	D_ 2
	notetype 12, 10, 7
	octave 3
	G_ 2
	B_ 2
	octave 4
	C_ 8
	octave 3
	B_ 4
	octave 4
	D_ 8
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	octave 3
	B_ 1
	octave 4
	C_ 7
	octave 3
	A_ 4
	C_ 4
	notetype 12, 12, 7
	octave 4
	C_ 1
	rest 1
	E_ 2
	G_ 2
	C_ 1
	rest 1
	E_ 2
	G_ 2
	notetype 12, 10, 7
	octave 3
	D_ 2
	E_ 2
	F_ 8
	A_ 4
	A# 1
	B_ 7
	A_ 4
	G_ 4
	B_ 4
	G_ 8
	E_ 4
	octave 4
	E_ 4
	notetype 12, 12, 7
	octave 5
	C_ 1
	octave 4
	B_ 1
	E_ 1
	G_ 1
	rest 2
	C_ 1
	octave 3
	B_ 1
	E_ 1
	G_ 1
	rest 2
	notetype 12, 10, 7
	octave 4
	F_ 2
	G_ 2
	A_ 8
	rest 4
	G# 1
	A_ 7
	G_ 4
	F_ 4
	A_ 4
	F# 1
	G_ 7
	E_ 4
	octave 3
	G_ 4
	notetype 12, 12, 7
	octave 3
	C_ 1
	E_ 1
	G_ 1
	octave 4
	C_ 1
	E_ 1
	G_ 1
	octave 5
	C_ 1
	E_ 1
	G_ 1
	octave 6
	C_ 1
	E_ 1
	G_ 1
	octave 7
	notetype 12, 10, 7
	octave 3
	A_ 2
	B_ 2
	octave 4
	C_ 10
	rest 2
	C# 1
	D_ 7
	C_ 4
	octave 3
	B_ 4
	octave 4
	D_ 4
	octave 3
	B_ 1
	octave 4
	C_ 7
	D_ 2
	C_ 2
	octave 3
	G_ 4
	notetype 12, 12, 7
	octave 7
	D_ 1
	octave 6
	B_ 1
	G_ 1
	D_ 1
	octave 5
	B_ 1
	G_ 1
	D_ 1
	octave 4
	B_ 1
	G_ 1
	D_ 1
	octave 3
	B_ 1
	G_ 1
	notetype 12, 10, 7
	rest 4
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	E_ 2
	G_ 2
	B_ 2
	octave 4
	C_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	F_ 2
	rest 2
	F_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	G_ 2
	rest 2
	G_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	F_ 2
	rest 2
	F_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	E_ 2
	rest 2
	E_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 3
	F_ 2
	rest 2
	F_ 4
	octave 5
	E_ 2
	D_ 2
	C_ 2
	octave 4
	G_ 2
	octave 4
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 5
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 6
	C_ 8
	rest 8
	rest 12
	rest 16
	rest 16
	rest 16
	loopchannel 0, .loop

Music_SafariZoneExtended_Ch2:
	notetype 12, 1, 0
	rest 16
	octave 3
	A_ 2
	rest 2
	octave 4
	D_ 2
	rest 2
	octave 3
	A_ 2
	rest 2
	octave 4
	D_ 2
	rest 2
	octave 3
	A_ 2
	rest 2
	octave 4
	D_ 2
	rest 2
	octave 3
	A_ 2
	rest 2
	octave 4
	A_ 4
	octave 3
	A_ 2
	rest 2
	octave 4
	D_ 2
	rest 2
	octave 3
	A_ 2
	rest 2
	octave 4
	D_ 2
	rest 2
	octave 3
	A_ 2
	rest 2
	octave 4
	D_ 2
	rest 2
	octave 3
	A_ 2
	rest 2
	octave 4
	B_ 2
.loop
	notetype 12, 3, 0
	vibrato 9, 2, 8
	rest 4
	octave 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	C_ 2
	rest 2
	C_ 6
	rest 2
	G_ 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	C_ 2
	rest 2
	C_ 6
	rest 2
	G_ 4
	octave 3
	A_ 2
	rest 2
	A_ 6
	rest 2
	A_ 2
	A_ 2
	B_ 2
	rest 2
	B_ 6
	rest 2
	B_ 4
	octave 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	octave 3
	G_ 2
	rest 2
	G_ 6
	rest 2
	F_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	C_ 2
	rest 2
	C_ 6
	rest 2
	A_ 2
	B_ 2
	octave 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	octave 3
	C_ 2
	rest 2
	C_ 6
	rest 2
	octave 5
	C_ 2
	octave 4
	B_ 2
	E_ 2
	rest 2
	E_ 6
	rest 2
	E_ 2
	E_ 2
	F_ 2
	rest 2
	F_ 6
	rest 2
	F_ 2
	F# 2
	G_ 2
	rest 2
	G_ 6
	rest 2
	G_ 2
	G_ 2
	G_ 2
	rest 2
	G_ 6
	rest 2
	F_ 2
	E_ 2
	octave 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	C_ 2
	rest 2
	C_ 6
	rest 2
	G_ 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	C_ 2
	rest 2
	C_ 6
	rest 2
	G_ 4
	octave 3
	A_ 2
	rest 2
	A_ 6
	rest 2
	A_ 2
	A_ 2
	B_ 2
	rest 2
	B_ 6
	rest 2
	B_ 4
	octave 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	octave 3
	G_ 2
	rest 2
	G_ 6
	rest 2
	F_ 2
	E_ 2
	octave 3
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	C_ 2
	rest 2
	C_ 6
	rest 2
	A_ 2
	B_ 2
	octave 4
	C_ 2
	rest 2
	C_ 6
	rest 2
	C_ 2
	C_ 2
	octave 3
	C_ 2
	rest 2
	C_ 6
	rest 2
	octave 5
	C_ 2
	octave 4
	B_ 2
	E_ 2
	rest 2
	E_ 6
	rest 2
	E_ 2
	E_ 2
	F_ 2
	rest 2
	F_ 6
	rest 2
	F_ 2
	F# 2
	G_ 2
	rest 2
	G_ 6
	rest 2
	G_ 2
	G_ 2
	G_ 2
	rest 2
	G_ 6
	rest 2
	F_ 2
	E_ 2
	notetype 12, 3, 6
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	octave 3
	D_ 2
	E_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	E_ 2
	D_ 2
	E_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	E_ 2
	G_ 2
	octave 3
	E_ 2
	F_ 2
	rest 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	F_ 2
	E_ 2
	F_ 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	E_ 2
	B_ 2
	octave 3
	E_ 2
	G_ 2
	rest 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	octave 3
	G_ 2
	F_ 2
	G_ 2
	octave 2
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	B_ 2
	octave 4
	C_ 8
	rest 4
	notetype 12, 2, 6
	notetype 12, 2, 0
	vibrato 18, 2, 5
	rest 4
	F_ 16
	F_ 16
	E_ 16
	E_ 16
	D_ 16
	D_ 16
	G_ 16
	G_ 16
	F_ 16
	F_ 16
	E_ 16
	E_ 12
	notetype 12, 3, 0
	notetype 12, 3, 6
	octave 2
	C_ 2
	D_ 2
	E_ 10
	rest 2
	F_ 8
	E_ 4
	D_ 4
	F_ 4
	octave 1
	G_ 4
	octave 3
	F# 1
	G_ 3
	F# 1
	G_ 3
	F# 1
	G_ 3
	F# 1
	G_ 1
	D_ 2
	F_ 2
	G_ 2
	D_ 2
	F_ 2
	F_ 2
	G_ 2
	notetype 12, 2, 6
	octave 2
	C_ 2
	rest 2
	C_ 4
	B_ 1
	octave 3
	C_ 3
	octave 2
	C_ 2
	C_ 4
	C_ 4
	C_ 2
	B_ 1
	octave 3
	C_ 1
	octave 2
	G_ 2
	A# 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	B_ 1
	octave 3
	C_ 3
	octave 2
	C_ 2
	C_ 4
	C_ 4
	C_ 2
	octave 3
	B_ 1
	octave 4
	C_ 1
	octave 3
	G_ 2
	A# 2
	octave 4
	C_ 2
	octave 2
	F_ 2
	rest 2
	F_ 4
	octave 3
	E_ 1
	F_ 3
	octave 2
	F_ 2
	G_ 4
	octave 3
	G_ 4
	octave 2
	G_ 2
	octave 3
	F# 1
	G_ 1
	D_ 2
	F_ 2
	G_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	B_ 1
	octave 3
	C_ 3
	octave 2
	C_ 1
	rest 1
	C_ 1
	rest 1
	octave 3
	B_ 1
	octave 4
	C_ 1
	octave 3
	G_ 1
	rest 1
	G_ 1
	rest 1
	B_ 1
	octave 4
	C_ 1
	octave 3
	G_ 1
	rest 1
	G_ 1
	rest 1
	A_ 2
	B_ 2
	octave 2
	A_ 2
	rest 2
	A_ 4
	octave 3
	E_ 1
	F_ 3
	octave 2
	A_ 1
	rest 1
	A_ 4
	A_ 4
	A_ 2
	octave 3
	E_ 1
	F_ 3
	octave 2
	A_ 2
	octave 3
	F_ 2
	octave 2
	G_ 2
	rest 2
	G_ 4
	octave 3
	D_ 1
	E_ 3
	octave 2
	G_ 1
	rest 1
	G_ 4
	G_ 4
	G_ 2
	octave 3
	D_ 1
	E_ 3
	octave 2
	G_ 2
	octave 3
	E_ 2
	octave 2
	F# 2
	rest 2
	F# 4
	octave 3
	D_ 1
	E_ 3
	octave 2
	F# 1
	rest 1
	F# 4
	F# 4
	F# 2
	octave 3
	D_ 1
	E_ 3
	octave 2
	F# 2
	octave 3
	F# 2
	F# 1
	G_ 1
	D_ 1
	rest 1
	F_ 1
	rest 1
	G_ 2
	D_ 1
	rest 1
	F_ 1
	rest 1
	F# 2
	G_ 2
	octave 4
	F# 1
	G_ 1
	D_ 1
	rest 1
	F_ 1
	rest 1
	G_ 2
	D_ 1
	rest 1
	F_ 1
	rest 1
	F# 2
	G_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	B_ 1
	octave 3
	C_ 3
	octave 2
	C_ 2
	C_ 4
	C_ 4
	C_ 2
	B_ 1
	octave 3
	C_ 1
	octave 2
	G_ 2
	A# 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	B_ 1
	octave 3
	C_ 3
	octave 2
	C_ 2
	C_ 4
	C_ 4
	C_ 2
	octave 3
	B_ 1
	octave 4
	C_ 1
	octave 3
	G_ 2
	A# 2
	octave 4
	C_ 2
	octave 2
	F_ 2
	rest 2
	F_ 4
	octave 3
	E_ 1
	F_ 3
	octave 2
	F_ 2
	G_ 4
	octave 3
	G_ 4
	octave 2
	G_ 2
	octave 3
	F# 1
	G_ 1
	D_ 2
	F_ 2
	G_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	B_ 1
	octave 3
	C_ 3
	octave 2
	C_ 1
	rest 1
	C_ 1
	rest 1
	octave 3
	B_ 1
	octave 4
	C_ 1
	octave 3
	G_ 1
	rest 1
	G_ 1
	rest 1
	B_ 1
	octave 4
	C_ 1
	octave 3
	G_ 1
	rest 1
	G_ 1
	rest 1
	A_ 2
	B_ 2
	octave 2
	A_ 2
	rest 2
	A_ 4
	octave 3
	E_ 1
	F_ 3
	octave 2
	A_ 1
	rest 1
	A_ 4
	A_ 4
	A_ 2
	octave 3
	E_ 1
	F_ 3
	octave 2
	A_ 2
	octave 3
	F_ 2
	octave 2
	G_ 2
	rest 2
	G_ 4
	octave 3
	D_ 1
	E_ 3
	octave 2
	G_ 1
	rest 1
	G_ 4
	G_ 4
	G_ 2
	octave 3
	D_ 1
	E_ 3
	octave 2
	G_ 2
	octave 3
	E_ 2
	octave 2
	F# 2
	rest 2
	F# 4
	octave 3
	D_ 1
	E_ 3
	octave 2
	F# 1
	rest 1
	F# 4
	F# 4
	F# 2
	octave 3
	D_ 1
	E_ 3
	octave 2
	F# 2
	octave 3
	F# 2
	F# 1
	G_ 1
	D_ 1
	rest 1
	F_ 1
	rest 1
	G_ 2
	D_ 1
	rest 1
	F_ 1
	rest 1
	F# 2
	G_ 2
	octave 4
	F# 1
	G_ 1
	D_ 1
	rest 1
	F_ 1
	rest 1
	G_ 2
	D_ 1
	rest 1
	F_ 1
	rest 1
	F# 2
	G_ 2
	notetype 12, 3, 6
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	E_ 2
	G_ 2
	octave 3
	D_ 2
	E_ 2
	rest 2
	octave 2
	C_ 2
	rest 2
	C_ 4
	octave 3
	E_ 2
	D_ 2
	E_ 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	E_ 2
	G_ 2
	octave 3
	E_ 2
	F_ 2
	rest 2
	octave 2
	D_ 2
	rest 2
	D_ 4
	octave 3
	F_ 2
	E_ 2
	F_ 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	E_ 2
	B_ 2
	octave 3
	E_ 2
	G_ 2
	rest 2
	octave 2
	E_ 2
	rest 2
	E_ 4
	octave 3
	G_ 2
	F_ 2
	G_ 2
	octave 2
	C_ 2
	E_ 2
	G_ 2
	B_ 2
	octave 3
	C_ 2
	octave 2
	B_ 2
	octave 3
	C_ 2
	B_ 2
	octave 4
	C_ 8
	rest 4
	rest 4
	notetype 12, 3, 7
	octave 2
	B_ 1
	octave 3
	C_ 1
	rest 2
	D_ 4
	C_ 2
	rest 2
	D_ 4
	octave 2
	B_ 1
	octave 3
	C_ 1
	D_ 4
	C_ 2
	rest 2
	G_ 1
	A_ 5
	octave 2
	B_ 1
	octave 3
	C_ 1
	octave 2
	G_ 1
	rest 1
	G_ 1
	rest 1
	B_ 1
	octave 3
	C_ 1
	octave 2
	G_ 1
	rest 1
	G_ 1
	rest 1
	A# 2
	octave 3
	C_ 2
	octave 2
	B_ 1
	octave 3
	C_ 3
	rest 8
	loopchannel 0, .loop

Music_SafariZoneExtended_Ch3:
	dspeed 6
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 12
.loop
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	safari_drum 17, 2
	safari_drum 17, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 19, 2
	safari_drum 19, 2
	safari_drum 18, 2
	safari_drum 18, 2
	safari_drum 17, 8
	safari_drum 17, 8
	rest 8
	safari_drum 18, 4
	safari_drum 18, 4
	safari_drum 17, 8
	safari_drum 17, 8
	safari_drum 17, 2
	safari_drum 17, 2
	safari_drum 18, 2
	safari_drum 18, 2
	rest 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 2
	safari_drum SFX_SAFARI_SNARE, 2
	safari_drum SFX_SAFARI_KICK, 2
	safari_drum SFX_SAFARI_KICK, 2
	safari_drum SFX_SAFARI_CRASH_SOFT, 8
	rest 8
	rest 8
	rest 8
	safari_drum SFX_SAFARI_CRASH_SOFT, 8
	rest 16
	rest 16
	rest 16
	rest 8
	safari_drum SFX_SAFARI_CRASH, 8
	rest 16
	rest 16
	rest 16
	rest 8
	safari_drum SFX_SAFARI_CRASH_SOFT, 8
	rest 16
	rest 16
	rest 16
	rest 8
	safari_drum SFX_SAFARI_CRASH, 8
	rest 16
	rest 16
	rest 16
	rest 8
	safari_drum SFX_SAFARI_CRASH_SOFT, 8
	rest 16
	rest 16
	rest 16
	rest 8
	safari_drum SFX_SAFARI_CRASH, 8
	rest 16
	rest 16
	rest 16
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_CRASH_SOFT, 8
	rest 16
	safari_drum SFX_SAFARI_CRASH_SOFT, 16
	safari_drum SFX_SAFARI_CRASH, 4
	safari_drum SFX_SAFARI_CRASH_SOFT, 4
	safari_drum SFX_SAFARI_CRASH, 4
	safari_drum SFX_SAFARI_CRASH, 4
	safari_drum SFX_SAFARI_CRASH_SOFT, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 8
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 8
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_KICK, 4
	safari_drum SFX_SAFARI_SNARE, 2
	safari_drum SFX_SAFARI_SNARE, 2
	safari_drum SFX_SAFARI_KICK, 2
	safari_drum SFX_SAFARI_KICK, 2
	safari_drum SFX_SAFARI_CRASH_SOFT, 8
	rest 8
	rest 8
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 16
	rest 8
	safari_drum 14, 8
	loopchannel 0, .loop

PURGE safari_drum
