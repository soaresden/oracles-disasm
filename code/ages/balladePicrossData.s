; Généré par tools/make_picross.py (ne pas modifier à la main) : les picross de Zelda
.define PICROSS_COUNT 20
.define PICROSS_TILE_BLOCKS 39
.define PICROSS_BLANK $80
.define PICROSS_CELL $81 ; + 4 * (0 vide, 1 noircie, 2 une croix) + les traits forts
.define PICROSS_SOLID $8d ; les quatre couleurs du sprite
.define PICROSS_NUMBER $91
.define PICROSS_SLASH $a6
.define PICROSS_HEARTS_ADDRESS $8400
.define PICROSS_HEART_BLOCKS 10
.define ALBUM_NEXT 20 ; le carnet : après les noms, ce qui est écrit sous la prochaine grille
.define ALBUM_LOCKED 21 ; ... sous une grille fermée
.define ALBUM_TITLE 22 ; ... le titre
.define ALBUM_HELP 23 ; ... les boutons
.define ALBUM_TITLE_TILE $80 ; sa 1re tuile ; sa banque et sa palette ; où la copier (+ la banque)
.define ALBUM_TITLE_FLAGS $00
.define ALBUM_TITLE_ADDRESS $8800
.define ALBUM_NAME_TILE $a8 ; sa 1re tuile ; sa banque et sa palette ; où la copier (+ la banque)
.define ALBUM_NAME_FLAGS $01
.define ALBUM_NAME_ADDRESS $8a80
.define ALBUM_HELP_TILE $30 ; sa 1re tuile ; sa banque et sa palette ; où la copier (+ la banque)
.define ALBUM_HELP_FLAGS $08
.define ALBUM_HELP_ADDRESS $9301
.define ALBUM_CARD $80 ; (banque 1) le milieu des cartes, six tuiles chacune
.define ALBUM_SIDE $00 ; ... leurs côtés, trois tuiles chacun
.define ALBUM_LOCKED_FLAGS $09 ; la banque et la palette des cartes fermées, de la prochaine
.define ALBUM_NEXT_FLAGS $0e

; (de la 1 à la 4) les chiffres, ceux d'une ligne juste, les mêmes sur la ligne du curseur ; les autres : tools/make_lecon.py
picrossBgPalettes:
	.dw $7f7c $30a6 $30a6 $30a6
	.dw $7f7c $6eb6 $6eb6 $6eb6
	.dw $3f9f $30a6 $30a6 $30a6
	.dw $3f9f $26db $26db $26db
picrossSpritePalette:
	.dw $0000 $14bf $7fff $30a6
picrossHeartPalette:
	.dw $0000 $7fff $189c $1c43
picrossCursorSprites:
	.db 2
	.db $0f $07 $00 $00
	.db $0f $0f $02 $00
picrossHeartSprite:
	.db 1
	.db $10 $08 $40 $03
picrossHeartLostSprite:
	.db 1
	.db $10 $08 $42 $03
picrossAngerSprite:
	.db 1
	.db $10 $08 $44 $03
albumCursorSprites0:
	.db 4
	.db $10 $08 $46 $00
	.db $10 $20 $46 $20
	.db $18 $08 $46 $40
	.db $18 $20 $46 $60
albumCursorSprites1:
	.db 4
	.db $0f $07 $46 $00
	.db $0f $21 $46 $20
	.db $19 $07 $46 $40
	.db $19 $21 $46 $60
albumPencilSprite:
	.db 1
	.db $1c $1d $48 $03

albumPalettes:
	.dw $452f $235f $6a99 $77ff
	.dw $77ff $7b9d $6233 $30a6
	.dw $77ff $0000 $143f $475f
	.dw $77ff $0000 $05ff $475f
	.dw $77ff $0000 $22a2 $475f
	.dw $77ff $0000 $7e03 $475f
	.dw $77ff $0000 $133f $535f
	.dw $77ff $6525 $1cdd $7fff
albumColors: ; la banque et la palette du sprite de chaque grille
	.db $0a $0a $0d $0b $0b $0c $0b $0c $0a $0b $0b $0b $0d $0d $0b $0f $0c $0a $0b $0e
picrossKept: ; où chaque grille commencée est gardée
	.dw w5BalladePicrossKept+0 w5BalladePicrossKept+21 w5BalladePicrossKept+54 w5BalladePicrossKept+82 w5BalladePicrossKept+118 w5BalladePicrossKept+167 w5BalladePicrossKept+202 w5BalladePicrossKept+233 w5BalladePicrossKept+285 w5BalladePicrossKept+337 w5BalladePicrossKept+393 w5BalladePicrossKept+445 w5BalladePicrossKept+483 w5BalladePicrossKept+528 w5BalladePicrossKept+577 w5BalladePicrossKept+629 w5BalladePicrossKept+681 w5BalladePicrossKept+726 w5BalladePicrossKept+765 w5BalladePicrossKept+817

picrossLevels:
	.dw picross1
	.dw picross2
	.dw picross3
	.dw picross4
	.dw picross5
	.dw picross6
	.dw picross7
	.dw picross8
	.dw picross9
	.dw picross10
	.dw picross11
	.dw picross12
	.dw picross13
	.dw picross14
	.dw picross15
	.dw picross16
	.dw picross17
	.dw picross18
	.dw picross19
	.dw picross20
	.dw picrossLesson_level ; la leçon (tools/make_lecon.py)

; Largeur, hauteur, la place de la grille (x, y), les chiffres par rangée, par colonne ; la solution
; (un mot par rangée, la case de gauche dans le bit 0) ; les couleurs du sprite ; les chiffres des
; rangées, des colonnes ; le sprite, 16 x 16

