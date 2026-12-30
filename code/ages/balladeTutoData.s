; Généré par tools/make_tuto.py (ne pas modifier à la main) : le tuto du démineur et du Mamono
.define TUTO_TILE_BLOCKS 65
.define TUTO_SEA $80
.define TUTO_EDGE $81
.define TUTO_BRICK $89 ; + 4 x la brique + le quart
.define TUTO_UNDUG 4
.define TUTO_CROSS 5
.define TUTO_NOTE 6
.define TUTO_DEAD 11
.define TUTO_BOOM 13
.define TUTO_HINT $30 ; (banque 1)
.define TUTO_HINT_ADDRESS $9300
.define TUTO_W 4
.define TUTO_H 5
.define TUTO_GX 1
.define TUTO_GY 1
.define TUTO_MARINE_X 10
.define TUTO_MARINE_W 10
.define TUTO_MARINE_H 12
.define TUTO_FACE_SOURIT 0
.define TUTO_FACE_PARLE 1
.define TUTO_FACE_FERME 2
.define TUTO_FACE_RALE 3
.define TUTO_FACE_GRONDE 4
.define TUTO_FACE_RIT 5
.define TUTO_FACE_OH 6
.define TUTO_MARINE0_BLOCKS 128
.define TUTO_MARINE0_BLOCKS_2 18
.define TUTO_MARINE0_SPRITE_BLOCKS 4
.define TUTO_MARINE1_BLOCKS 123
.define TUTO_MARINE1_BLOCKS_2 1
.define TUTO_MARINE1_SPRITE_BLOCKS 12

; Le texte (la palette 0) ; les cases, les cases en jaune ; puis Marine (de la 3 à la 7)
tutoPalettes:
	.dw $1eff $21ff $77ff $0000
	.dw $2e1d $1d78 $1cae $0000
	.dw $271e $22dd $2299 $0000
tutoMarine0Palettes: ; humaine
	.dw $5627 $1c43 $251d $4b3f
	.dw $1c43 $11ff $4b3f $579f
	.dw $1c43 $6d85 $4b3f $7fff
	.dw $1c43 $5627 $11ff $579f
	.dw $1c43 $5627 $251d $579f
tutoMarine0Soot: ; sous la suie
	.dw $5627 $1c43 $1cc7 $2d2a
	.dw $1c43 $20e8 $2d2a $2d4a
	.dw $1c43 $6d85 $2d2a $7fff
	.dw $1c43 $5627 $20e8 $2d4a
	.dw $1c43 $5627 $1cc7 $2d4a
tutoMarine1Palettes: ; mouette
	.dw $5627 $1c43 $6ef5 $6fdf
	.dw $1c43 $251d $125f $6fdf
	.dw $1c43 $6d85 $6fdf $7fff
	.dw $1c43 $5627 $251d $1f3f
	.dw $1c43 $6ef5 $125f $6fdf
tutoMarine1Soot: ; sous la suie
	.dw $5627 $1c43 $2909 $316b
	.dw $1c43 $1cc7 $2508 $316b
	.dw $1c43 $6d85 $316b $7fff
	.dw $1c43 $5627 $1cc7 $292a
	.dw $1c43 $2909 $2508 $316b
tutoSpritePalettes: ; le cadre ; par-dessus Marine
	.dw $0000 $579f $251d $1c43
	.dw $0000 $7fff $6d85 $7ecf
	.dw $0000 $251d $125f $1f3f

; Les champs : le nombre de chaque case, ou $80 + le niveau de ce qui y est caché
tutoField0: ; le démineur
	.db $81 $02 $01 $01
	.db $01 $02 $81 $01
	.db $00 $01 $01 $01
	.db $00 $00 $00 $00
	.db $00 $00 $00 $00
tutoField1: ; le Mamono
	.db $82 $03 $01 $01
	.db $02 $03 $81 $01
	.db $00 $01 $01 $01
	.db $00 $00 $00 $00
	.db $00 $00 $00 $00

; Les étapes : le texte, celui d'une erreur, l'action (0 rien, 1 creuser, 2 marquer, 3 la bombe ; + $80 : à
; trouver, rien en jaune), la case dont elle parle ($ff : aucune), les cases
.define TUTO_STEPS_0 9
tutoSteps0:
	.dw tutoStep0_0 tutoStep0_1 tutoStep0_2 tutoStep0_3 tutoStep0_4 tutoStep0_5 tutoStep0_6 tutoStep0_7 tutoStep0_8
