; Généré par tools/make_image_merci.py (ne pas modifier à la main) : les couleurs, les sprites et ce qui
; bouge dans l'image du second générique (inclus par code/ages/cutscenes/generique.s : drawMerci)
.define IMAGE_MERCI_SPRITE_BLOCKS 16 ; les tuiles des sprites (blocs de 16 octets)
.define IMAGE_MERCI_LETTER_BLOCKS 60 ; celles des mots, dans l'autre banque
.define IMAGE_MERCI_SIGN 6 ; la signature s'écrit en tant de fois

; Les 8 palettes du décor, puis celles des sprites (la couleur 0 : transparente)
imageMerciPalettes:
	.dw $1c22 $4b1f $22ff $268c
	.dw $1c22 $4b1f $15ff $2db7
	.dw $1c22 $590c $5db5 $539f
	.dw $1c22 $4b1f $22ff $28fa
	.dw $1c22 $4b1f $268c $2db7
	.dw $1c22 $4b1f $3571 $75c9
	.dw $1c22 $4b1f $3571 $2db7
	.dw $1c22 $4b1f $3571 $22ff
	.dw $0000 $0d3b $1a9f $53bf
	.dw $0000 $0c21 $7e49 $77ff
	.dw $0000 $0c21 $11ff $4f5f
	.dw $0000 $0c21 $24bd $77ff
	.dw $0000 $0c21 $4d7f $733f
	.dw $0000 $0c21 $271f $5bdf
	.dw $0000 $0c21 $7e69 $7fda
	.dw $0000 $0c21 $3f29 $6bfa
imageMerciPalettesEnd:

imageMerci_ballon:
	.db 1
	.db $10 $08 $00 $01

imageMerci_coeur:
	.db 1
	.db $10 $08 $02 $03

imageMerci_burst00:
	.db 4
	.db $00 $00 $04 $04
	.db $00 $08 $04 $24
	.db $10 $00 $04 $44
	.db $10 $08 $04 $64

imageMerci_burst10:
	.db 4
	.db $00 $00 $04 $05
	.db $00 $08 $04 $25
	.db $10 $00 $04 $45
	.db $10 $08 $04 $65

imageMerci_burst20:
	.db 4
	.db $00 $00 $04 $06
	.db $00 $08 $04 $26
	.db $10 $00 $04 $46
	.db $10 $08 $04 $66

imageMerci_burst01:
	.db 4
	.db $00 $00 $06 $04
	.db $00 $08 $06 $24
	.db $10 $00 $06 $44
	.db $10 $08 $06 $64

imageMerci_burst11:
	.db 4
	.db $00 $00 $06 $05
	.db $00 $08 $06 $25
	.db $10 $00 $06 $45
	.db $10 $08 $06 $65

imageMerci_burst21:
	.db 4
	.db $00 $00 $06 $06
	.db $00 $08 $06 $26
	.db $10 $00 $06 $46
	.db $10 $08 $06 $66

imageMerci_burst02:
	.db 8
	.db $00 $f8 $08 $04
	.db $00 $00 $0a $04
	.db $00 $08 $0a $24
	.db $00 $10 $08 $24
	.db $10 $f8 $08 $44
	.db $10 $00 $0a $44
	.db $10 $08 $0a $64
	.db $10 $10 $08 $64

imageMerci_burst12:
	.db 8
	.db $00 $f8 $08 $05
	.db $00 $00 $0a $05
	.db $00 $08 $0a $25
	.db $00 $10 $08 $25
	.db $10 $f8 $08 $45
	.db $10 $00 $0a $45
	.db $10 $08 $0a $65
	.db $10 $10 $08 $65

imageMerci_burst22:
	.db 8
	.db $00 $f8 $08 $06
	.db $00 $00 $0a $06
	.db $00 $08 $0a $26
	.db $00 $10 $08 $26
	.db $10 $f8 $08 $46
	.db $10 $00 $0a $46
	.db $10 $08 $0a $66
	.db $10 $10 $08 $66

imageMerci_burst03:
	.db 8
	.db $00 $f8 $0c $04
	.db $00 $00 $0e $04
	.db $00 $08 $0e $24
	.db $00 $10 $0c $24
	.db $10 $f8 $0c $44
	.db $10 $00 $0e $44
	.db $10 $08 $0e $64
	.db $10 $10 $0c $64

imageMerci_burst13:
	.db 8
	.db $00 $f8 $0c $05
	.db $00 $00 $0e $05
	.db $00 $08 $0e $25
	.db $00 $10 $0c $25
	.db $10 $f8 $0c $45
	.db $10 $00 $0e $45
	.db $10 $08 $0e $65
	.db $10 $10 $0c $65

