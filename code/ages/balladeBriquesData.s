; Généré par tools/make_briques.py (ne pas modifier à la main) : le casse-pierres des Gorons
.define BRIQUES_STONES $40
.define BRIQUES_CHANCE $67
.define BRIQUES_NO_CHANCE $14
.define BRIQUES_LEVELS 3

; Le nombre de pierres de chaque tableau
briquesCounts:
	.db 24 24 32

; Quatre rangées de huit briques : 4 x la pierre du haut + celle du bas
briquesLevels:
	; tableau 1
	.db $0 $0 $0 $0 $0 $0 $0 $0
	.db $5 $5 $7 $5 $5 $7 $5 $5
	.db $4 $4 $4 $4 $4 $4 $4 $4
	.db $0 $0 $0 $0 $0 $0 $0 $0
	; tableau 2
	.db $0 $0 $0 $2 $2 $0 $0 $0
	.db $0 $2 $9 $5 $5 $9 $2 $0
	.db $0 $8 $6 $d $d $6 $8 $0
	.db $0 $0 $0 $8 $8 $0 $0 $0
	; tableau 3
	.db $0 $2 $2 $0 $0 $2 $2 $0
	.db $a $5 $7 $9 $9 $7 $5 $a
	.db $0 $8 $6 $5 $5 $6 $8 $0
	.db $0 $0 $0 $8 $8 $0 $0 $0

; Les vitesses (x puis y, 8.8), pour les huit parts de la poutre
briquesSpeeds:
	.dw $fede $ff44 $ff22 $fef7 $ff73 $fec4 $ffd0 $feaa $0030 $feaa $008d $fec4 $00de $fef7 $0122 $ff44
	.dw $fea8 $ff21 $fef9 $fec6 $ff59 $fe8a $ffc7 $fe6a $0039 $fe6a $00a7 $fe8a $0107 $fec6 $0158 $ff21
	.dw $fe73 $fefe $fed0 $fe95 $ff3f $fe4f $ffbe $fe2b $0042 $fe2b $00c1 $fe4f $0130 $fe95 $018d $fefe
	.dw $fe3d $fedb $fea6 $fe64 $ff25 $fe15 $ffb5 $fdec $004b $fdec $00db $fe15 $015a $fe64 $01c3 $fedb