tutoStep0_0:
	.db <TX_5ca6, <TX_5caf, $01, $ff, $41, $ff
tutoStep0_1:
	.db <TX_5ca7, <TX_5caf, $00, $21, $ff
tutoStep0_2:
	.db <TX_5ca8, <TX_5cb0, $02, $21, $12, $ff
tutoStep0_3:
	.db <TX_5ca9, <TX_5caf, $01, $23, $13, $ff
tutoStep0_4:
	.db <TX_5caa, <TX_5caf, $01, $13, $02, $03, $ff
tutoStep0_5:
	.db <TX_5cab, <TX_5cb1, $81, $02, $01, $ff
tutoStep0_6:
	.db <TX_5cac, <TX_5cb1, $82, $01, $00, $ff
tutoStep0_7:
	.db <TX_5cad, <TX_5caf, $03, $12, $ff
tutoStep0_8:
	.db <TX_5cae, <TX_5caf, $00, $ff, $ff
.define TUTO_STEPS_1 7
tutoSteps1:
	.dw tutoStep1_0 tutoStep1_1 tutoStep1_2 tutoStep1_3 tutoStep1_4 tutoStep1_5 tutoStep1_6
tutoStep1_0:
	.db <TX_5cb2, <TX_5caf, $01, $ff, $41, $ff
tutoStep1_1:
	.db <TX_5cb3, <TX_5caf, $00, $21, $ff
tutoStep1_2:
	.db <TX_5cb4, <TX_5caf, $01, $21, $12, $ff
tutoStep1_3:
	.db <TX_5cb5, <TX_5caf, $01, $23, $13, $02, $03, $01, $ff
tutoStep1_4:
	.db <TX_5cb6, <TX_5cb0, $02, $01, $00, $ff
tutoStep1_5:
	.db <TX_5cb7, <TX_5caf, $01, $00, $00, $ff
tutoStep1_6:
	.db <TX_5cb8, <TX_5caf, $00, $ff, $ff

tutoFaces0: ; ses visages : les tuiles, puis leurs palettes
	.dw tutoFace0_0 tutoFace0_1 tutoFace0_2 tutoFace0_3 tutoFace0_4 tutoFace0_5 tutoFace0_6
tutoFace0_0: ; sourit
	.db $80 $80 $81 $82 $83 $84 $85 $80 $80 $80
	.db $80 $86 $87 $88 $89 $8a $8b $8c $80 $80
	.db $8d $8e $8f $90 $91 $92 $93 $94 $95 $80
	.db $96 $97 $98 $99 $9a $9b $9c $9d $9e $80
	.db $9f $a0 $a1 $a2 $a3 $a4 $a5 $a6 $a7 $80
	.db $a8 $a9 $aa $ab $ac $ad $ae $af $b0 $b1
	.db $b2 $b3 $b4 $b5 $b6 $b7 $b8 $b9 $ba $bb
	.db $bc $bd $be $bf $c0 $c1 $c2 $c3 $c4 $c5
	.db $c6 $c7 $c8 $c9 $ca $cb $cc $cd $ce $cf
	.db $d0 $d1 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9
	.db $80 $da $db $dc $dd $de $df $e0 $e1 $e2
	.db $80 $e3 $e4 $e5 $e6 $e7 $e8 $e9 $ea $80
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0e $0c $0c $0c $0c $0b $0b $0b
	.db $0b $0f $0c $0c $0c $0c $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0c $0b $0c $0c $0b $0b
	.db $0b $0c $0c $0b $0b $0d $0d $0d $0b $0b
	.db $0e $0c $0c $0d $0d $0d $0d $0d $0b $0b
	.db $0e $0b $0c $0d $0d $0b $0b $0b $0b $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0e $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0e $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0b $0e $0c $0c $0c $0c $0c $0e $0b