picross1: ; Le cerf-volant (8 x 9, 1 passages)
	.db 8 9 7 5 2 2
	.dw $0008 $002c $006e $00ef $0000 $00ef $006e $002c $0008 $0000 $0000 $0000 $0000 $0000 $0000
	.dw $77ff $0000 $143f $475f
	.db $80 $92
	.db $93 $92
	.db $94 $93
	.db $95 $94
	.db $80 $91
	.db $95 $94
	.db $94 $93
	.db $93 $92
	.db $80 $92
	.db $92 $93 $94 $95 $80 $94 $93 $92
	.db $92 $93 $94 $95 $91 $94 $93 $92
	.db $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8f $8f $90 $8f $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $90 $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $90 $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $90 $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $90 $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8f $8f $90 $8f $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8e $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8e $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8e $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $8e $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d

picross2: ; Un cœur (12 x 10, 3 passages)
	.db 12 10 5 5 2 2
	.dw $039c $07fe $0ff7 $0ffb $0fff $07fe $03fc $01f8 $00f0 $0060 $0000 $0000 $0000 $0000 $0000
	.dw $77ff $0000 $143f $475f
	.db $94 $94
	.db $80 $9b
	.db $94 $99
	.db $93 $9a
	.db $80 $9d
	.db $80 $9b
	.db $80 $99
	.db $80 $97
	.db $80 $95
	.db $80 $93
	.db $80 $80 $94 $93 $80 $80 $80 $80 $80 $80 $80 $80
	.db $94 $96 $94 $96 $9a $9a $9a $9a $99 $98 $96 $94
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8e $8d $8d $8e $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8e $8e $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8e $8f $8f $90 $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8f $90 $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8f $8f $8f $8f $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross3: ; Un fantôme (10 x 10, 2 passages)
	.db 10 10 7 5 4 2
	.dw $00fc $01fe $0333 $0333 $03ff $03cf $03ff $03ff $03ff $036d $0000 $0000 $0000 $0000 $0000
	.dw $77ff $0000 $6680 $7fd6
	.db $80 $80 $80 $97
	.db $80 $80 $80 $99
	.db $80 $93 $93 $93
	.db $80 $93 $93 $93
	.db $80 $80 $80 $9b
	.db $80 $80 $95 $95
	.db $80 $80 $80 $9b
	.db $80 $80 $80 $9b
	.db $80 $80 $80 $9b
	.db $92 $93 $93 $93
	.db $80 $80 $93 $93 $96 $96 $93 $93 $80 $80
	.db $99 $99 $97 $97 $94 $95 $97 $96 $9a $99
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $90 $90 $90 $90 $90 $90 $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8e $90 $90 $8e $8e $90 $90 $8e $8e $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $90 $8e $8e $90 $90 $8e $8e $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $90 $90 $90 $8e $8e $90 $90 $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e $8d $8d
	.db $8d $8d $8e $8e $8d $8e $8e $8d $8e $8e $8d $8e $8e $8e $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross4: ; Le sablier (10 x 13, 2 passages)
	.db 10 13 5 4 1 4
	.dw $03ff $0000 $01fe $01fe $00fc $0078 $0030 $0078 $00fc $01fe $01fe $0000 $03ff $0000 $0000
	.dw $77ff $0000 $05ff $475f
	.db $9b
	.db $91
	.db $99
	.db $99
	.db $97
	.db $95
	.db $93
	.db $95
	.db $97
	.db $99
	.db $99
	.db $91
	.db $9b
	.db $80 $92 $92 $92 $80 $80 $92 $92 $92 $80
	.db $80 $93 $94 $95 $92 $92 $95 $94 $93 $80
	.db $92 $93 $94 $95 $9a $9a $95 $94 $93 $92
	.db $92 $92 $92 $92 $92 $92 $92 $92 $92 $92
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $90 $8f $8f $8f $8f $8f $8f $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8e $90 $8f $8f $8f $8f $90 $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $90 $8f $8f $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $90 $90 $8f $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $90 $90 $90 $8f $90 $90 $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $90 $90 $8f $8f $8f $8f $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d