imageMerci_burst23:
	.db 8
	.db $00 $f8 $0c $06
	.db $00 $00 $0e $06
	.db $00 $08 $0e $26
	.db $00 $10 $0c $26
	.db $10 $f8 $0c $46
	.db $10 $00 $0e $46
	.db $10 $08 $0e $66
	.db $10 $10 $0c $66

imageMerci_finEn:
	.db 12
	.db $0e $3f $0c $0d
	.db $0e $47 $0e $0d
	.db $0e $4f $10 $0d
	.db $0e $57 $12 $0d
	.db $0e $5f $14 $0d
	.db $0e $67 $16 $0d
	.db $0e $6f $18 $0d
	.db $1e $45 $1a $0b
	.db $1e $4d $1c $0b
	.db $1e $55 $1e $0b
	.db $1e $5d $20 $0b
	.db $1e $65 $22 $0b

imageMerci_merciEn:
	.db 12
	.db $93 $65 $24 $0b
	.db $93 $6d $26 $0b
	.db $93 $8d $28 $0b
	.db $93 $9d $2a $0b
	.db $a3 $65 $2c $0b
	.db $a3 $6d $2e $0b
	.db $a3 $75 $30 $0b
	.db $a3 $7d $32 $0b
	.db $a3 $85 $34 $0b
	.db $a3 $8d $36 $0b
	.db $a3 $95 $38 $0b
	.db $a3 $9d $3a $0b

imageMerci_finFr:
	.db 8
	.db $0e $4d $0c $0d
	.db $0e $55 $0e $0d
	.db $0e $5d $10 $0d
	.db $1e $45 $12 $0b
	.db $1e $4d $14 $0b
	.db $1e $55 $16 $0b
	.db $1e $5d $18 $0b
	.db $1e $65 $1a $0b

imageMerci_merciFr:
	.db 11
	.db $93 $73 $1c $0b
	.db $93 $7b $1c $2b
	.db $93 $9b $1e $0b
	.db $93 $a3 $1e $2b
	.db $a3 $73 $20 $0b
	.db $a3 $7b $20 $2b
	.db $a3 $83 $22 $0b
	.db $a3 $8b $24 $0b
	.db $a3 $93 $26 $0b
	.db $a3 $9b $28 $0b
	.db $a3 $a3 $2a $0b

imageMerci_finPt:
	.db 8
	.db $0e $4d $0c $0d
	.db $0e $55 $0e $0d
	.db $0e $5d $10 $0d
	.db $1e $45 $12 $0b
	.db $1e $4d $14 $0b
	.db $1e $55 $16 $0b
	.db $1e $5d $18 $0b
	.db $1e $65 $1a $0b

imageMerci_merciPt:
	.db 13
	.db $93 $73 $1c $0b
	.db $93 $7b $1c $0b
	.db $93 $83 $1e $0b
	.db $93 $8b $1e $2b
	.db $93 $9b $1e $0b
	.db $93 $a3 $1e $2b
	.db $a3 $73 $20 $0b
	.db $a3 $7b $22 $0b
	.db $a3 $83 $24 $0b
	.db $a3 $8b $26 $0b
	.db $a3 $93 $28 $0b
	.db $a3 $9b $2a $0b
	.db $a3 $a3 $2c $0b

imageMerci_finDe:
	.db 9
	.db $0e $48 $0c $0d
	.db $0e $50 $0e $0d
	.db $0e $58 $10 $0d
	.db $0e $60 $12 $0d
	.db $1e $46 $14 $0b
	.db $1e $4e $16 $0b
	.db $1e $56 $18 $0b
	.db $1e $5e $1a $0b
	.db $1e $66 $1c $0b

imageMerci_merciDe:
	.db 12
	.db $93 $6f $1e $0b
	.db $93 $77 $20 $0b
	.db $93 $87 $22 $0b
	.db $93 $8f $22 $2b
	.db $93 $9f $24 $0b
	.db $a3 $6f $26 $0b
	.db $a3 $77 $28 $0b
	.db $a3 $7f $2a $0b
	.db $a3 $87 $2c $0b
	.db $a3 $8f $2e $0b
	.db $a3 $97 $30 $0b
	.db $a3 $9f $32 $0b

imageMerci_finEs:
	.db 8
	.db $0e $4c $0c $0d
	.db $0e $54 $0e $0d
	.db $0e $5c $10 $0d
	.db $1e $45 $12 $0b
	.db $1e $4d $14 $0b
	.db $1e $55 $16 $0b
	.db $1e $5d $18 $0b
	.db $1e $65 $1a $0b