tutoFace0_1: ; parle
	.db $80 $80 $81 $82 $83 $84 $85 $80 $80 $80
	.db $80 $86 $87 $88 $89 $8a $8b $8c $80 $80
	.db $8d $8e $8f $90 $91 $92 $93 $94 $95 $80
	.db $96 $97 $98 $99 $9a $9b $9c $9d $9e $80
	.db $9f $a0 $a1 $a2 $a3 $a4 $a5 $a6 $a7 $80
	.db $a8 $a9 $aa $ab $ac $ad $ae $af $b0 $b1
	.db $b2 $b3 $b4 $b5 $eb $ec $ed $b9 $ba $bb
	.db $bc $bd $be $bf $c0 $c1 $c2 $c3 $c4 $c5
	.db $c6 $c7 $c8 $c9 $ca $cb $cc $cd $ce $cf
	.db $d0 $d1 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9
	.db $80 $da $db $dc $dd $de $df $e0 $e1 $e2
	.db $80 $e3 $e4 $e5 $e6 $e7 $e8 $e9 $ea $80
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0e $0c $0c $0c $0c $0b $0b $0b
	.db $0b $0f $0c $0c $0c $0c $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0c $0b $0c $0c $0b $0b
	.db $0b $0c $0c $0b $0b $0d $0d $0d $0b $0b
	.db $0e $0c $0c $0d $0d $0d $0d $0d $0b $0b
	.db $0e $0b $0c $0d $0d $0b $0b $0b $0b $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0e $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0e $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0b $0e $0c $0c $0c $0c $0c $0e $0b
tutoFace0_2: ; ferme
	.db $80 $80 $81 $82 $83 $84 $85 $80 $80 $80
	.db $80 $86 $87 $88 $89 $8a $8b $8c $80 $80
	.db $8d $8e $8f $90 $91 $92 $93 $94 $95 $80
	.db $96 $97 $98 $99 $9a $9b $ee $ef $9e $80
	.db $9f $a0 $a1 $f0 $f1 $f2 $f3 $f4 $a7 $80
	.db $a8 $a9 $aa $f5 $f6 $f7 $f8 $f9 $b0 $b1
	.db $b2 $b3 $b4 $fa $fb $b7 $b8 $b9 $ba $bb
	.db $bc $bd $be $bf $c0 $c1 $c2 $c3 $c4 $c5
	.db $c6 $c7 $c8 $c9 $ca $cb $cc $cd $ce $cf
	.db $d0 $d1 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9
	.db $80 $da $db $dc $dd $de $df $e0 $e1 $e2
	.db $80 $e3 $e4 $e5 $e6 $e7 $e8 $e9 $ea $80
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0e $0c $0c $0c $0c $0b $0b $0b
	.db $0b $0f $0c $0c $0c $0c $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0c $0b $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0b $0b $0b $0c $0b $0b
	.db $0e $0c $0c $0b $0b $0b $0b $0b $0b $0b
	.db $0e $0b $0c $0c $0b $0b $0b $0b $0b $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0e $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0e $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0b $0e $0c $0c $0c $0c $0c $0e $0b
tutoFace0_3: ; rale
	.db $80 $80 $81 $82 $83 $84 $85 $80 $80 $80
	.db $80 $86 $87 $88 $89 $8a $8b $8c $80 $80
	.db $8d $8e $8f $90 $91 $92 $93 $94 $95 $80
	.db $96 $97 $98 $99 $9a $9b $ee $ef $9e $80
	.db $9f $a0 $a1 $fc $f1 $fd $fe $ff $a7 $80
	.db $a8 $a9 $aa $00 $01 $ad $ae $af $b0 $b1
	.db $b2 $b3 $b4 $b5 $02 $03 $ed $b9 $ba $bb
	.db $bc $bd $be $bf $c0 $c1 $c2 $c3 $c4 $c5
	.db $c6 $c7 $c8 $c9 $ca $cb $cc $cd $ce $cf
	.db $d0 $d1 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9
	.db $80 $da $db $dc $dd $de $df $e0 $e1 $e2
	.db $80 $e3 $e4 $e5 $e6 $e7 $e8 $e9 $ea $80
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0e $0c $0c $0c $0c $0b $0b $0b
	.db $0b $0f $0c $0c $0c $0c $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0c $0b $0c $0c $0b $0b
	.db $0b $0c $0c $0b $0b $0d $0d $0d $0b $0b
	.db $0e $0c $0c $0d $0d $0d $0d $0d $0b $0b
	.db $0e $0b $0c $0d $0d $0b $0b $0b $0b $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0e $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0e $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0b $0e $0c $0c $0c $0c $0c $0e $0b