picross5: ; Le grelot (14 x 13, 2 passages)
	.db 14 13 3 4 1 4
	.dw $00c0 $0000 $03f0 $07f8 $07f8 $07f8 $0ffc $0ffc $1ffe $0000 $3fff $0000 $00c0 $0000 $0000
	.dw $77ff $0000 $05ff $475f
	.db $93
	.db $91
	.db $97
	.db $99
	.db $99
	.db $99
	.db $9b
	.db $9b
	.db $9d
	.db $91
	.db $9f
	.db $91
	.db $93
	.db $80 $80 $80 $80 $80 $80 $92 $92 $80 $80 $80 $80 $80 $80
	.db $80 $80 $80 $80 $80 $80 $98 $98 $80 $80 $80 $80 $80 $80
	.db $80 $92 $94 $97 $98 $98 $92 $92 $98 $98 $97 $94 $92 $80
	.db $92 $92 $92 $92 $92 $92 $92 $92 $92 $92 $92 $92 $92 $92
	.db $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $8f $8f $90 $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $90 $8e $8d $8d $8d
	.db $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8f $90 $8e $8d $8d
	.db $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8f $90 $8e $8d $8d
	.db $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $90 $8e $8d
	.db $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d
	.db $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e
	.db $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross6: ; Un rubis (9 x 14, 2 passages)
	.db 9 14 8 3 5 3
	.dw $0038 $007c $00fe $00ee $0155 $01bb $01bb $01bb $01bb $0155 $00ee $00fe $007c $0038 $0000
	.dw $77ff $4bf7 $22a2 $0000
	.db $80 $80 $80 $80 $94
	.db $80 $80 $80 $80 $96
	.db $80 $80 $80 $80 $98
	.db $80 $80 $80 $94 $94
	.db $92 $92 $92 $92 $92
	.db $80 $80 $93 $94 $93
	.db $80 $80 $93 $94 $93
	.db $80 $80 $93 $94 $93
	.db $80 $80 $93 $94 $93
	.db $92 $92 $92 $92 $92
	.db $80 $80 $80 $94 $94
	.db $80 $80 $80 $80 $98
	.db $80 $80 $80 $80 $96
	.db $80 $80 $80 $80 $94
	.db $80 $93 $80 $95 $94 $95 $80 $93 $80
	.db $80 $95 $95 $95 $97 $95 $95 $95 $80
	.db $97 $93 $95 $95 $94 $95 $95 $93 $97
	.db $8d $8d $8d $8d $8d $8d $8d $90 $90 $90 $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $90 $8e $8e $8e $90 $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $90 $8e $8e $8e $8e $8e $90 $8d $8d $8d $8d
	.db $8d $8d $8d $8d $90 $8e $8e $8e $8e $8e $8e $8e $90 $8d $8d $8d
	.db $8d $8d $8d $90 $90 $8e $8e $8e $90 $8e $8e $8e $90 $90 $8d $8d
	.db $8d $8d $8d $90 $8e $90 $8e $90 $8f $90 $8e $90 $8f $90 $8d $8d
	.db $8d $8d $8d $90 $8e $8e $90 $8f $8f $8f $90 $8f $8f $90 $8d $8d
	.db $8d $8d $8d $90 $8e $8e $90 $8f $8f $8f $90 $8f $8f $90 $8d $8d
	.db $8d $8d $8d $90 $8e $8e $90 $8f $8f $8f $90 $8f $8f $90 $8d $8d
	.db $8d $8d $8d $90 $8e $8e $90 $8f $8f $8f $90 $8f $8f $90 $8d $8d
	.db $8d $8d $8d $90 $8e $90 $8f $90 $8f $90 $8f $90 $8f $90 $8d $8d
	.db $8d $8d $8d $90 $90 $8f $8f $8f $90 $8f $8f $8f $90 $90 $8d $8d
	.db $8d $8d $8d $8d $90 $8f $8f $8f $8f $8f $8f $8e $90 $8d $8d $8d
	.db $8d $8d $8d $8d $8d $90 $8f $8f $8f $8f $8e $90 $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $90 $8f $8e $8e $90 $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $90 $90 $90 $8d $8d $8d $8d $8d $8d

picross7: ; L'épée de Marine (8 x 14, 4 passages)
	.db 8 14 7 3 2 2
	.dw $0018 $0024 $0024 $0024 $0024 $0024 $0024 $0024 $00e7 $00ff $00ff $003c $003c $0018 $0000
	.dw $77ff $0000 $05ff $475f
	.db $80 $93
	.db $92 $92
	.db $92 $92
	.db $92 $92
	.db $92 $92
	.db $92 $92
	.db $92 $92
	.db $92 $92
	.db $94 $94
	.db $80 $99
	.db $80 $99
	.db $80 $95
	.db $80 $95
	.db $80 $93
	.db $80 $80 $80 $92 $92 $80 $80 $80
	.db $94 $94 $9d $96 $96 $9d $94 $94
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8e $90 $90 $8e $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8e $8f $8f $8e $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross8: ; Un Arbre-Passage (14 x 14, 2 passages)
	.db 14 14 4 3 2 2
	.dw $07f8 $1ffe $3fff $3fff $3fff $3fff $1ffe $0738 $00c0 $01e0 $0120 $0120 $0330 $0738 $0000
	.dw $77ff $0000 $22a2 $475f
	.db $80 $99
	.db $80 $9d
	.db $80 $9f
	.db $80 $9f
	.db $80 $9f
	.db $80 $9f
	.db $80 $9d
	.db $94 $94
	.db $80 $93
	.db $80 $95
	.db $92 $92
	.db $92 $92
	.db $93 $93
	.db $94 $94
	.db $80 $80 $80 $99 $99 $99 $98 $98 $99 $99 $99 $80 $80 $80
	.db $95 $97 $97 $92 $93 $96 $93 $93 $96 $93 $92 $97 $97 $95
	.db $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8e $8e $8f $8f $8f $8f $8f $8f $90 $8f $8e $8e $8d $8d
	.db $8d $8e $8f $8f $90 $90 $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d
	.db $8e $8f $8f $90 $8f $8f $8f $8f $8f $8f $90 $90 $8f $8f $8f $8e
	.db $8e $8f $8f $8f $8f $8f $8f $90 $8f $8f $8f $8f $8f $8f $8f $8e
	.db $8e $8f $90 $8f $8f $8f $8f $8f $8f $8f $8f $8f $90 $8f $8f $8e
	.db $8e $8f $8f $8f $8f $8f $90 $8f $8f $8f $8f $8f $8f $8f $8f $8e
	.db $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $90 $8f $8f $8f $8e $8d
	.db $8d $8d $8e $8e $8f $8f $8f $8e $8e $8f $8f $8f $8e $8e $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8e $90 $90 $8e $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $90 $90 $90 $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $90 $8e $8e $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $90 $8e $8e $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $90 $90 $8e $8e $90 $90 $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $90 $90 $90 $8e $8e $90 $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d