imageMerci_merciEs:
	.db 13
	.db $93 $63 $1c $0b
	.db $93 $6b $1e $0b
	.db $93 $9b $20 $0b
	.db $93 $a3 $20 $2b
	.db $a3 $63 $22 $0b
	.db $a3 $6b $24 $0b
	.db $a3 $73 $26 $0b
	.db $a3 $7b $28 $0b
	.db $a3 $83 $2a $0b
	.db $a3 $8b $2c $0b
	.db $a3 $93 $2e $0b
	.db $a3 $9b $30 $0b
	.db $a3 $a3 $32 $0b

imageMerci_signe1:
	.db 1
	.db $b3 $79 $00 $0b

imageMerci_signe2:
	.db 2
	.db $b3 $79 $00 $0b
	.db $b3 $81 $02 $0b

imageMerci_signe3:
	.db 3
	.db $b3 $79 $00 $0b
	.db $b3 $81 $02 $0b
	.db $b3 $89 $04 $0b

imageMerci_signe4:
	.db 4
	.db $b3 $79 $00 $0b
	.db $b3 $81 $02 $0b
	.db $b3 $89 $04 $0b
	.db $b3 $91 $06 $0b

imageMerci_signe5:
	.db 5
	.db $b3 $79 $00 $0b
	.db $b3 $81 $02 $0b
	.db $b3 $89 $04 $0b
	.db $b3 $91 $06 $0b
	.db $b3 $99 $08 $0b

imageMerci_signe6:
	.db 6
	.db $b3 $79 $00 $0b
	.db $b3 $81 $02 $0b
	.db $b3 $89 $04 $0b
	.db $b3 $91 $06 $0b
	.db $b3 $99 $08 $0b
	.db $b3 $a1 $0a $0b

; Ce qui bouge : le dessin, le chemin, sa longueur (en images)
imageMerciMoves:
	.dw imageMerci_ballon, imageMerciPath_ballon, 250
	.dw imageMerci_coeur, imageMerciPath_coeur, 240
	.dw $0000

imageMerciSigns:
	.dw imageMerci_signe1, imageMerci_signe2, imageMerci_signe3, imageMerci_signe4, imageMerci_signe5, imageMerci_signe6

imageMerciPath_ballon: ; y, x
	.db $25 $0f $22 $10 $20 $11 $1e $11 $1c $12 $1a $13 $18 $14 $17 $15 $16 $15 $15 $16 $15 $17 $14 $18 $14 $19 $14 $19 $14 $1a $15 $1b
	.db $16 $1c $17 $1d $18 $1d $19 $1e $1b $1f $1d $20 $1f $21 $22 $21 $24 $22 $27 $23 $24 $24 $22 $25 $1f $25 $1d $26 $1b $27 $1a $28
	.db $18 $28 $17 $29 $16 $2a $16 $2b $15 $2b $15 $2c $15 $2d $15 $2e $16 $2e $16 $2f $17 $30 $18 $31 $1a $31 $1b $32 $1d $33 $1f $34
	.db $22 $34 $24 $35 $27 $36 $24 $38 $22 $39 $1f $3b $1d $3d $1b $3e $19 $40 $18 $42 $17 $43 $16 $45 $15 $47 $14 $48 $14 $4a $14 $4c
	.db $14 $4e $15 $4f $15 $51 $16 $53 $17 $54 $18 $56 $1a $58 $1c $59 $1e $5b $20 $5d $22 $5e $25 $60 $22 $61 $20 $62 $1e $63 $1c $64
	.db $1a $64 $18 $65 $17 $66 $16 $67 $15 $68 $15 $69 $14 $6a $14 $6b $14 $6b $14 $6c $15 $6d $16 $6e $17 $6f $18 $70 $19 $71 $1b $72
	.db $1d $72 $1f $73 $22 $74 $24 $75 $27 $76 $24 $77 $22 $78 $20 $78 $1e $79 $1c $7a $1b $7b $1a $7b $19 $7c $18 $7d $17 $7e $17 $7e
	.db $17 $7f $17 $80 $17 $81 $18 $81 $19 $82 $1a $83 $1b $84 $1d $84 $1f $85 $21 $86 $23 $87 $25 $87 $28 $88 $2b $89 $28 $88 $25 $87
	.db $23 $87 $21 $86 $1f $85 $1d $84 $1b $84 $1a $83 $19 $82 $18 $81 $17 $81 $17 $80 $17 $7f $17 $7e $17 $7e $18 $7d $19 $7c $1a $7b
	.db $1b $7b $1c $7a $1e $79 $20 $78 $22 $78 $24 $77 $27 $76 $24 $75 $22 $74 $1f $73 $1d $72 $1b $72 $19 $71 $18 $70 $17 $6f $16 $6e
	.db $15 $6d $14 $6c $14 $6b $14 $6b $14 $6a $15 $69 $15 $68 $16 $67 $17 $66 $18 $65 $1a $64 $1c $64 $1e $63 $20 $62 $22 $61 $25 $60
	.db $22 $5e $20 $5d $1e $5b $1c $59 $1a $58 $18 $56 $17 $54 $16 $53 $15 $51 $15 $4f $14 $4e $14 $4c $14 $4a $14 $48 $15 $47 $16 $45
	.db $17 $43 $18 $42 $19 $40 $1b $3e $1d $3d $1f $3b $22 $39 $24 $38 $27 $36 $24 $35 $22 $34 $1f $34 $1d $33 $1b $32 $1a $31 $18 $31
	.db $17 $30 $16 $2f $16 $2e $15 $2e $15 $2d $15 $2c $15 $2b $16 $2b $16 $2a $17 $29 $18 $28 $1a $28 $1b $27 $1d $26 $1f $25 $22 $25
	.db $24 $24 $27 $23 $24 $22 $22 $21 $1f $21 $1d $20 $1b $1f $19 $1e $18 $1d $17 $1d $16 $1c $15 $1b $14 $1a $14 $19 $14 $19 $14 $18
	.db $15 $17 $15 $16 $16 $15 $17 $15 $18 $14 $1a $13 $1c $12 $1e $11 $20 $11 $22 $10