tutoFace0_4: ; gronde
	.db $80 $80 $81 $82 $83 $84 $85 $80 $80 $80
	.db $80 $86 $87 $88 $89 $8a $8b $8c $80 $80
	.db $8d $8e $8f $90 $91 $92 $93 $94 $95 $80
	.db $96 $97 $98 $99 $9a $9b $ee $ef $9e $80
	.db $9f $a0 $a1 $fc $f1 $fd $fe $ff $a7 $80
	.db $a8 $a9 $aa $00 $01 $ad $ae $af $b0 $b1
	.db $b2 $b3 $b4 $b5 $eb $04 $ed $b9 $ba $bb
	.db $bc $bd $be $bf $c0 $c1 $c2 $c3 $c4 $c5
	.db $c6 $c7 $c8 $c9 $ca $cb $cc $cd $ce $cf
	.db $d0 $d1 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9
	.db $80 $da $db $dc $dd $de $df $e0 $e1 $e2
	.db $80 $e3 $e4 $e5 $e6 $e7 $e8 $e9 $ea $80
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0e $0c $0c $0c $0c $0b $0b $0b
	.db $0b $0f $0c $0c $0c $0c $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0c $0b $0c $0c $0b $0b
	.db $0b $0c $0c $0b $0b $0d $0d $0d $0b $0b
	.db $0e $0c $0c $0d $0d $0d $0d $0d $0b $0b
	.db $0e $0b $0c $0d $0d $0b $0b $0b $0b $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0e $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0e $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0b $0e $0c $0c $0c $0c $0c $0e $0b
tutoFace0_5: ; rit
	.db $80 $80 $81 $82 $83 $84 $85 $80 $80 $80
	.db $80 $86 $87 $88 $89 $8a $8b $8c $80 $80
	.db $8d $8e $8f $90 $91 $92 $93 $94 $95 $80
	.db $96 $97 $98 $99 $9a $9b $ee $ef $9e $80
	.db $9f $a0 $a1 $f0 $f1 $05 $06 $07 $a7 $80
	.db $a8 $a9 $aa $08 $09 $0a $0b $0c $b0 $b1
	.db $b2 $b3 $b4 $0d $0e $0f $10 $b9 $ba $bb
	.db $bc $bd $be $bf $c0 $c1 $c2 $c3 $c4 $c5
	.db $c6 $c7 $c8 $c9 $ca $cb $cc $cd $ce $cf
	.db $d0 $d1 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9
	.db $80 $da $db $dc $dd $de $df $e0 $e1 $e2
	.db $80 $e3 $e4 $e5 $e6 $e7 $e8 $e9 $ea $80
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0e $0c $0c $0c $0c $0b $0b $0b
	.db $0b $0f $0c $0c $0c $0c $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0c $0b $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0b $0b $0b $0c $0b $0b
	.db $0e $0c $0c $0b $0b $0b $0b $0b $0b $0b
	.db $0e $0b $0c $0c $0b $0b $0b $0b $0b $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0e $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0e $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0b $0e $0c $0c $0c $0c $0c $0e $0b
tutoFace0_6: ; oh
	.db $80 $80 $81 $82 $83 $84 $85 $80 $80 $80
	.db $80 $86 $87 $88 $89 $8a $8b $8c $80 $80
	.db $8d $8e $8f $90 $91 $92 $93 $94 $95 $80
	.db $96 $97 $98 $99 $9a $9b $9c $9d $9e $80
	.db $9f $a0 $a1 $a2 $a3 $a4 $a5 $a6 $a7 $80
	.db $a8 $a9 $aa $ab $ac $ad $ae $af $b0 $b1
	.db $b2 $b3 $b4 $b5 $eb $11 $ed $b9 $ba $bb
	.db $bc $bd $be $bf $c0 $c1 $c2 $c3 $c4 $c5
	.db $c6 $c7 $c8 $c9 $ca $cb $cc $cd $ce $cf
	.db $d0 $d1 $d2 $d3 $d4 $d5 $d6 $d7 $d8 $d9
	.db $80 $da $db $dc $dd $de $df $e0 $e1 $e2
	.db $80 $e3 $e4 $e5 $e6 $e7 $e8 $e9 $ea $80
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0e $0c $0c $0c $0c $0b $0b $0b
	.db $0b $0f $0c $0c $0c $0c $0c $0c $0b $0b
	.db $0b $0c $0c $0c $0c $0b $0c $0c $0b $0b
	.db $0b $0c $0c $0b $0b $0d $0d $0d $0b $0b
	.db $0e $0c $0c $0d $0d $0d $0d $0d $0b $0b
	.db $0e $0b $0c $0d $0d $0b $0b $0b $0b $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0e $0b
	.db $0e $0c $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0e $0c $0c $0c $0c $0c $0c $0c $0e
	.db $0b $0b $0e $0c $0c $0c $0c $0c $0e $0b