picross9: ; Le wagonnet (15 x 13, 2 passages)
	.db 15 13 4 4 4 4
	.dw $3ffc $7ffe $7fff $7fff $6003 $7fff $3222 $11e6 $1806 $1ffe $0ffc $0a14 $0618 $0000 $0000
	.dw $77ff $1adf $001b $0000
	.db $80 $80 $80 $9d
	.db $80 $80 $80 $9f
	.db $80 $80 $80 $a0
	.db $80 $80 $80 $a0
	.db $80 $80 $93 $93
	.db $80 $80 $80 $a0
	.db $92 $92 $92 $93
	.db $80 $93 $95 $92
	.db $80 $80 $93 $93
	.db $80 $80 $80 $9d
	.db $80 $80 $80 $9b
	.db $92 $92 $92 $92
	.db $80 $80 $93 $93
	.db $80 $80 $80 $95 $80 $80 $95 $95 $95 $80 $95 $80 $80 $80 $80
	.db $80 $80 $95 $92 $95 $95 $92 $92 $92 $95 $92 $95 $80 $80 $80
	.db $80 $80 $92 $93 $92 $94 $92 $92 $92 $93 $93 $92 $95 $80 $80
	.db $95 $9a $96 $92 $95 $93 $93 $93 $93 $95 $92 $95 $96 $98 $96
	.db $8d $8d $8d $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8d
	.db $8d $8d $90 $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $90 $90
	.db $8d $90 $8f $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8f $90
	.db $8d $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90
	.db $8d $90 $8f $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8f $90
	.db $8d $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90
	.db $8d $8d $90 $8e $8e $8e $90 $8e $8e $8e $90 $8e $8e $8f $90 $8d
	.db $8d $8d $90 $8f $8e $8e $90 $90 $90 $90 $8e $8e $8e $90 $8d $8d
	.db $8d $8d $90 $8f $8e $8e $8e $8e $8e $8e $8e $8e $8f $90 $8d $8d
	.db $8d $8d $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8d $8d
	.db $8d $8d $8d $90 $8f $90 $90 $90 $90 $90 $90 $8f $90 $8d $8d $8d
	.db $8d $8d $8d $90 $8e $90 $8d $8d $8d $8d $90 $8e $90 $8d $8d $8d
	.db $8d $8d $8d $8d $90 $90 $8d $8d $8d $8d $90 $90 $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross10: ; Le téléphone (14 x 15, 2 passages)
	.db 14 15 4 3 3 3
	.dw $1ffe $3fff $3c0f $19e6 $03f0 $07f8 $0ffc $0ffc $0ffc $0ffc $0120 $0120 $0120 $0618 $07f8
	.dw $77ff $0000 $05ff $475f
	.db $80 $80 $9d
	.db $80 $80 $9f
	.db $80 $95 $95
	.db $93 $95 $93
	.db $80 $80 $97
	.db $80 $80 $99
	.db $80 $80 $9b
	.db $80 $80 $9b
	.db $80 $80 $9b
	.db $80 $80 $9b
	.db $80 $92 $92
	.db $80 $92 $92
	.db $80 $92 $92
	.db $80 $93 $93
	.db $80 $80 $99
	.db $80 $80 $80 $94 $93 $93 $93 $93 $93 $93 $94 $80 $80 $80
	.db $80 $80 $95 $96 $97 $9b $98 $98 $9b $97 $96 $95 $80 $80
	.db $93 $95 $95 $93 $93 $92 $92 $92 $92 $93 $93 $95 $95 $93
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8e $90 $90 $8e $8e $8e $8e $8e $8e $8e $8e $90 $90 $8e $8d
	.db $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d
	.db $8d $8d $8e $8e $8d $8d $8e $8e $8e $8e $8d $8d $8e $8e $8d $8d
	.db $8d $8d $8d $8d $8d $8e $90 $90 $90 $90 $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $90 $8e $90 $90 $8e $90 $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $90 $90 $90 $8e $8e $90 $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $90 $8e $90 $90 $90 $90 $8e $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $90 $90 $90 $8e $8e $90 $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8f $8f $8f $8f $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d

