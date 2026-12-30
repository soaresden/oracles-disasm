; ==================================================================================================
; BALLADE: le tuto du démineur et du Mamono, en plein écran, avec Marine.
;
; Le forain (balladeCreuse.main : « Tuto ») l'ouvre comme les picross de Zelda : c'est le menu de voyage
; (MENU_BALLADE_VOYAGE) qui passe la main ici ; wBalladeCreuseMode dit quel jeu. Un petit champ de 4 x 5 cases à
; gauche ; Marine, en grand à droite, explique une idée, montre les cases en jaune, et attend que Link les
; creuse (A) ou les marque (B : une croix, ou le niveau du monstre) ; ailleurs, elle râle. Au démineur, à la fin,
; elle creuse une bombe, pour voir. Start : retour chez le forain.
;
; Elle est en mouette ; humaine après la fin du jeu.
;
; Les étapes, les visages, les couleurs : tools/make_tuto.py ; ses phrases : TX_5ca6-5cb8. Les palettes : 0 la boîte
; de texte, 1 les cases, 2 les cases en jaune, 3 à 7 Marine (et la mer).
; ==================================================================================================
.define tutoMode wMenuUnionStart	; TUTO_MODE_...
.define tutoTimer wMenuUnionStart+1
.define tutoStep wMenuUnionStart+2
.define tutoFace wMenuUnionStart+3	; le visage montré
.define tutoCursor wMenuUnionStart+4	; la case du cadre : y*16 + x ; $ff : aucune
.define tutoGame wMenuUnionStart+5	; 0 le démineur, 1 le Mamono
.define tutoWho wMenuUnionStart+6	; 0 humaine, 1 mouette
.define tutoTmp wMenuUnionStart+7

; Le champ (w5BalladeLecon ; hors du champ : $ff)
.define TUTO_CELL_HIDDEN	$00
.define TUTO_CELL_OPEN		$01
.define TUTO_CELL_OPENING	$02
.define TUTO_CELL_CROSS		$10	; + le niveau noté, au Mamono

.define TUTO_ACTION_DIG		$01
.define TUTO_ACTION_MARK	$02
.define TUTO_ACTION_BOMB	$03

