; Généré par tools/make_reglages.py (ne pas modifier à la main) : la page des options
.define REGLAGES_APART 72 ; d'un petit écran à l'autre, en pixels
.define REGLAGES_SHIFT 4 ; le décalage de l'écran
.define REGLAGES_TITLE $9840 ; où va le titre

reglagesBgPalettes:
	.dw $0000 $398c $5a94 $233f
	.dw $67df $149c $6d86 $0842
	.dw $4f9f $22a7 $75e7 $0862
	.dw $7bff $44a0 $145b $0000
	.dw $7bff $5900 $187d $0000
	.dw $7bff $2260 $037f $48c0
	.dw $7bff $0421 $081b $033f
	.dw $7bff $1058 $031f $0000
reglagesBgPalettesEnd:
reglagesSpritePalettes:
	.dw $0000 $12df $4bdf $0000
	.dw $0000 $356b $5673 $0000
; Le cadre du choix, sur le premier petit écran, sur le premier drapeau : d'or, puis gris
reglagesFrame:
	.db 4
	.db $5a $16 $00 $00
	.db $5a $4a $00 $20
	.db $7e $16 $00 $40
	.db $7e $4a $00 $60
reglagesFrameGrey:
	.db 4
	.db $5a $16 $00 $01
	.db $5a $4a $00 $21
	.db $7e $16 $00 $41
	.db $7e $4a $00 $61
reglagesFlagFrame:
	.db 4
	.db $3c $08 $00 $00
	.db $3c $20 $00 $20
	.db $44 $08 $00 $40
	.db $44 $20 $00 $60
reglagesFlagFrameGrey:
	.db 4
	.db $3c $08 $00 $01
	.db $3c $20 $00 $21
	.db $44 $08 $00 $41
	.db $44 $20 $00 $61