picross11: ; Le Coffre à Jouets (14 x 14, 3 passages)
	.db 14 14 5 4 5 4
	.dw $1ffe $3fff $2001 $3fff $2493 $2493 $33f3 $33f3 $33f3 $2493 $2493 $2493 $3fff $1806 $0000
	.dw $77ff $0000 $05ff $475f
	.db $80 $80 $80 $80 $9d
	.db $80 $80 $80 $80 $9f
	.db $80 $80 $80 $92 $92
	.db $80 $80 $80 $80 $9f
	.db $93 $92 $92 $92 $92
	.db $93 $92 $92 $92 $92
	.db $80 $80 $93 $97 $93
	.db $80 $80 $93 $97 $93
	.db $80 $80 $93 $97 $93
	.db $93 $92 $92 $92 $92
	.db $93 $92 $92 $92 $92
	.db $93 $92 $92 $92 $92
	.db $80 $80 $80 $80 $9f
	.db $80 $80 $80 $93 $93
	.db $80 $80 $80 $80 $80 $93 $93 $80 $93 $93 $80 $80 $93 $80
	.db $80 $80 $93 $93 $80 $92 $92 $80 $92 $92 $93 $93 $92 $80
	.db $80 $93 $92 $92 $93 $94 $94 $93 $94 $94 $94 $92 $94 $80
	.db $9d $9c $93 $92 $9b $92 $92 $9b $92 $92 $95 $93 $93 $9d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d
	.db $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d
	.db $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8f $8f $90 $8f $8f $90 $8f $8f $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8f $8f $90 $8f $8f $90 $8f $8f $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8e $8e $8e $8e $90 $8f $8f $90 $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8e $90 $90 $8e $90 $8f $8f $90 $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8e $8e $8e $8e $90 $8f $8f $90 $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8f $8f $90 $8f $8f $90 $8f $8f $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8f $8f $90 $8f $8f $90 $8f $8f $8e $8d
	.db $8d $8e $90 $8f $8f $90 $8f $8f $90 $8f $8f $90 $8f $8f $8e $8d
	.db $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d
	.db $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross12: ; La mouette (14 x 10, 4 passages)
	.db 14 10 4 5 3 2
	.dw $1001 $1803 $0c06 $0e0e $071c $03ac $03fc $07f7 $3ffc $07f0 $0000 $0000 $0000 $0000 $0000
	.dw $77ff $0000 $05ff $475f
	.db $80 $92 $92
	.db $80 $93 $93
	.db $80 $93 $93
	.db $80 $94 $94
	.db $80 $94 $94
	.db $93 $92 $94
	.db $80 $80 $99
	.db $80 $94 $98
	.db $80 $80 $9d
	.db $80 $80 $98
	.db $93 $94 $80 $95 $92 $80 $80 $80 $80 $80 $94 $94 $93 $80
	.db $92 $92 $98 $92 $95 $96 $95 $96 $97 $98 $94 $92 $92 $92
	.db $8d $8e $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8e $8d $8d
	.db $8e $90 $8e $8d $8d $8d $8d $8d $8d $8d $8d $8d $8e $90 $8e $8d
	.db $8e $90 $90 $8e $8d $8d $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d
	.db $8d $8e $90 $90 $8e $8d $8d $8d $8d $8d $8e $90 $90 $8e $8d $8d
	.db $8d $8e $90 $90 $90 $8e $8d $8d $8d $8e $90 $90 $90 $8e $8d $8d
	.db $8d $8d $8e $90 $90 $90 $8e $8d $8e $90 $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8f $8f $8e $90 $8e $90 $90 $90 $8e $8d $8d $8d $8d
	.db $8d $8d $8e $8f $8f $90 $90 $90 $90 $90 $90 $8e $8d $8d $8d $8d
	.db $8e $8f $90 $90 $8e $90 $90 $90 $90 $90 $90 $90 $8e $8e $8e $8d
	.db $8d $8e $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e
	.db $8d $8d $8d $8e $8e $90 $90 $90 $90 $90 $90 $90 $8e $8e $8e $8e
	.db $8d $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross13: ; Bulle (12 x 14, 3 passages)
	.db 12 14 5 3 3 2
	.dw $0060 $00f0 $01f8 $03fc $036c $03fc $01f8 $01f8 $0dfb $08f1 $00f0 $00f0 $0198 $0108 $0000
	.dw $77ff $0000 $7e03 $475f
	.db $80 $80 $93
	.db $80 $80 $95
	.db $80 $80 $97
	.db $80 $80 $99
	.db $93 $93 $93
	.db $80 $80 $99
	.db $80 $80 $97
	.db $80 $80 $97
	.db $93 $97 $93
	.db $92 $95 $92
	.db $80 $80 $95
	.db $80 $80 $95
	.db $80 $93 $93
	.db $80 $92 $92
	.db $80 $80 $80 $98 $94 $80 $80 $94 $98 $80 $80 $80
	.db $93 $92 $94 $93 $99 $9d $9d $99 $93 $94 $92 $93
	.db $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8e $8f $8f $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8f $8f $8f $8f $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $8f $90 $90 $8f $8f $90 $90 $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $90 $8e $8f $8f $8e $90 $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $90 $90 $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8e $8e $8e $8f $90 $90 $90 $90 $8f $8e $8e $8e $8d $8d
	.db $8d $8e $8f $8f $8e $90 $90 $90 $90 $90 $90 $8e $8f $8f $8e $8d
	.db $8d $8e $8f $8e $8d $8e $90 $90 $90 $90 $8e $8d $8e $8f $8e $8d
	.db $8d $8d $8e $8d $8d $8e $8f $8f $8f $8f $8e $8d $8d $8e $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8f $8f $8f $8f $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8e $8e $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8e $8d $8d $8e $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8d $8d $8d $8d $8e $8d $8d $8d $8d $8d