tutoFaceSprites0:
	.dw tutoSprites0_0 tutoSprites0_1 tutoSprites0_2 tutoSprites0_3 tutoSprites0_4 tutoSprites0_5 tutoSprites0_6
tutoSprites0_0:
	.db 3
	.db $3b $8c $04 $01
	.db $41 $75 $04 $01
	.db $28 $60 $06 $02
tutoSprites0_1:
	.db 3
	.db $3b $8c $04 $01
	.db $41 $75 $04 $01
	.db $28 $60 $06 $02
tutoSprites0_2:
	.db 1
	.db $28 $60 $06 $02
tutoSprites0_3:
	.db 3
	.db $3b $8c $04 $01
	.db $41 $75 $04 $01
	.db $28 $60 $06 $02
tutoSprites0_4:
	.db 3
	.db $3b $8c $04 $01
	.db $41 $75 $04 $01
	.db $28 $60 $06 $02
tutoSprites0_5:
	.db 1
	.db $28 $60 $06 $02
tutoSprites0_6:
	.db 3
	.db $3b $8c $04 $01
	.db $41 $75 $04 $01
	.db $28 $60 $06 $02

tutoFaces1: ; ses visages : les tuiles, puis leurs palettes
	.dw tutoFace1_0 tutoFace1_1 tutoFace1_2 tutoFace1_3 tutoFace1_4 tutoFace1_5 tutoFace1_6
tutoFace1_0: ; sourit
	.db $80 $80 $80 $81 $82 $83 $84 $85 $86 $80
	.db $80 $80 $87 $88 $89 $8a $8b $8c $8d $8e
	.db $80 $8f $90 $91 $91 $92 $93 $94 $95 $96
	.db $80 $97 $98 $99 $9a $9b $9c $9d $9e $9f
	.db $80 $a0 $a1 $a2 $91 $a3 $a4 $91 $a5 $80
	.db $80 $a6 $a7 $a8 $a9 $aa $ab $ac $ad $80
	.db $80 $ae $af $b0 $b1 $b2 $b3 $b4 $b5 $80
	.db $b6 $b7 $b8 $b9 $ba $bb $bc $bd $be $80
	.db $bf $c0 $c1 $c2 $c3 $c4 $91 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $91 $91 $91 $cc $cd $ce
	.db $cf $d0 $d1 $d2 $91 $91 $d3 $d4 $d5 $d6
	.db $80 $d7 $d8 $91 $91 $91 $d9 $da $db $dc
	.db $0b $0b $0b $0b $0b $0b $0b $0e $0e $0b
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0d $0d $0b $0d $0c $0c $0c $0b
	.db $0b $0d $0d $0d $0b $0d $0d $0b $0b $0b
	.db $0b $0b $0d $0c $0c $0d $0d $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0f $0f $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
tutoFace1_1: ; parle
	.db $80 $80 $80 $81 $82 $83 $84 $85 $86 $80
	.db $80 $80 $87 $88 $89 $8a $8b $8c $8d $8e
	.db $80 $8f $90 $91 $91 $92 $93 $94 $95 $96
	.db $80 $97 $98 $99 $9a $9b $9c $9d $9e $9f
	.db $80 $a0 $a1 $a2 $91 $a3 $a4 $91 $a5 $80
	.db $80 $a6 $a7 $a8 $a9 $aa $ab $ac $ad $80
	.db $80 $ae $af $dd $de $df $b3 $b4 $b5 $80
	.db $b6 $b7 $b8 $e0 $e1 $bb $bc $bd $be $80
	.db $bf $c0 $c1 $c2 $c3 $c4 $91 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $91 $91 $91 $cc $cd $ce
	.db $cf $d0 $d1 $d2 $91 $91 $d3 $d4 $d5 $d6
	.db $80 $d7 $d8 $91 $91 $91 $d9 $da $db $dc
	.db $0b $0b $0b $0b $0b $0b $0b $0e $0e $0b
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0d $0d $0b $0d $0c $0c $0c $0b
	.db $0b $0d $0d $0d $0b $0d $0d $0b $0b $0b
	.db $0b $0b $0d $0c $0c $0d $0d $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0f $0c $0f $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