.define TUTO_BOOM_TIME		70

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jp nz,@run
	ld hl,wMenuActiveState
	inc (hl)
	ld hl,wMenuUnionStart
	ld b,$10
	call clearMemory
	; (un menu baisse la musique : ici, on l'écoute)
	ld a,$03
	call setMusicVolume
	ld a,(wBalladeCreuseMode)
	ld (tutoGame),a
	; Marine : en mouette, sauf après la fin
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	ld a,$01
	jr z,+
	xor a
+
	ld (tutoWho),a
	ld a,$ff
	ld (tutoCursor),a

	call disableLcd
	ld hl,tutoTiles
	ld de,$8800
	ldbc TUTO_TILE_BLOCKS-1, :tutoTiles
	call queueDmaTransfer
	ld hl,tutoFrameTiles
	ld de,$8000
	ldbc $03, :tutoFrameTiles
	call queueDmaTransfer
	; (5 pages par langue)
	ld a,(wActiveLanguage)
	ld b,a
	add a
	add a
	add b
	ld b,a
	ld c,$00
	ld hl,tutoHints
	add hl,bc
	ld de,TUTO_HINT_ADDRESS+1
	ldbc 79, :tutoHints
	call queueDmaTransfer
	call @loadMarine

	; Le champ : tout est caché
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladeLecon
	ld bc,$0100
	ld a,$ff
	call fillMemoryBc
	ld hl,w5BalladeLecon
	ld c,TUTO_H
--
	ld b,TUTO_W
	xor a
-
	ldi (hl),a
	dec b
	jr nz,-
	ld a,l
	add $10-TUTO_W
	ld l,a
	dec c
	jr nz,--

	call @drawScreen
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	call @sprites
	jp fastFadeinFromWhite

;;
; Ses tuiles, et toutes les couleurs, dans les palettes « de base » (le fondu part de là)
@loadMarine:
	ld a,(tutoWho)
	or a
	jr nz,@@gull
	ld hl,tutoMarine0Tiles
	ld de,$8801
	ldbc TUTO_MARINE0_BLOCKS-1, :tutoMarine0Tiles
	call queueDmaTransfer
	ld hl,tutoMarine0Tiles+TUTO_MARINE0_BLOCKS*16
	ld de,$9001
	ldbc TUTO_MARINE0_BLOCKS_2-1, :tutoMarine0Tiles
	call queueDmaTransfer
	ld hl,tutoMarine0Sprites
	ld de,$8040
	ldbc TUTO_MARINE0_SPRITE_BLOCKS-1, :tutoMarine0Sprites
	call queueDmaTransfer
	ld hl,tutoMarine0Palettes
	jr @@palettes
@@gull:
	ld hl,tutoMarine1Tiles
	ld de,$8801
	ldbc TUTO_MARINE1_BLOCKS-1, :tutoMarine1Tiles
	call queueDmaTransfer
	ld hl,tutoMarine1Tiles+TUTO_MARINE1_BLOCKS*16
	ld de,$9001
	ldbc TUTO_MARINE1_BLOCKS_2-1, :tutoMarine1Tiles
	call queueDmaTransfer
	ld hl,tutoMarine1Sprites
	ld de,$8040
	ldbc TUTO_MARINE1_SPRITE_BLOCKS-1, :tutoMarine1Sprites
	call queueDmaTransfer
	ld hl,tutoMarine1Palettes
@@palettes:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	push hl
	ld hl,tutoPalettes
	ld de,w2TilesetBgPalettes
	ld b,$18
	call copyMemory
	pop hl
	ld b,$28
	call copyMemory
	ld hl,tutoSpritePalettes
	ld de,w2TilesetSprPalettes
	ld b,$18
	jp copyMemory

;;
; Toute la carte : la mer, le bord du champ, Marine, l'aide, les cases
@drawScreen:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap
	ld bc,$0240
	ld a,TUTO_SEA
	call fillMemoryBc
	ld hl,w4AttributeMap
	ld bc,$0240
	ld a,$03
	call fillMemoryBc

	; l'aide, sous le champ (la place de la boîte de texte)
	ld d,TUTO_HINT
	ld b,TUTO_MARINE_H
--
	ld c,$00
	call @mapAddress
-
	ld a,b
	sub TUTO_MARINE_H+1
	cp $04
	ld a,TUTO_HINT	; (sa première tuile est vide)
	jr nc,+
	ld a,d
	inc d
+
	ld (hl),a
	set 2,h
	ld (hl),$08
	res 2,h
	inc l
	inc c
	ld a,c
	cp 20
	jr c,-
	inc b
	ld a,b
	cp TUTO_MARINE_H+6
	jr c,--

	; le bord du champ
	ldbc TUTO_GY-1, TUTO_GX
	ld e,TUTO_EDGE
	ld l,2*TUTO_W
	call @edgeRow
	ldbc TUTO_GY+2*TUTO_H, TUTO_GX
	inc e
	ld l,2*TUTO_W
	call @edgeRow
	ldbc TUTO_GY, TUTO_GX-1
	inc e
	call @edgeColumn
	ldbc TUTO_GY, TUTO_GX+2*TUTO_W
	inc e
	call @edgeColumn
	ldbc TUTO_GY-1, TUTO_GX-1
	inc e
	ld l,$01
	call @edgeRow
	ldbc TUTO_GY-1, TUTO_GX+2*TUTO_W
	inc e
	ld l,$01
	call @edgeRow
	ldbc TUTO_GY+2*TUTO_H, TUTO_GX-1
	inc e
	ld l,$01
	call @edgeRow
	ldbc TUTO_GY+2*TUTO_H, TUTO_GX+2*TUTO_W
	inc e
	ld l,$01
	call @edgeRow

	xor a
	call @drawFace
	; (les cases, et la carte à l'écran)
	jp @drawCells

@edgeRow:
	push hl
	call @mapAddress
	pop bc
	ld b,c
-
	ld (hl),e
	inc l
	dec b
	jr nz,-
	ret
@edgeColumn:
	call @mapAddress
	ld bc,$0020
	ld d,2*TUTO_H
-
	ld (hl),e
	add hl,bc
	dec d
	jr nz,-
	ret

;;
; @param	b,c	Une tuile de l'écran (y, x)
; @param[out]	hl	Sa place dans la carte ; + $400 : dans celle des palettes (bc, de gardés)
@mapAddress:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	push bc
	ld l,b
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld b,>w4TileMap
	add hl,bc
	pop bc
	ret

;;
; Toutes les cases, puis la carte à l'écran (la boîte de texte n'est pas dedans : seulement le haut)
@drawCells:
	ld e,(TUTO_H-1)<<4|(TUTO_W-1)
-
	push de
	call @drawCell
	pop de
	ld a,e
	or a
	jr z,@copyTop
	and $0f
	jr z,+
	dec e
	jr -
+
	ld a,e
	sub $10-(TUTO_W-1)
	ld e,a
	jr -

@copyTop:
	ld hl,w4TileMap
	ld de,$9800
	ldbc TUTO_MARINE_H*2-1, :w4TileMap
	call queueDmaTransfer
	ld hl,w4AttributeMap
	ld de,$9801
	ldbc TUTO_MARINE_H*2-1, :w4AttributeMap
	jp queueDmaTransfer

;;
; @param	e	Une case, à dessiner dans la carte
@drawCell:
	call @cellBrick
	add a
	add a
	add TUTO_BRICK
	ld d,a
	call @isLit
	ld a,$01
	jr nz,+
	inc a
+
	ld (tutoTmp),a
	; sa place : deux tuiles par case
	ld a,e
	swap a
	and $0f
	add a
	add TUTO_GY
	ld b,a
	ld a,e
	and $0f
	add a
	add TUTO_GX
	ld c,a
	call @mapAddress
	call @@pair
	ld a,l
	add $1e
	ld l,a
	jr nc,@@pair
	inc h
@@pair:
	call @@one
@@one:
	ld (hl),d
	inc d
	set 2,h
	ld a,(tutoTmp)
	ld (hl),a
	res 2,h
	inc hl
	ret

;;
; @param	e	Une case
; @param[out]	a	Son image (de gardé)
@cellBrick:
	call @getCell
	or a
	jr z,@@hidden
	cp TUTO_CELL_OPENING
	jr z,@@hidden
	bit 4,a
	jr nz,@@marked
	; ouverte : son nombre, ou ce qui y était caché
	call @value
	bit 7,a
	ret z
	and $0f
	ld b,a
	ld a,(tutoGame)
	or a
	ld a,TUTO_BOOM
	ret z
	ld a,TUTO_DEAD-1
	add b
	ret
@@marked:
	and $0f
	jr z,+
	add TUTO_NOTE-1
	ret
+
	ld a,TUTO_CROSS
	ret
@@hidden:
	ld a,TUTO_UNDUG
	ret

;;
; @param	e	Une case
; @param[out]	a	Son état (bc, de gardés)
@getCell:
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld h,>w5BalladeLecon
	ld l,e
	ld a,(hl)
	ret

;;
; @param	e	Une case
; @param[out]	a	Son nombre, ou $80 + le niveau de ce qui y est caché (bc, de gardés)
@value:
	ld a,(tutoGame)
	or a
	ld hl,tutoField0
	jr z,+
	ld hl,tutoField1
+
	ld a,e
	and $f0
	rrca
	rrca
	rst_addAToHl
	ld a,e
	and $0f
	rst_addAToHl
	ld a,(hl)
	ret

;;
; @param[out]	hl	L'étape : son texte, celui d'une erreur, l'action, la case dont elle parle, les cases, $ff
@step:
	ld a,(tutoGame)
	or a
	ld hl,tutoSteps0
	jr z,+
	ld hl,tutoSteps1
+
	ld a,(tutoStep)
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ret

;;
; @param[out]	a	L'action de l'étape (+ $80 : à trouver)
; @param[out]	hl	La case dont elle parle (puis les cases)
@action:
	call @step
	inc hl
	inc hl
	ldi a,(hl)
	ret

;;
; @param	e	Une case
; @param[out]	zflag	z : elle est en jaune (de gardé)
@isLit:
	call @action
	or a
	jr z,@@around
	bit 7,a
	ret nz
	jp @isWanted
	; elle explique un nombre : les cases autour
@@around:
	ld a,(hl)
	inc a
	jr z,@@no
	dec a
	cp e
	jr z,@@no
	ld b,a
	; les colonnes, puis les rangées, à une case au plus
	and $0f
	ld c,a
	ld a,e
	and $0f
	sub c
	inc a
	cp $03
	jr nc,@@no
	ld a,b
	swap a
	and $0f
	ld c,a
	ld a,e
	swap a
	and $0f
	sub c
	inc a
	cp $03
	jr nc,@@no
	xor a
	ret
@@no:
	or $01
	ret

;;
; @param	e	Une case
; @param[out]	zflag	z : l'étape l'attend encore (bc, de gardés)
@isWanted:
	call @action
	inc hl
-
	ldi a,(hl)
	cp e
	jr z,+
	inc a
	jr nz,-
	inc a
	ret
+
	; déjà faite ?
	call @isDone
	jr z,+
	xor a
	ret
+
	or $01
	ret

;;
; @param	e	Une case de l'étape
; @param[out]	zflag	z : elle est faite (bc, de gardés)
@isDone:
	push bc
	call @action
	and $7f
	ld b,TUTO_CELL_OPEN
	dec a
	jr z,+
	ld b,TUTO_CELL_CROSS
	ld a,(tutoGame)
	or a
	jr z,+
	call @value
	and $0f
	or b
	ld b,a
+
	call @getCell
	cp b
	pop bc
	ret

; --- Marine

;;
; @param	a	Son visage (TUTO_FACE_...) ; l'écran : seulement s'il change
@setFace:
	ld hl,tutoFace
	cp (hl)
	ret z
	call @drawFace
	jp @copyTop

; (dans la carte seulement)
@drawFace:
	ld (tutoFace),a
	ld b,a
	ld a,(tutoWho)
	or a
	ld hl,tutoFaces0
	jr z,+
	ld hl,tutoFaces1
+
	ld a,b
	rst_addDoubleIndex
	ldi a,(hl)
	ld d,(hl)
	ld e,a
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap+TUTO_MARINE_X
	call @@block
	ld hl,w4AttributeMap+TUTO_MARINE_X
@@block:
	ld b,TUTO_MARINE_H
--
	ld c,TUTO_MARINE_W
-
	ld a,(de)
	inc de
	ldi (hl),a
	dec c
	jr nz,-
	ld a,$20-TUTO_MARINE_W
	rst_addAToHl
	dec b
	jr nz,--
	ret

;;
; Le cadre, et ce qui est en sprites sur Marine
@sprites:
	ld a,(tutoCursor)
	cp $ff
	jr z,+
	ld c,a
	and $f0
	add TUTO_GY*8
	ld b,a
	ld a,c
	swap a
	and $f0
	add TUTO_GX*8
	ld c,a
	ld hl,@frameSprites
	call addSpritesToOam_withOffset
+
	ld a,(tutoWho)
	or a
	ld hl,tutoFaceSprites0
	jr z,+
	ld hl,tutoFaceSprites1
+
	ld a,(tutoFace)
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	jp addSpritesToOam

@frameSprites:
	.db 2
	.db $10 $08 $00 $00
	.db $10 $10 $02 $00

;;
; @param	c	Ce qu'elle dit (TX_5cxx) : la boîte en bas
@say:
	ld a,TEXTBOXFLAG_NOCOLORS | TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a
	ld a,$03
	ld (wTextboxPosition),a
	ld b,>TX_5ca6
	jp showText

;;
; Sa bouche bouge tant qu'une ligne s'écrit
; @param	b,c	Son visage bouche fermée, ouverte
@talk:
	ld hl,tutoTimer
	inc (hl)
	bit 3,(hl)
	jr z,@@closed
	ld a,:w7TextDisplayState
	ld ($ff00+R_SVBK),a
	ld a,(w7TextDisplayState)
	; (2, 4 et $0a : une ligne s'écrit)
	cp $02
	jr z,@@open
	cp $04
	jr z,@@open
	cp $0a
	jr nz,@@closed
@@open:
	ld a,c
	jp @setFace
@@closed:
	ld a,b
	jp @setFace

; ==================================================================================================
@run:
	call @sprites
	ld a,(tutoMode)
	rst_jumpTable
	.dw @begin
	.dw @talking
	.dw @play
	.dw @opening
	.dw @well
	.dw @scolding
	.dw @bomb
	.dw @leaving

; Une étape commence : elle parle, le cadre sur la case dont elle parle
@begin:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,$01
	ld (tutoMode),a
	call @action
	ld a,(hl)
	ld (tutoCursor),a
	call @drawCells
	call @step
	ld c,(hl)
	jp @say

@talking:
	ldbc TUTO_FACE_SOURIT, TUTO_FACE_PARLE
	ld a,(wTextIsActive)
	or a
	jp nz,@talk
	ld (tutoTimer),a
	call @setFace		; (elle sourit)
	call @action
	and $7f
	jp z,@next
	cp TUTO_ACTION_BOMB
	jr nz,+
	ld a,$06
	ld (tutoMode),a
	ret
+
	; à Link : le cadre sur la première case en jaune ; à trouver : il reste où il est
	call @action
	bit 7,a
	jr nz,+
	inc hl
	ld a,(hl)
	ld (tutoCursor),a
+
	ld a,$02
	ld (tutoMode),a
	ret

; L'étape d'après ; après la dernière : c'est fini
@next:
	ld a,(tutoGame)
	or a
	ld b,TUTO_STEPS_0
	jr z,+
	ld b,TUTO_STEPS_1
+
	ld hl,tutoStep
	inc (hl)
	ld a,(hl)
	cp b
	jr nc,+
	xor a
	ld (tutoMode),a
	ret
+
	dec (hl)
	ld a,TUTO_FACE_RIT
	call @setFace
	ld a,30
	ld (tutoTimer),a
	ld a,$07
	ld (tutoMode),a
	ld a,SND_GETSEED
	jp playSound

@leaving:
	ld hl,tutoTimer
	dec (hl)
	ret nz
@close:
	xor a
	ld (wcbaa+1),a
	ld (wGfxRegs1.SCX),a
	ld (wGfxRegs2.SCX),a
	ld a,SND_CLOSEMENU
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	jp fastFadeoutToWhite

;;
; À Link ; de temps en temps, elle ferme les yeux
@play:
	ld hl,tutoTimer
	inc (hl)
	ld a,(hl)
	cp $f4
	ld a,TUTO_FACE_SOURIT
	jr c,+
	ld a,TUTO_FACE_FERME
+
	call @setFace
	ld a,(wKeysJustPressed)
	ld c,a
	bit BTN_BIT_START,c
	jr nz,@close
	ld b,TUTO_ACTION_DIG
	bit BTN_BIT_A,c
	jr nz,@press
	inc b
	bit BTN_BIT_B,c
	jr nz,@press

	; le cadre : la case d'à côté ; au bord, de l'autre côté
	call getInputWithAutofire
	ld c,a
	ld a,(tutoCursor)
	ld e,a
	and $0f
	ld d,a			; d = x
	ld a,e
	swap a
	and $0f
	ld e,a			; e = y
	bit BTN_BIT_RIGHT,c
	jr z,+
	inc d
	ld a,d
	cp TUTO_W
	jr c,@move
	ld d,$00
	jr @move
+
	bit BTN_BIT_LEFT,c
	jr z,+
	dec d
	bit 7,d
	jr z,@move
	ld d,TUTO_W-1
	jr @move
+
	bit BTN_BIT_DOWN,c
	jr z,+
	inc e
	ld a,e
	cp TUTO_H
	jr c,@move
	ld e,$00
	jr @move
+
	bit BTN_BIT_UP,c
	ret z
	dec e
	bit 7,e
	jr z,@move
	ld e,TUTO_H-1
@move:
	ld a,e
	swap a
	or d
	ld (tutoCursor),a
	ld a,SND_MENU_MOVE
	jp playSound

;;
; A ou B
; @param	b	TUTO_ACTION_DIG ou TUTO_ACTION_MARK
@press:
	ld a,(tutoCursor)
	ld e,a
	call @action
	and $7f
	cp b
	jr nz,@refuse
	call @isWanted
	jr nz,@refuse
	dec b
	jr nz,@mark
	; creuser
	call @getCell
	ld (hl),TUTO_CELL_OPENING
	ld a,$01
	ld (tutoTimer),a
	ld a,$03
	ld (tutoMode),a
	ret

; Une croix, ou la note d'après (de 1 à 5)
@mark:
	call @getCell
	ld b,TUTO_CELL_CROSS
	ld a,(tutoGame)
	or a
	jr z,+
	ld a,(hl)
	and $0f
	inc a
	cp $06
	jr c,++
	ld a,$01
++
	or b
	ld b,a
+
	ld (hl),b
	call @isDone
	push af
	call @drawCells
	ld a,SND_MENU_MOVE
	call playSound
	pop af
	ret nz
	jp @checkStep

; Pas cette case, ou pas ce bouton : elle râle
@refuse:
	ld a,SND_ERROR
	call playSound
	ld a,$05
	ld (tutoMode),a
	ld a,TUTO_FACE_RALE
	call @setFace
	call @step
	inc hl
	ld c,(hl)
	jp @say

@scolding:
	ldbc TUTO_FACE_RALE, TUTO_FACE_GRONDE
	ld a,(wTextIsActive)
	or a
	jp nz,@talk
	ld (tutoTimer),a
	ld a,$02
	ld (tutoMode),a
	ret

;;
; Le sable s'ouvre : une vague toutes les cinq images ; les cases sans rien autour ouvrent leurs voisines
@opening:
	ld hl,tutoTimer
	dec (hl)
	ret nz
	ld (hl),$05
	; celles qui s'ouvraient sont ouvertes
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladeLecon
	ld b,$00
	ld c,TUTO_H*16
-
	ld a,(hl)
	cp TUTO_CELL_OPENING
	jr nz,+
	ld (hl),TUTO_CELL_OPEN
	inc b
+
	inc l
	dec c
	jr nz,-
	ld a,b
	or a
	jr z,@opened
	; leurs voisines
	ld e,TUTO_H*16-1
--
	call @getCell
	cp TUTO_CELL_OPEN
	jr nz,@@skip
	call @value
	or a
	jr nz,@@skip
	ld bc,@around
	ld d,$08
-
	ld a,(bc)
	inc bc
	add e
	ld l,a
	ld h,>w5BalladeLecon
	ld a,(hl)
	or a
	jr nz,+
	ld (hl),TUTO_CELL_OPENING
+
	dec d
	jr nz,-
@@skip:
	dec e
	ld a,e
	inc a
	jr nz,--
	call @drawCells
	; un monstre battu, ou du sable
	ld a,(tutoCursor)
	ld e,a
	call @value
	bit 7,a
	ld a,SND_DIG
	jr z,+
	ld a,SND_KILLENEMY
+
	jp playSound

@around:
	.db $ef $f0 $f1 $ff $01 $0f $10 $11

@opened:
	; (pas de case qui attend encore : l'étape est finie)
@checkStep:
	call @action
	inc hl
-
	ldi a,(hl)
	cp $ff
	jr z,@stepDone
	ld e,a
	push hl
	call @isDone
	pop hl
	jr z,-
	call @drawCells
	ld a,$02
	ld (tutoMode),a
	ret
@stepDone:
	ld a,TUTO_FACE_RIT
	call @drawFace
	call @drawCells
	ld a,$04
	ld (tutoMode),a
	ld a,40
	ld (tutoTimer),a
	ld a,SND_GETSEED
	jp playSound

; Bien !
@well:
	ld hl,tutoTimer
	dec (hl)
	ret nz
	xor a
	call @setFace
	jp @next

;;
; Elle creuse la bombe : BOUM, l'écran tremble, la voilà sous la suie
@bomb:
	ld hl,tutoTimer
	inc (hl)
	ld a,(hl)
	cp 30
	ret c
	jr z,@@boom
	cp 30+TUTO_BOOM_TIME
	jr nc,@@over
	; l'écran tremble, de moins en moins
	ld b,a
	cp 30+36
	ld a,$00
	jr nc,+
	ld a,b
	and $03
	ld hl,@@shake
	rst_addAToHl
	ld a,(hl)
+
	ld (wGfxRegs1.SCX),a
	ld (wGfxRegs2.SCX),a
	ld a,b
	cp 30+50
	ret c
	ld a,TUTO_FACE_FERME
	jp @setFace

@@shake:
	.db $00 $04 $00 $fc

@@over:
	xor a
	ld (tutoTimer),a
	jp @next

@@boom:
	ld a,(tutoCursor)
	ld e,a
	call @getCell
	ld (hl),TUTO_CELL_OPEN
	ld a,TUTO_FACE_OH
	call @drawFace
	call @drawCells
	ld a,SND_EXPLOSION
	call playSound
	; les couleurs de Marine
	ld a,(tutoWho)
	or a
	ld hl,tutoMarine0Soot
	jr z,+
	ld hl,tutoMarine1Soot
+
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	push hl
	ld de,w2TilesetBgPalettes+3*8
	ld b,$28
	call copyMemory
	pop hl
	ld de,w2FadingBgPalettes+3*8
	ld b,$28
	call copyMemory
	ld hl,hDirtyBgPalettes
	ld a,(hl)
	or $f8
	ld (hl),a
	ret

.include "code/ages/balladeTutoData.s"