picross14: ; Le masque des Eaux (13 x 14, 4 passages)
	.db 13 14 5 4 4 4
	.dw $0300 $0580 $05f8 $07fc $0f0e $0e07 $1d9b $1d0b $1c03 $0e67 $0f0f $07fe $05fa $036c $0000
	.dw $77ff $0000 $7e03 $475f
	.db $80 $80 $80 $93
	.db $80 $80 $93 $92
	.db $80 $80 $97 $92
	.db $80 $80 $80 $9a
	.db $80 $80 $94 $95
	.db $80 $80 $94 $94
	.db $93 $93 $93 $94
	.db $93 $92 $92 $94
	.db $80 $80 $93 $94
	.db $80 $94 $93 $94
	.db $80 $80 $95 $95
	.db $80 $80 $80 $9b
	.db $80 $92 $97 $92
	.db $80 $93 $93 $93
	.db $80 $80 $80 $80 $80 $80 $80 $80 $80 $92 $80 $80 $80
	.db $80 $80 $94 $94 $93 $93 $93 $94 $96 $94 $80 $80 $80
	.db $80 $80 $94 $93 $92 $92 $92 $92 $93 $94 $80 $80 $80
	.db $97 $9a $92 $95 $93 $94 $94 $93 $95 $92 $9d $98 $94
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8e $8f $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8e $8e $8e $8f $8f $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $90 $90 $90 $90 $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8f $8f $90 $90 $90 $90 $90 $90 $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8f $90 $8e $8e $90 $90 $8e $8e $90 $8f $8f $8e $8d
	.db $8d $8d $8e $8f $90 $8e $90 $90 $90 $90 $8e $90 $8f $8f $8e $8d
	.db $8d $8d $8e $8f $90 $90 $90 $90 $90 $90 $90 $90 $8f $8f $8e $8d
	.db $8d $8d $8e $8f $8f $90 $90 $8e $8e $90 $90 $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8f $8f $8f $90 $90 $90 $90 $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8e $90 $8f $8e $8f $8f $8e $8f $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8d $8e $8e $8d $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross15: ; Un Moblin masqué (14 x 14, 3 passages)
	.db 14 14 5 4 5 4
	.dw $39e7 $1ffe $03f0 $05e8 $0408 $13f2 $37fb $36db $33f3 $0000 $03f0 $0000 $0e1c $161a $0000
	.dw $77ff $0000 $05ff $475f
	.db $80 $80 $94 $95 $94
	.db $80 $80 $80 $80 $9d
	.db $80 $80 $80 $80 $97
	.db $80 $80 $92 $95 $92
	.db $80 $80 $80 $92 $92
	.db $80 $80 $92 $97 $92
	.db $80 $80 $93 $99 $93
	.db $93 $93 $93 $93 $93
	.db $80 $80 $93 $97 $93
	.db $80 $80 $80 $80 $91
	.db $80 $80 $80 $80 $97
	.db $80 $80 $80 $80 $91
	.db $80 $80 $80 $94 $94
	.db $80 $92 $93 $93 $92
	.db $80 $80 $80 $92 $93 $95 $80 $80 $95 $93 $92 $80 $80 $80
	.db $80 $93 $80 $93 $95 $93 $95 $95 $93 $95 $93 $80 $93 $80
	.db $92 $95 $93 $93 $92 $92 $95 $95 $92 $92 $93 $93 $95 $92
	.db $94 $92 $92 $93 $93 $92 $92 $92 $92 $93 $93 $92 $92 $94
	.db $8d $8e $8e $8e $8d $8d $8e $8e $8e $8e $8d $8d $8e $8e $8e $8d
	.db $8e $90 $90 $90 $8e $8e $90 $90 $90 $90 $8e $8e $90 $90 $90 $8e
	.db $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d
	.db $8d $8d $8e $8e $8e $90 $90 $90 $90 $90 $90 $8e $8e $8e $8d $8d
	.db $8d $8d $8d $8e $90 $8e $90 $90 $90 $90 $8e $90 $8e $8d $8d $8d
	.db $8d $8d $8e $8e $90 $8e $8e $8e $8e $8e $8e $90 $8e $8e $8d $8d
	.db $8d $8e $90 $8e $8e $90 $90 $90 $90 $90 $90 $8e $8e $90 $8e $8d
	.db $8e $90 $90 $8e $90 $90 $90 $90 $90 $90 $90 $90 $8e $90 $90 $8e
	.db $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e
	.db $8e $8f $8f $8e $8e $90 $90 $90 $90 $90 $90 $8e $8e $8f $8f $8e
	.db $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d
	.db $8d $8d $8e $8e $8e $8f $90 $90 $90 $90 $8f $8e $8e $8e $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8d $8e $90 $90 $90 $8e $8e $8e $8e $90 $90 $90 $8e $8d $8d
	.db $8d $8e $90 $8e $90 $90 $8e $8e $8e $8e $90 $90 $8e $90 $8e $8d
	.db $8d $8e $8e $8e $8e $8e $8e $8d $8d $8e $8e $8e $8e $8e $8e $8d

picross16: ; Le ballon de volley (14 x 14, 5 passages)
	.db 14 14 4 3 2 3
	.dw $03f0 $0638 $0c7c $1e7e $3f3f $3f3f $3f9f $3f8f $3f0f $3e0f $1e06 $0804 $0618 $03f0 $0000
	.dw $77ff $6525 $1cdd $7fff
	.db $80 $97
	.db $94 $93
	.db $96 $93
	.db $97 $95
	.db $97 $97
	.db $97 $97
	.db $96 $98
	.db $95 $98
	.db $95 $97
	.db $95 $96
	.db $93 $95
	.db $92 $92
	.db $93 $93
	.db $80 $97
	.db $80 $80 $80 $80 $80 $80 $92 $92 $92 $93 $80 $80 $80 $80
	.db $80 $80 $80 $9a $98 $97 $93 $93 $96 $99 $9b $80 $80 $80
	.db $97 $99 $9b $92 $93 $92 $92 $92 $92 $93 $92 $9b $99 $97
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8f $90 $90 $90 $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $8f $8f $90 $90 $90 $8e $8e $8d $8d $8d
	.db $8d $8d $8e $8f $8f $8f $8f $8f $90 $90 $8e $8e $8e $8e $8d $8d
	.db $8d $8e $8e $8e $8e $8e $8e $90 $90 $8e $8e $8e $8e $8e $8e $8d
	.db $8d $8e $8e $8e $8e $8e $8e $90 $90 $8e $8e $8e $8e $8e $8e $8d
	.db $8d $8e $8e $8e $8e $8e $90 $90 $8f $8f $8f $8f $8f $8f $8e $8d
	.db $8d $8e $8e $8e $8e $90 $90 $90 $8f $8f $8f $8f $8f $8f $8e $8d
	.db $8d $8e $8e $8e $8e $90 $90 $90 $90 $8f $8f $8f $8f $8f $8e $8d
	.db $8d $8e $8e $8e $8e $90 $90 $90 $90 $90 $8f $8f $8f $8e $8e $8d
	.db $8d $8d $8e $8e $90 $90 $90 $90 $90 $90 $8f $8f $8f $8e $8d $8d
	.db $8d $8d $8d $8e $90 $90 $90 $90 $90 $90 $90 $90 $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $90 $90 $90 $90 $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross17: ; Link (14 x 12, 4 passages)
	.db 14 12 5 5 4 4
	.dw $03e0 $07b8 $0e64 $1fcf $3d9e $3df8 $1cd6 $0c92 $068c $07f8 $07f8 $0fe4 $0000 $0000 $0000
	.dw $77ff $0000 $22a2 $475f
	.db $80 $80 $80 $96
	.db $80 $80 $94 $95
	.db $80 $92 $93 $94
	.db $80 $80 $95 $98
	.db $80 $95 $93 $95
	.db $80 $80 $97 $95
	.db $93 $92 $93 $94
	.db $92 $92 $92 $93
	.db $80 $93 $92 $93
	.db $80 $80 $80 $99
	.db $80 $80 $80 $99
	.db $80 $80 $92 $98
	.db $80 $80 $94 $80 $80 $80 $92 $80 $80 $80 $80 $80 $80 $80
	.db $80 $80 $92 $92 $92 $94 $93 $80 $93 $80 $80 $80 $80 $80
	.db $80 $93 $92 $94 $95 $92 $93 $93 $94 $95 $80 $97 $80 $80
	.db $92 $93 $92 $94 $93 $94 $94 $9a $94 $95 $9c $92 $95 $93
	.db $8d $8d $8d $8d $8d $8d $8e $8e $8e $8e $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8f $90 $8f $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $90 $90 $8e $8f $90 $90 $8f $8f $8e $8d $8d $8d
	.db $8d $8e $8e $8e $8f $90 $90 $8e $8f $8f $8e $8f $8f $8e $8d $8d
	.db $8d $8d $8e $8e $8e $8f $90 $90 $8e $8e $90 $8e $8f $8f $8e $8d
	.db $8d $8d $8d $8d $8e $8e $8e $8f $8e $8f $90 $8e $8f $8f $8e $8d
	.db $8d $8d $8e $8e $90 $8e $90 $8e $8e $90 $90 $8e $8f $8e $8d $8d
	.db $8d $8d $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $90 $90 $90 $8e $90 $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $8e $8f $8e $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8d $8e $90 $90 $8e $8f $8f $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d $8d