tutoFace1_2: ; ferme
	.db $80 $80 $80 $81 $82 $83 $84 $85 $86 $80
	.db $80 $80 $87 $88 $89 $8a $8b $8c $8d $8e
	.db $80 $8f $90 $91 $91 $92 $93 $94 $95 $96
	.db $80 $e2 $91 $91 $91 $91 $e3 $9d $9e $9f
	.db $80 $e4 $e5 $e6 $91 $e7 $e8 $91 $a5 $80
	.db $80 $a6 $e9 $a8 $a9 $ea $91 $ac $ad $80
	.db $80 $ae $af $b0 $b1 $b2 $b3 $b4 $b5 $80
	.db $b6 $b7 $b8 $b9 $ba $bb $bc $bd $be $80
	.db $bf $c0 $c1 $c2 $c3 $c4 $91 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $91 $91 $91 $cc $cd $ce
	.db $cf $d0 $d1 $d2 $91 $91 $d3 $d4 $d5 $d6
	.db $80 $d7 $d8 $91 $91 $91 $d9 $da $db $dc
	.db $0b $0b $0b $0b $0b $0b $0b $0e $0e $0b
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0c $0c $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0f $0f $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
tutoFace1_3: ; rale
	.db $80 $80 $80 $81 $82 $83 $84 $85 $86 $80
	.db $80 $80 $87 $88 $89 $8a $8b $8c $8d $8e
	.db $80 $8f $90 $91 $91 $92 $93 $94 $95 $96
	.db $80 $eb $ec $ed $91 $ee $ef $9d $9e $9f
	.db $80 $f0 $f1 $f2 $91 $a3 $f3 $91 $a5 $80
	.db $80 $a6 $a7 $a8 $a9 $aa $ab $ac $ad $80
	.db $80 $ae $af $b0 $b1 $b2 $b3 $b4 $b5 $80
	.db $b6 $b7 $b8 $b9 $ba $bb $bc $bd $be $80
	.db $bf $c0 $c1 $c2 $c3 $c4 $91 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $91 $91 $91 $cc $cd $ce
	.db $cf $d0 $d1 $d2 $91 $91 $d3 $d4 $d5 $d6
	.db $80 $d7 $d8 $91 $91 $91 $d9 $da $db $dc
	.db $0b $0b $0b $0b $0b $0b $0b $0e $0e $0b
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0c $0c $0b
	.db $0b $0d $0d $0d $0b $0d $0d $0b $0b $0b
	.db $0b $0b $0d $0c $0c $0d $0d $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0f $0f $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
tutoFace1_4: ; gronde
	.db $80 $80 $80 $81 $82 $83 $84 $85 $86 $80
	.db $80 $80 $87 $88 $89 $8a $8b $8c $8d $8e
	.db $80 $8f $90 $91 $91 $92 $93 $94 $95 $96
	.db $80 $eb $ec $ed $91 $ee $ef $9d $9e $9f
	.db $80 $f0 $f1 $f2 $91 $a3 $f3 $91 $a5 $80
	.db $80 $a6 $a7 $a8 $a9 $aa $ab $ac $ad $80
	.db $80 $ae $af $dd $de $df $b3 $b4 $b5 $80
	.db $b6 $b7 $b8 $e0 $e1 $bb $bc $bd $be $80
	.db $bf $c0 $c1 $c2 $c3 $c4 $91 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $91 $91 $91 $cc $cd $ce
	.db $cf $d0 $d1 $d2 $91 $91 $d3 $d4 $d5 $d6
	.db $80 $d7 $d8 $91 $91 $91 $d9 $da $db $dc
	.db $0b $0b $0b $0b $0b $0b $0b $0e $0e $0b
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0c $0c $0b
	.db $0b $0d $0d $0d $0b $0d $0d $0b $0b $0b
	.db $0b $0b $0d $0c $0c $0d $0d $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0f $0c $0f $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