imageMerciPath_coeur: ; y, x
	.db $60 $2f $60 $2f $60 $2f $5f $2f $5f $2f $5f $2f $5e $2f $5e $2f $5e $2f $5e $2f $5e $30 $5d $30 $5d $30 $5d $30 $5c $30 $5c $30
	.db $5c $30 $5c $30 $5c $30 $5b $30 $5b $31 $5b $31 $5a $31 $5a $31 $5a $31 $5a $31 $5a $31 $59 $31 $59 $31 $59 $31 $58 $30 $58 $30
	.db $58 $30 $58 $30 $58 $30 $57 $30 $57 $30 $57 $30 $56 $30 $56 $30 $56 $2f $56 $2f $56 $2f $55 $2f $55 $2f $55 $2f $54 $2f $54 $2f
	.db $54 $2f $54 $2f $54 $30 $53 $30 $53 $30 $53 $30 $52 $30 $52 $30 $52 $30 $52 $30 $52 $30 $51 $30 $51 $31 $51 $31 $50 $31 $50 $31
	.db $50 $31 $50 $31 $50 $31 $4f $31 $4f $31 $4f $31 $4e $30 $4e $30 $4e $30 $4e $30 $4e $30 $4d $30 $4d $30 $4d $30 $4c $30 $4c $30
	.db $4c $2f $4c $2f $4c $2f $4b $2f $4b $2f $4b $2f $4a $2f $4a $2f $4a $2f $4a $2f $4a $30 $49 $30 $49 $30 $49 $30 $48 $30 $48 $30
	.db $48 $30 $48 $30 $48 $30 $47 $30 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00
	.db $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00 $a0 $00

; Les feux d'artifice, un toutes les 64 images : y, x, puis ses quatre moments
imageMerciBursts:
	.db $14 $70
	.dw imageMerci_burst00 imageMerci_burst01 imageMerci_burst02 imageMerci_burst03
	.db $12 $4c
	.dw imageMerci_burst10 imageMerci_burst11 imageMerci_burst12 imageMerci_burst13
	.db $18 $64
	.dw imageMerci_burst20 imageMerci_burst21 imageMerci_burst22 imageMerci_burst23
	.db $10 $3c
	.dw imageMerci_burst00 imageMerci_burst01 imageMerci_burst02 imageMerci_burst03
	.db $16 $76
	.dw imageMerci_burst10 imageMerci_burst11 imageMerci_burst12 imageMerci_burst13
	.db $14 $54
	.dw imageMerci_burst20 imageMerci_burst21 imageMerci_burst22 imageMerci_burst23
	.db $12 $1e
	.dw imageMerci_burst00 imageMerci_burst01 imageMerci_burst02 imageMerci_burst03
	.db $18 $6e
	.dw imageMerci_burst10 imageMerci_burst11 imageMerci_burst12 imageMerci_burst13