picross18: ; Tarkin (12 x 12, 5 passages)
	.db 12 12 6 5 5 5
	.dw $01f8 $0b6d $0b45 $0ffb $04fa $0602 $0b04 $0cf9 $0b05 $037c $00e0 $001e $0000 $0000 $0000
	.dw $77ff $0000 $143f $475f
	.db $80 $80 $80 $80 $97
	.db $92 $93 $93 $93 $92
	.db $92 $92 $92 $93 $92
	.db $80 $80 $80 $93 $9a
	.db $80 $80 $92 $96 $92
	.db $80 $80 $80 $92 $93
	.db $80 $80 $92 $93 $92
	.db $80 $80 $92 $96 $93
	.db $80 $92 $92 $93 $92
	.db $80 $80 $80 $96 $93
	.db $80 $80 $80 $80 $94
	.db $80 $80 $80 $80 $95
	.db $80 $80 $80 $93 $92 $80 $80 $80 $80 $80 $80 $80
	.db $80 $80 $93 $93 $93 $93 $80 $92 $80 $80 $80 $80
	.db $80 $80 $92 $92 $92 $93 $96 $93 $95 $94 $80 $80
	.db $94 $94 $93 $92 $92 $92 $92 $92 $92 $93 $94 $94
	.db $93 $92 $92 $92 $92 $93 $93 $92 $93 $93 $92 $94
	.db $8d $8d $8d $8e $8d $8e $8d $8e $8e $8e $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8d $8e $8e $8e $90 $90 $90 $90 $90 $90 $8e $8e $8e $8d $8d
	.db $8d $8e $90 $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e $90 $8e $8d
	.db $8d $8e $90 $8e $90 $8e $8e $8e $90 $8e $90 $90 $8e $90 $8e $8d
	.db $8d $8e $8f $90 $8e $8f $90 $90 $8f $8f $90 $90 $90 $8f $8e $8d
	.db $8d $8d $8e $90 $8e $8f $8f $8f $8f $8f $8e $8e $90 $8e $8d $8d
	.db $8d $8d $8e $90 $8e $8e $8e $8e $8e $8e $8e $90 $90 $8e $8d $8d
	.db $8d $8d $8e $8e $90 $8e $8e $8e $8e $8e $90 $90 $8e $8f $8e $8d
	.db $8d $8e $90 $8e $8e $90 $90 $90 $90 $90 $8e $8e $8f $8f $8e $8d
	.db $8d $8e $90 $8e $8f $8e $8e $8e $8e $8e $90 $90 $8e $8f $8e $8d
	.db $8d $8d $8e $8e $8f $8f $90 $90 $90 $8e $90 $90 $8e $8e $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8f $8f $8f $8e $8e $8e $8d $8d $8d
	.db $8d $8d $8e $90 $90 $90 $8f $8e $8e $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d