tutoFace1_5: ; rit
	.db $80 $80 $80 $81 $82 $83 $84 $85 $86 $80
	.db $80 $80 $87 $88 $89 $8a $8b $8c $8d $8e
	.db $80 $8f $90 $91 $91 $92 $93 $94 $95 $96
	.db $80 $e2 $91 $91 $91 $91 $e3 $9d $9e $9f
	.db $80 $e4 $e5 $e6 $91 $e7 $e8 $91 $a5 $80
	.db $80 $a6 $e9 $a8 $a9 $ea $91 $ac $ad $80
	.db $80 $ae $af $dd $f4 $f5 $b3 $b4 $b5 $80
	.db $b6 $b7 $b8 $f6 $f7 $f8 $bc $bd $be $80
	.db $bf $c0 $c1 $f9 $fa $c4 $91 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $91 $91 $91 $cc $cd $ce
	.db $cf $d0 $d1 $d2 $91 $91 $d3 $d4 $d5 $d6
	.db $80 $d7 $d8 $91 $91 $91 $d9 $da $db $dc
	.db $0b $0b $0b $0b $0b $0b $0b $0e $0e $0b
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0c $0c $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0f $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0f $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
tutoFace1_6: ; oh
	.db $80 $80 $80 $81 $82 $83 $84 $85 $86 $80
	.db $80 $80 $87 $88 $89 $8a $8b $8c $8d $8e
	.db $80 $8f $90 $91 $91 $92 $93 $94 $95 $96
	.db $80 $97 $98 $99 $9a $9b $9c $9d $9e $9f
	.db $80 $a0 $a1 $a2 $91 $a3 $a4 $91 $a5 $80
	.db $80 $a6 $a7 $a8 $a9 $aa $ab $ac $ad $80
	.db $80 $ae $af $dd $f4 $f5 $b3 $b4 $b5 $80
	.db $b6 $b7 $b8 $f6 $f7 $f8 $bc $bd $be $80
	.db $bf $c0 $c1 $f9 $fa $c4 $91 $c5 $c6 $c7
	.db $c8 $c9 $ca $cb $91 $91 $91 $cc $cd $ce
	.db $cf $d0 $d1 $d2 $91 $91 $d3 $d4 $d5 $d6
	.db $80 $d7 $d8 $91 $91 $91 $d9 $da $db $dc
	.db $0b $0b $0b $0b $0b $0b $0b $0e $0e $0b
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0b $0b $0b $0b $0c $0e $0e $0e
	.db $0b $0b $0d $0d $0b $0d $0c $0c $0c $0b
	.db $0b $0d $0d $0d $0b $0d $0d $0b $0b $0b
	.db $0b $0b $0d $0c $0c $0d $0d $0b $0b $0b
	.db $0b $0b $0c $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0f $0c $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0f $0c $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b
	.db $0b $0b $0b $0b $0b $0b $0b $0b $0b $0b

tutoFaceSprites1:
	.dw tutoSprites1_0 tutoSprites1_1 tutoSprites1_2 tutoSprites1_3 tutoSprites1_4 tutoSprites1_5 tutoSprites1_6
tutoSprites1_0:
	.db 4
	.db $2e $86 $04 $01
	.db $37 $6b $06 $01
	.db $3d $72 $08 $02
	.db $3f $6f $0a $02
tutoSprites1_1:
	.db 4
	.db $2e $86 $04 $01
	.db $37 $6b $06 $01
	.db $3d $72 $0c $02
	.db $3f $6f $0a $02
tutoSprites1_2:
	.db 1
	.db $3d $72 $08 $02
tutoSprites1_3:
	.db 4
	.db $2f $86 $0e $01
	.db $37 $6b $06 $01
	.db $3d $72 $08 $02
	.db $3f $6f $0a $02
tutoSprites1_4:
	.db 4
	.db $2f $86 $0e $01
	.db $37 $6b $06 $01
	.db $3d $72 $0c $02
	.db $3f $6f $0a $02
tutoSprites1_5:
	.db 1
	.db $3d $72 $08 $02
tutoSprites1_6:
	.db 4
	.db $2e $86 $04 $01
	.db $37 $6b $06 $01
	.db $3d $72 $08 $02
	.db $3f $6f $0a $02