picross19: ; Marine (14 x 14, 3 passages)
	.db 14 14 5 4 5 4
	.dw $03f0 $0738 $1ede $14ca $0ad4 $0bf4 $17fa $3bf7 $3def $3c0f $1b36 $0330 $04c8 $07f8 $0000
	.dw $77ff $0000 $05ff $475f
	.db $80 $80 $80 $80 $97
	.db $80 $80 $80 $94 $94
	.db $80 $80 $95 $93 $95
	.db $92 $92 $93 $92 $92
	.db $92 $92 $93 $92 $92
	.db $80 $80 $92 $97 $92
	.db $80 $80 $92 $99 $92
	.db $80 $80 $94 $97 $94
	.db $80 $80 $95 $95 $95
	.db $80 $80 $80 $95 $95
	.db $80 $93 $93 $93 $93
	.db $80 $80 $80 $93 $93
	.db $80 $80 $92 $93 $92
	.db $80 $80 $80 $80 $99
	.db $80 $80 $80 $94 $94 $93 $80 $80 $93 $94 $94 $80 $80 $80
	.db $80 $80 $92 $92 $95 $95 $92 $92 $95 $95 $92 $92 $80 $80
	.db $80 $93 $93 $93 $93 $93 $98 $98 $93 $93 $93 $93 $93 $80
	.db $94 $96 $95 $93 $92 $92 $93 $93 $92 $92 $93 $95 $96 $94
	.db $8d $8d $8d $8d $8d $8e $8e $8e $8e $8e $8e $8d $8d $8d $8d $8d
	.db $8d $8d $8d $8d $8e $8f $8f $8f $8f $8f $8f $8e $8d $8d $8d $8d
	.db $8d $8d $8e $8e $8f $8f $8f $8e $8e $8f $8f $8f $8e $8e $8d $8d
	.db $8d $8e $8f $8f $8f $8f $8e $90 $90 $8e $8f $8f $8f $8f $8e $8d
	.db $8d $8e $8f $8e $8f $8e $8e $90 $90 $8e $8e $8f $8e $8f $8e $8d
	.db $8d $8e $8e $90 $8e $90 $8e $90 $90 $8e $90 $8e $90 $8e $8e $8d
	.db $8d $8d $8e $90 $8e $90 $90 $90 $90 $90 $90 $8e $90 $8e $8d $8d
	.db $8d $8e $8f $8e $90 $90 $90 $90 $90 $90 $90 $90 $8e $8f $8e $8d
	.db $8e $8f $8f $8f $8e $8f $90 $90 $90 $90 $8f $8e $8f $8f $8f $8e
	.db $8e $8f $8f $8f $8f $8e $8f $90 $90 $8f $8e $8f $8f $8f $8f $8e
	.db $8e $8f $8f $8f $8f $8e $8e $8e $8e $8e $8e $8f $8f $8f $8f $8e
	.db $8d $8e $8f $8f $8e $90 $90 $8e $8e $90 $90 $8e $8f $8f $8e $8d
	.db $8d $8d $8e $8e $8e $90 $90 $8e $8e $90 $90 $8e $8e $8e $8d $8d
	.db $8d $8d $8d $8e $8f $8e $8e $8f $8f $8e $8e $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8f $8f $90 $90 $90 $90 $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d

picross20: ; Zelda (14 x 14, 4 passages)
	.db 14 14 6 4 6 4
	.dw $01e0 $1bf6 $177a $163a $0080 $0ad4 $16d8 $33f2 $31e3 $2409 $2db5 $0df5 $03fa $07f8 $0000
	.dw $77ff $0000 $133f $535f
	.db $80 $80 $80 $80 $80 $95
	.db $80 $80 $80 $93 $97 $93
	.db $80 $80 $92 $95 $94 $92
	.db $80 $80 $92 $94 $93 $92
	.db $80 $80 $80 $80 $80 $92
	.db $80 $92 $92 $93 $92 $92
	.db $80 $80 $93 $93 $93 $92
	.db $80 $80 $80 $92 $97 $93
	.db $80 $80 $80 $93 $95 $93
	.db $80 $80 $92 $92 $92 $92
	.db $92 $92 $93 $93 $93 $92
	.db $80 $80 $92 $92 $96 $93
	.db $80 $80 $80 $80 $92 $98
	.db $80 $80 $80 $80 $80 $99
	.db $80 $80 $80 $93 $80 $80 $80 $80 $80 $80 $93 $80 $80 $80
	.db $80 $94 $92 $92 $94 $95 $94 $93 $94 $94 $92 $92 $80 $80
	.db $80 $93 $92 $92 $94 $93 $95 $96 $93 $94 $94 $92 $94 $80
	.db $95 $92 $93 $93 $95 $95 $94 $95 $95 $93 $92 $93 $94 $95
	.db $8d $8d $8d $8d $8d $8d $8e $8e $8e $8e $8d $8d $8d $8d $8d $8d
	.db $8d $8d $8e $8e $8e $8e $8f $8f $8f $8f $8e $8e $8e $8e $8d $8d
	.db $8d $8e $90 $8f $8e $8f $8f $90 $90 $8f $8f $8e $8f $90 $8e $8d
	.db $8d $8e $8f $8e $8f $8f $8f $8f $8e $8f $8f $8f $8e $8f $8e $8d
	.db $8d $8e $8f $8e $8f $8f $8f $8e $8e $8e $8f $8f $8e $8f $8e $8d
	.db $8d $8d $8e $8e $8e $8e $8e $8e $90 $8e $8e $8e $8e $8e $8d $8d
	.db $8d $8d $8e $8f $8e $90 $8e $90 $90 $8e $90 $8e $8f $8e $8d $8d
	.db $8d $8d $8e $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e $8f $8e $8d
	.db $8d $8e $8f $8e $8e $90 $90 $90 $90 $90 $90 $8e $8e $8f $8f $8e
	.db $8e $8f $8f $8e $8e $8e $90 $90 $90 $90 $8e $8e $8e $8f $8f $8e
	.db $8e $8f $8e $8e $8f $8e $8e $8e $8e $8e $8e $8f $8e $8e $8f $8e
	.db $8e $8f $8e $90 $8e $90 $90 $8e $90 $90 $8e $90 $90 $8e $8f $8e
	.db $8e $8f $8e $90 $8e $8f $90 $90 $90 $8f $8e $90 $90 $8e $8e $8d
	.db $8d $8e $8f $8e $8f $8f $8f $8f $8f $8f $8f $8e $8e $8e $8d $8d
	.db $8d $8d $8e $8e $90 $90 $90 $90 $8f $8f $8f $8f $8e $8d $8d $8d
	.db $8d $8d $8d $8e $8e $8e $8e $8e $8e $8e $8e $8e $8e $8d $8d $8d
