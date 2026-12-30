; ==================================================================================================
; BALLADE: le générique de fin (CUTSCENE_BALLADE_GENERIQUE), qui défile comme celui de Link's
; Awakening.
; Lancé par l'épilogue (balladeFin.epilogue), après Marine. Un écran noir ; les
; crédits (story/generique.txt, tools/make_credits.py : la police du jeu, les titres en or) montent
; doucement sur la musique de fin (MUS_BALLADE_GENERIQUE), la dernière ligne s'arrête au milieu ;
; puis, sur la dernière reprise de la Ballade, la dernière image (tools/make_image_fin.py) :
; Zelda, Link et
; Marine, de dos, devant le soleil couchant ; Zelda chante, Marine pose la tête sur l'épaule de
; Link, puis lui fait un bisou ; « FIN » ; elle signe, comme la photo de Peach dans Link's Awakening
; DX. Un bouton (ou la fin de la reprise suivante) : un
; fondu au blanc et une téléportation sur place ramènent Link sur la plage (comme les photos,
; code/ages/cutscenes/photos.s).
; Les lettres sont celles des dialogues, chacune avec sa largeur (tightLineWrite, code/ages/balladeTightText.s) : une
; ligne de texte est dessinée en mémoire, puis copiée dans ses 40 tuiles. L'écran en montre dix à la fois ; il y a de la
; place pour CREDITS_SLOTS lignes dans la mémoire vidéo : quand une ligne est sortie par le haut, sa place sert à la
; suivante, encore sous l'écran, en trois images (drawLine, puis queueLineTiles, puis queueLineMap : une copie par
; vblank). La carte (32 x 32 tuiles) tourne aussi : la ligne L y est sur les rangées 2L et 2L + 1, modulo 32.
; wTmpcbb3-b4 : les images depuis le début ; wTmpcbb5 : la fraction de pixel ; wTmpcbb6-b7 : le
; défilement (pixels) ; wTmpcbb8 : la ligne à charger ; wTmpcbb9 : sa place ; wTmpcbba : où elle en est ;
; wTmpcbbb-bc : son texte ; wTmpcbbf : la case de Link (le retour).
; La salle secrète (5:ef, balladeFoule.s : on a dit oui à Marine) : le second générique, la vraie fin
; : l'autre texte (story/generique2.txt), l'autre musique, l'autre image : la photo de
; famille (tools/make_image_merci.py, drawMerci), « Merci! » signé Soaresden, « FIN! (Je jure) » (isSecond).
; Pendant la dernière image : wTmpcbb3-b4 : les images depuis son début ; wTmpcbb8 : le chargement.
; ==================================================================================================

.define CREDITS_SLOTS 12 ; les lignes dans la mémoire vidéo (lineTiles)

run:
	ld a,(wCutsceneState)
	rst_jumpTable
	.dw @start
	.dw @load
	.dw @roll
	.dw @pictureFade
	.dw @pictureLoad
	.dw @picture
	.dw @white
	.dw @back
	.dw @done

@start:
	ld hl,wCutsceneState
	inc (hl)
	jp fadeoutToBlack

	; L'écran noir, les premières lignes ; la musique
@load:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call disableLcd
	call clearOam
	ld hl,wTmpcbb3
	ld b,8
	call clearMemory
	ld bc,@firstTexts
	call isSecond
	jr nz,+
	ld bc,@secondTexts
+
	call setText
-
	call drawLine
	call queueLineTiles
	call queueLineMap
	call nextLine
	ld a,(wTmpcbb8)
	cp CREDITS_SLOTS
	jr c,-
	call setPalettes
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	call isSecond
	ld a,MUS_BALLADE_GENERIQUE_2
	jr z,+
	ld a,MUS_BALLADE_GENERIQUE
+
	ld (wActiveMusic),a
	call playSound
	ld hl,wCutsceneState
	inc (hl)
	jp fadeinFromBlack

@firstTexts:
	.dw creditsTextEn creditsTextFr creditsTextPt creditsTextDe creditsTextEs
@secondTexts:
	.dw creditsTextEn2 creditsTextFr2 creditsTextPt2 creditsTextDe2 creditsTextEs2

	; Une image : le texte monte (jusqu'à la dernière ligne au milieu) ; une ligne de plus quand il y a
	; de la place ; puis le fondu au noir
@roll:
	ld hl,wTmpcbb3
	inc (hl)
	jr nz,+
	inc hl
	inc (hl)
+
	; (toutes les langues ont autant de lignes : la même fin, la même vitesse ; make_credits.py le vérifie)
	ld bc,CREDITS_SCROLL_END_FR2
	ld d,CREDITS_STEP_FR2
	call isSecond
	jr z,+
	ld bc,CREDITS_SCROLL_END_FR
	ld d,CREDITS_STEP_FR
+
	; arrivé au bout ?
	ld hl,wTmpcbb6
	ldi a,(hl)
	sub c
	ld a,(hl)
	sbc b
	jr nc,@scrolled
	ld hl,wTmpcbb5
	ld a,(hl)
	add d
	ldi (hl),a
	jr nc,@scrolled
	ld a,(hl)		; wTmpcbb6
	add $01
	ldi (hl),a
	ld (wGfxRegs1.SCY),a
	ld (wGfxRegs2.SCY),a
	jr nc,@scrolled
	inc (hl)
@scrolled:
	call loadNextLine
	ld hl,wTmpcbb3
	ldi a,(hl)
	sub <CREDITS_PICTURE_FRAME
	ld a,(hl)
	sbc >CREDITS_PICTURE_FRAME
	ret c
	ld hl,wCutsceneState
	inc (hl)
	jp fadeoutToBlack

	; L'écran est noir : la dernière image se charge, un morceau par vblank (sans éteindre l'écran : il
	; deviendrait blanc)
@pictureFade:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld (wTmpcbb8),a
	ld (wGfxRegs1.SCY),a
	ld (wGfxRegs2.SCY),a
	ld hl,wCutsceneState
	inc (hl)
	ret

@pictureLoad:
	ld hl,wTmpcbb8
	ld a,(hl)
	inc (hl)
	ld c,a
	ld b,(@merciPartsEnd-@merciParts)/5
	call isSecond
	jr z,+
	ld b,(@picturePartsEnd-@pictureParts)/5
+
	ld a,c
	cp b
	jr z,@pictureWords
	jr nc,@pictureReady
	add a
	add a
	add c
	ld b,a
	ld hl,@merciParts
	ld c,:imageMerciTiles
	call isSecond
	jr z,+
	ld hl,@pictureParts
	ld c,:imageFinTiles
+
	ld a,b
	rst_addAToHl
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	ldi a,(hl)
	ld b,a
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	jp queueDmaTransfer

	; Après les morceaux : les mots de la photo de famille, dans la langue du jeu (imageFinLetters a ceux de toutes)
@pictureWords:
	call isSecond
	jr nz,@pictureReady
	ldLanguageWord @merciWords
	ld de,$8001
	ldbc IMAGE_MERCI_LETTER_BLOCKS-1, :imageMerciLettersEn
	jp queueDmaTransfer
@merciWords:
	.dw imageMerciLettersEn imageMerciLettersFr imageMerciLettersPt imageMerciLettersDe imageMerciLettersEs

@pictureReady:
	ld hl,imageMerciPalettes
	call isSecond
	jr z,+
	ld hl,imageFinPalettes
+
	ld b,imageFinPalettesEnd-imageFinPalettes	; (la même taille)
	call copyPalettes
	xor a
	ld hl,wTmpcbb3
	ldi (hl),a
	ld (hl),a
	call drawPicture
	ld hl,wCutsceneState
	inc (hl)
	jp fadeinFromBlack

; La destination (bit 0 : la banque de la VRAM), les blocs - 1, la source
@pictureParts:
	.dw $8801
	.db 63
	.dw imageFinTiles
	.dw $8c01
	.db 63
	.dw imageFinTiles+$400
	.dw $9001
	.db 63
	.dw imageFinTiles+$800
	.dw $9401
	.db 63
	.dw imageFinTiles+$c00
	.dw $8000
	.db IMAGE_FIN_SPRITE_BLOCKS-1
	.dw imageFinSprites
	.dw $8001
	.db IMAGE_FIN_LETTER_BLOCKS-1
	.dw imageFinLetters
	.dw $9800
	.db 35
	.dw imageFinMap
	.dw $9801
	.db 35
	.dw imageFinAttributes
@picturePartsEnd:
@merciParts:
	.dw $8801
	.db 63
	.dw imageMerciTiles
	.dw $8c01
	.db 63
	.dw imageMerciTiles+$400
	.dw $9001
	.db 63
	.dw imageMerciTiles+$800
	.dw $9401
	.db 63
	.dw imageMerciTiles+$c00
	; (les 128 dernières : dans l'autre banque)
	.dw $8800
	.db 63
	.dw imageMerciTiles+$1000
	.dw $8c00
	.db 63
	.dw imageMerciTiles+$1400
	.dw $8000
	.db IMAGE_MERCI_SPRITE_BLOCKS-1
	.dw imageMerciSprites
	.dw $9800
	.db 43
	.dw imageMerciMap
	.dw $9801
	.db 43
	.dw imageMerciAttributes
@merciPartsEnd:

	; La dernière image, jusqu'à un bouton (une fois la signature écrite) ou la fin de la reprise suivante
@picture:
	ld hl,wTmpcbb3
	inc (hl)
	jr nz,+
	inc hl
	inc (hl)
+
	call drawPicture
	ld hl,wTmpcbb3
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld bc,-PICTURE_BUTTON
	add hl,bc
	ret nc
	ld bc,-(PICTURE_END-PICTURE_BUTTON)
	add hl,bc
	jr c,+
	ld a,(wKeysJustPressed)
	and BTN_A | BTN_B | BTN_START
	ret z
+
	ld hl,wCutsceneState
	inc (hl)
	ld a,SNDCTRL_MEDIUM_FADEOUT
	call playSound
	jp fadeoutToWhite

	; L'écran est blanc, il le reste : tout en palette 2, blanche (les couleurs du jeu, qui reviennent,
	; coloriaient l'image n'importe comment, le temps d'un second fondu)
@white:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,$02
	ld ($ff00+R_SVBK),a
	ld hl,w2TilesetBgPalettes+2*8
	ld b,6*4
-
	ld a,$ff
	ldi (hl),a
	ld a,$7f
	ldi (hl),a
	dec b
	jr nz,-
	xor a
	ld ($ff00+R_SVBK),a
	ld hl,imageFinBlank
	ld de,$9801
	ld b,35
	ld c,:imageFinBlank
	call queueDmaTransfer
	call clearOam
	ld hl,wCutsceneState
	inc (hl)
	ret

	; Le retour sur la plage (la salle, les sprites communs et la barre d'état se rechargent), la
	; musique de l'île, ou celle de la fête
@back:
	; (les couleurs du jeu, les sprites et la boîte de texte : l'image a pris leur place)
	ld a,PALH_0f
	call loadPaletteHeader
	ld a,PALH_0e
	call loadPaletteHeader
	call clearOam
	ld hl,wCutsceneState
	inc (hl)
	call isSecond
	ld a,MUS_BALLADE_FETE
	jr z,+
	ld a,MUS_BALLADE_ILE
+
	ld (wActiveMusic),a
	call playSound
	ld a,(wActiveGroup)
	or $80
	ld (wWarpDestGroup),a
	ld a,(wActiveRoom)
	ld (wWarpDestRoom),a
	ld a,(wTmpcbbf)
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ret

@done:
	ret

;;
; @param[out]	zflag	C'est le second générique (la salle secrète)
isSecond:
	ld a,(wActiveGroup)
	cp $05
	ret nz
	ld a,(wActiveRoom)
	cp $ef
	ret

;;
; Le texte à écrire, dans la langue du jeu
; @param	bc	Une table de textes, dans l'ordre de wActiveLanguage
setText:
	ld a,(wActiveLanguage)
	ld h,b
	ld l,c
	rst_addDoubleIndex
	ldi a,(hl)
	ld (wTmpcbbb),a
	ld a,(hl)
	ld (wTmpcbbc),a
	ret

;;
; La ligne L (wTmpcbb8) se charge, un pas par image, dès que celle dont elle prend la place (L - CREDITS_SLOTS) est sortie
; de l'écran : défilement >= (L - CREDITS_SLOTS + 1) * 16
loadNextLine:
	ld a,(wTmpcbba)
	rst_jumpTable
	.dw @wait
	.dw @tiles
	.dw @map

@wait:
	ld a,(wTmpcbb8)
	sub CREDITS_SLOTS-1
	ld c,a
	swap a
	and $0f
	ld b,a
	ld a,c
	swap a
	and $f0
	ld c,a			; bc = (L - CREDITS_SLOTS + 1) * 16
	ld hl,wTmpcbb6
	ldi a,(hl)
	sub c
	ld a,(hl)
	sbc b
	ret c
	call drawLine
	jr @step

@tiles:
	call queueLineTiles
@step:
	ld hl,wTmpcbba
	inc (hl)
	ret

@map:
	call queueLineMap

;;
; La ligne suivante, à la place suivante
nextLine:
	xor a
	ld (wTmpcbba),a
	ld hl,wTmpcbb8
	inc (hl)
	inc hl
	inc (hl)		; wTmpcbb9
	ld a,(hl)
	cp CREDITS_SLOTS
	ret c
	ld (hl),$00
	ret

;;
; Dessine la ligne wTmpcbbb-bc du texte dans w7TightLine, et passe à la suivante. Une ligne (tools/make_credits.py) :
; où elle commence, en pixels (bit 7 : en or), ses lettres, 0 ; ou CREDITS_BLANK : vide ; ou CREDITS_END : la fin (on y
; reste : des lignes vides)
drawLine:
	call startLine
; Finit la ligne
finishLine:
	callab tightLineFinish
	xor a
	ld ($ff00+R_SVBK),a
	ret

;;
; Écrit la ligne wTmpcbbb-bc du texte dans w7TightLine, sans la finir (la banque 7 de la WRAM reste ouverte), et passe à
; la suivante
startLine:
	ld a,:w7TightLine
	ld ($ff00+R_SVBK),a
	ld hl,wTmpcbbb
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld de,w7TightLineText
	ldbc :creditsTextFr, CREDITS_LINE_SIZE
	call copyBytesFromBank
	callab tightLineClear
	ld a,(w7TightLineText)
	cp CREDITS_END
	ret z
	ld c,$01
	cp CREDITS_BLANK
	jr z,+
	and $7f
	ld b,a
	callab tightLineWrite
+
	; (c : la longueur de la ligne)
	ld hl,wTmpcbbb
	ld a,(hl)
	add c
	ldi (hl),a
	ret nc
	inc (hl)
	ret

;;
; Les tuiles de la place wTmpcbb9 (bit 0 : la banque de la VRAM)
; @param[out]	de	Leur adresse
getLineTiles:
	ld a,(wTmpcbb9)
	ld hl,lineTiles
	rst_addDoubleIndex
	ldi a,(hl)
	ld e,a
	ld d,(hl)
	ret

; 40 tuiles par ligne ; dans la banque 0, d'abord les plus hautes : le jeu ne recharge pas $8e00-$8f5f après un menu, et la
; progression n'a que neuf lignes
lineTiles:
	.dw $8801 $8a81 $8d01 $8f81 $9201 $9481
	.dw $9480 $9200 $8f80 $8d00 $8a80 $8800

;;
; Copie w7TightLine dans les tuiles de sa place
queueLineTiles:
	call getLineTiles
	ld hl,w7TightLine
	ldbc 40-1, :w7TightLine
	jp queueDmaTransfer

;;
; La carte de la ligne wTmpcbb8 (deux rangées de 32 tuiles, les 20 premières se voient), et ses attributs : la palette
; (1 : en or), la banque de ses tuiles
queueLineMap:
	call getLineTiles
	ld a,:w7TightLine
	ld ($ff00+R_SVBK),a
	; la première tuile : son adresse / 16
	ld a,e
	and $f0
	ld b,a
	ld a,d
	and $0f
	or b
	swap a
	ld hl,w7TightLineMap
	ld b,20
-
	ldi (hl),a
	inc a
	ld c,l
	set 5,l
	dec l
	ldi (hl),a
	inc a
	ld l,c
	dec b
	jr nz,-
	ld a,(w7TightLineText)
	rlca
	and $01
	bit 0,e
	jr z,+
	or $08
+
	ld hl,w7TightLineAttributes
	ld b,64
	call fillMemory
	xor a
	ld ($ff00+R_SVBK),a

	; $9800 + (L & 15) * 64
	ld a,(wTmpcbb8)
	and $0f
	ld d,a
	xor a
	srl d
	rra
	srl d
	rra
	ld e,a
	ld a,d
	add $98
	ld d,a
	push de
	ld hl,w7TightLineMap
	ldbc 4-1, :w7TightLineMap
	call queueDmaTransfer
	pop de
	inc e
	ld hl,w7TightLineAttributes
	ldbc 4-1, :w7TightLineAttributes
	jp queueDmaTransfer

; Les moments de la dernière image (en images depuis son début ; Zelda chante : une note, de l'image
; 128 à 223, puis une autre 256 images plus tard, et ainsi de suite)
.define PICTURE_LEAN	330 ; Marine penche la tête sur l'épaule de Link
.define PICTURE_KISS	540 ; elle se redresse, un bisou, et elle reprend sa place
.define PICTURE_FIN	690 ; « FIN? » ; dans la photo de famille, « FIN! (Je jure) »
.define PICTURE_SIGN	750 ; la signature, « ♥Marine », un sprite toutes les 12 images
.define MERCI_THANKS	200 ; la photo de famille : « Merci! »
.define MERCI_SIGN	300 ; signé Soaresden, un sprite toutes les 12 images
.define MERCI_DOWN	100 ; la caméra descend (tools/make_image_merci.py : DOWN, UP)
.define MERCI_UP	580 ; elle remonte vers le ciel, pour « FIN! »
.define PICTURE_BUTTON	860 ; un bouton : retour au jeu
.define PICTURE_END	2000 ; retour au jeu, sans bouton

;;
; La caméra sur la photo de famille : elle descend de 32 pixels, puis remonte, un pixel toutes les deux images
; @param[out]	a	Le défilement
merciScroll:
	ld bc,MERCI_UP
	call pictureSince
	jr c,@down
	call @half
	ld b,a
	ld a,32
	sub b
	ret
@down:
	ld bc,MERCI_DOWN
	call pictureSince
	ld a,$00
	ret c
	; la moitié des images passées, 32 au plus
@half:
	ld a,h
	or a
	ld a,32
	ret nz
	ld a,l
	srl a
	cp 32
	ret c
	ld a,32
	ret

;;
; La photo de famille : la caméra, les mots (« Merci! », la signature, « FIN! (Je jure) »), ce qui bouge
; (imageMerciMoves : le ballon, le cœur), un feu d'artifice toutes les 64 images ; dans cet ordre : au-delà
; de dix sprites sur une ligne, c'est une étincelle qui manque
drawMerci:
	call clearOam
	call merciScroll
	ld (wGfxRegs1.SCY),a
	ld (wGfxRegs2.SCY),a
	cpl
	inc a
	ld (wTmpcbb5),a		; les sprites suivent
	ldLanguageWord @words
	; (le moment, le dessin ; $ffff : la fin)
@word:
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld b,a
	inc a
	jr z,@sign
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	push hl
	call pictureSince
	jr c,+
	ld h,d
	ld l,e
	call @add
+
	pop hl
	jr @word

	; la signature : un sprite de plus toutes les 12 images (imageMerci_signe1, puis 2...)
@sign:
	ld bc,MERCI_SIGN
	call pictureSince
	jr c,@moving
	ld b,IMAGE_MERCI_SIGN-1
	ld a,h
	or a
	jr nz,@signed
	ld a,l
	ld b,$ff
-
	inc b
	sub 12
	jr nc,-
	ld a,b
	cp IMAGE_MERCI_SIGN-1
	jr c,@signed
	ld b,IMAGE_MERCI_SIGN-1
@signed:
	ld a,b
	ld hl,imageMerciSigns
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	call @add

@moving:
	; ce qui bouge : l'image du chemin = les images passées, modulo sa longueur
	ld hl,imageMerciMoves
@move:
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a			; de = le dessin
	or e
	jr z,@burst
	push de
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld b,a			; bc = le chemin
	ldi a,(hl)
	ld e,a			; e = sa longueur
	inc hl
	push hl
	ld a,(wTmpcbb3)
	ld l,a
	ld a,(wTmpcbb4)
	ld h,a
	ld d,$00
-
	ld a,l
	sub e
	ld l,a
	ld a,h
	sbc d
	ld h,a
	jr nc,-
	add hl,de
	add hl,hl
	add hl,bc
	ldi a,(hl)
	ld b,a
	ld c,(hl)
	pop de
	pop hl			; hl = le dessin
	push de
	ld a,b
	cp $a0
	call nz,@addMoving
	pop hl
	jr @move

@burst:
	ld a,(wTmpcbb3)
	ld l,a
	ld a,(wTmpcbb4)
	ld h,a
	ld a,l
	and $3f
	ld e,a			; e = l'image de ce feu d'artifice
	add hl,hl
	add hl,hl
	ld a,h			; a = son numéro
	or a
	ret z
	and $07
	; 10 octets chacun
	add a
	ld b,a
	add a
	add a
	add b
	ld hl,imageMerciBursts
	rst_addAToHl
	ldi a,(hl)
	ld b,a
	ldi a,(hl)
	ld c,a
	ld a,e
	ld e,$00
	cp 8
	jr c,+
	inc e
	cp 16
	jr c,+
	inc e
	cp 28
	jr c,+
	inc e
	cp 42
	ret nc
+
	ld a,e
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	jr @addMoving

	; (bc : y, x dans l'image)
@add:
	ld bc,$0000
@addMoving:
	ld a,(wTmpcbb5)
	add b
	ld b,a
	jp addSpritesToOam_withOffset


@words:
	.dw @wordsEn @wordsFr @wordsPt @wordsDe @wordsEs
@wordsEn:
	.dw PICTURE_FIN, imageMerci_finEn
	.dw MERCI_THANKS, imageMerci_merciEn
	.dw $ffff
@wordsFr:
	.dw PICTURE_FIN, imageMerci_finFr
	.dw MERCI_THANKS, imageMerci_merciFr
	.dw $ffff
@wordsPt:
	.dw PICTURE_FIN, imageMerci_finPt
	.dw MERCI_THANKS, imageMerci_merciPt
	.dw $ffff
@wordsDe:
	.dw PICTURE_FIN, imageMerci_finDe
	.dw MERCI_THANKS, imageMerci_merciDe
	.dw $ffff
@wordsEs:
	.dw PICTURE_FIN, imageMerci_finEs
	.dw MERCI_THANKS, imageMerci_merciEs
	.dw $ffff

;;
; Les sprites de la dernière image : Zelda, Link et Marine, la signature, FIN ou END, les cœurs, la
; note de Zelda, les deux mouettes
drawPicture:
	call isSecond
	jp z,drawMerci
	call clearOam
	ld hl,@poses
	call @pick
	call addSpritesToOam
	ldLanguageWord @signs
	call @pick
	call nc,addSpritesToOam
	ld bc,PICTURE_FIN
	call pictureSince
	jr c,@hearts
	ldLanguageWord @ends
	call addSpritesToOam

	; les cœurs du bisou : 1 pixel toutes les 3 images, en se balançant
@hearts:
	ld bc,PICTURE_KISS+16
	ld e,88
	call @heart
	ld bc,PICTURE_KISS+50
	ld e,82
	call @heart

	; la note de Zelda, pareil
	ld a,(wTmpcbb3)
	sub 128
	jr c,@gulls
	cp 96
	jr nc,@gulls
	ld l,a
	ld c,62
	ld de,imageFin_note
	call @rise

	; les mouettes : vers la gauche, 1 pixel toutes les 2 images ; elles battent des ailes
@gulls:
	ld a,(wTmpcbb4)
	ld h,a
	ld a,(wTmpcbb3)
	ld l,a
	push hl
	call @swing
	add 30
	ld b,a
	pop hl
	srl h
	rr l
	ld a,190
	sub l
	ld c,a
	push hl
	ld a,l
	call @wings
	call addSpritesToOam_withOffset
	pop hl
	ld a,l
	add 24
	call @swing
	add 14
	ld b,a
	ld a,212
	sub l
	ld c,a
	ld a,l
	add 5
	call @wings
	jp addSpritesToOam_withOffset

; Ce que Marine fait : l'image où ça commence, le dessin
@poses:
	.dw 0, imageFin_couple
	.dw PICTURE_LEAN, imageFin_penche1
	.dw PICTURE_LEAN+12, imageFin_penche2
	.dw PICTURE_KISS, imageFin_penche1
	.dw PICTURE_KISS+10, imageFin_bisou
	.dw PICTURE_KISS+90, imageFin_penche1
	.dw PICTURE_KISS+100, imageFin_penche2
	.dw $ffff
; Dans chaque langue : le mot de la fin, la signature
@ends:
	.dw imageFin_finEn imageFin_finFr imageFin_finPt imageFin_finDe imageFin_finEs
@signs:
	.dw @signEn @signFr @signPt @signDe @signEs
@signEn:
	.dw PICTURE_SIGN, imageFin_signeEn1
	.dw PICTURE_SIGN+12, imageFin_signeEn2
	.dw PICTURE_SIGN+24, imageFin_signeEn3
	.dw PICTURE_SIGN+36, imageFin_signeEn4
	.dw PICTURE_SIGN+48, imageFin_signeEn5
	.dw $ffff
@signFr:
	.dw PICTURE_SIGN, imageFin_signeFr1
	.dw PICTURE_SIGN+12, imageFin_signeFr2
	.dw PICTURE_SIGN+24, imageFin_signeFr3
	.dw PICTURE_SIGN+36, imageFin_signeFr4
	.dw PICTURE_SIGN+48, imageFin_signeFr5
	.dw $ffff
@signPt:
	.dw PICTURE_SIGN, imageFin_signePt1
	.dw PICTURE_SIGN+12, imageFin_signePt2
	.dw PICTURE_SIGN+24, imageFin_signePt3
	.dw PICTURE_SIGN+36, imageFin_signePt4
	.dw PICTURE_SIGN+48, imageFin_signePt5
	.dw $ffff
@signDe:
	.dw PICTURE_SIGN, imageFin_signeDe1
	.dw PICTURE_SIGN+12, imageFin_signeDe2
	.dw PICTURE_SIGN+24, imageFin_signeDe3
	.dw PICTURE_SIGN+36, imageFin_signeDe4
	.dw PICTURE_SIGN+48, imageFin_signeDe5
	.dw $ffff
@signEs:
	.dw PICTURE_SIGN, imageFin_signeEs1
	.dw PICTURE_SIGN+12, imageFin_signeEs2
	.dw PICTURE_SIGN+24, imageFin_signeEs3
	.dw PICTURE_SIGN+36, imageFin_signeEs4
	.dw PICTURE_SIGN+48, imageFin_signeEs5
	.dw $ffff

; @param	hl	Une table comme celles-là
; @param[out]	hl	Le dernier dessin commencé
; @param[out]	cflag	Aucun
@pick:
	ld a,(wTmpcbb3)
	ld c,a
	ld a,(wTmpcbb4)
	ld b,a
	ld de,$0000
-
	ld a,c
	sub (hl)
	inc hl
	ld a,b
	sbc (hl)
	inc hl
	jr c,+
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	jr -
+
	ld h,d
	ld l,e
	ld a,d
	or e
	ret nz
	scf
	ret

; @param	bc	Le moment où ce cœur part
; @param	e	x
@heart:
	call pictureSince
	ret c
	ld a,h
	or a
	ret nz
	ld a,l
	cp 96
	ret nc
	ld c,e
	ld de,imageFin_coeur
	; (la suite : @rise)

; Un sprite qui monte, de y = 66 à y = 34
; @param	l	Le compteur (0-95)
; @param	c	x
; @param	de	Le sprite
@rise:
	ld a,l
	ld b,66
-
	sub 3
	jr c,+
	dec b
	jr -
+
	ld a,l
	call @swing
	add c
	ld c,a
	ld h,d
	ld l,e
	jp addSpritesToOam_withOffset

; @param	a	Un compteur
; @param[out]	hl	Les ailes en haut ou en bas
@wings:
	and $10
	ld hl,imageFin_gull1
	ret z
	ld hl,imageFin_gull2
	ret

; @param	a	Un compteur
; @param[out]	a	0 à 3 (un balancement ; garde bc, de et hl)
@swing:
	push hl
	swap a
	and $07
	ld hl,@swingTable
	rst_addAToHl
	ld a,(hl)
	pop hl
	ret
@swingTable:
	.db 0 1 2 3 3 2 1 0

;;
; @param	bc	Un moment
; @param[out]	hl	Les images depuis ce moment
; @param[out]	cflag	Pas encore
pictureSince:
	ld a,(wTmpcbb3)
	sub c
	ld l,a
	ld a,(wTmpcbb4)
	sbc b
	ld h,a
	ret

;;
; Les couleurs : le fond noir ; palette 0 les noms en blanc, palette 1 les titres en or (les
; palettes « de base », w2TilesetBgPalettes : le fondu part de là)
setPalettes:
	ld hl,creditsColors
	ld b,16

;;
; @param	hl	Des couleurs
; @param	b	Le nombre d'octets, depuis la palette 0 du décor (les sprites : 64 octets plus loin)
copyPalettes:
	ld a,$02
	ld ($ff00+R_SVBK),a
	ld de,w2TilesetBgPalettes
-
	ldi a,(hl)
	ld (de),a
	inc de
	dec b
	jr nz,-
	xor a
	ld ($ff00+R_SVBK),a
	ret

creditsColors:
	m_RGB16 $00 $00 $00
	m_RGB16 $08 $08 $0a
	m_RGB16 $14 $14 $16
	m_RGB16 $1f $1f $1f
	m_RGB16 $00 $00 $00
	m_RGB16 $0a $07 $02
	m_RGB16 $18 $12 $04
	m_RGB16 $1f $19 $08

;;
; BALLADE: la progression (MENU_BALLADE_PROGRESS, un menu du jeu).
; La 4e page du menu : après la 3e, Select (ou B). balladeTracker.count compte (wTmpcbb3 : couplets, cœurs,
; quarts, objets, anneaux, coffres, chanson, pour cent). Un écran noir : le titre en or, une ligne par sorte
; (le nombre, son maximum), le total ; Select : la page des options (MENU_BALLADE_REGLAGES, qui passe aussi par ici) ; A, B ou Start : retour au jeu.
; Jamais une téléportation sur place pour refermer un écran : elle recharge la salle, et un mini-boss repartirait
; de zéro, portes déjà fermées, Link figé pour toujours.
; Les libellés : tools/make_credits.py (progressTextFr...), écrits comme les lignes du générique ; neuf lignes, tout l'écran.
; wTmpcbbd : la ligne.
progress:
	ld a,(wOpenedMenuType)
	cp MENU_BALLADE_REGLAGES
	jr nz,+
	jpab balladeReglages.main
+
	ld a,(wMenuActiveState)
	or a
	jp nz,@wait

	call disableLcd
	call clearOam
	call stopTextThread
	callab balladeTracker.count
	ld bc,@texts
	call setText
	xor a
	ld (wTmpcbbd),a
@line:
	call startLine
	call @numbers
	call finishLine
	; (wTmpcbb8 et wTmpcbb9 sont aussi des nombres comptés : ils prennent le numéro de la ligne, le temps de la copier)
	ld hl,wTmpcbb8
	ldi a,(hl)
	ld b,a
	ld c,(hl)
	push bc
	ld a,(wTmpcbbd)
	ldd (hl),a
	ld (hl),a
	call queueLineTiles
	call queueLineMap
	pop bc
	ld hl,wTmpcbb8
	ld a,b
	ldi (hl),a
	ld (hl),c
	ld hl,wTmpcbbd
	inc (hl)
	ld a,(hl)
	cp 9
	jr c,@line
	call setPalettes
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld hl,wMenuActiveState
	inc (hl)
	jp fastFadeinFromWhite

@texts:
	.dw progressTextEn progressTextFr progressTextPt progressTextDe progressTextEs

; Les nombres de la ligne wTmpcbbd : rien sur le titre ; une sorte : son compte, « / », son maximum ; le total : « % »
@numbers:
	ld a,(wTmpcbbd)
	or a
	ret z
	ld hl,wTmpcbb3-1
	rst_addAToHl
	ld a,(hl)
	ld hl,w7TightLineText+$80
	push hl
	call numberText
	pop hl
	; aligné à droite sur PROGRESS_SLASH_X
	ld c,l
	callab tightLineWidth
	ld a,PROGRESS_SLASH_X
	sub b
	ld b,a
	ld c,<w7TightLineText+$80
	callab tightLineWrite
	ld hl,w7TightLineText+$80
	ld a,(wTmpcbbd)
	cp 8
	jr z,@percent
	ld (hl),'/'
	inc l
	push hl
	ld hl,@maximums-1
	rst_addAToHl
	ld a,(hl)
	pop hl
	call numberText
	jr +
@percent:
	ld (hl),'%'
	inc l
	ld (hl),$00
+
	ldbc PROGRESS_SLASH_X, <w7TightLineText+$80
	callab tightLineWrite
	ret

; Le maximum de chaque sorte (balladeTracker.s)
@maximums:
	.db 8, 12, BALLADE_TRACKER_HEARTS, 18, 5, BALLADE_TRACKER_CHESTS, 1

	; Select : la page des options ; A, B ou Start : on revient au jeu (comme closeMenu, bank2.s)
@wait:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wKeysJustPressed)
	bit BTN_BIT_SELECT,a
	jr nz,@options
	and BTN_A | BTN_B | BTN_START
	ret z
	ld hl,wMenuLoadState
	inc (hl)
	ld a,SND_CLOSEMENU
	call playSound
	jp fastFadeoutToWhite

@options:
	ld a,MENU_BALLADE_REGLAGES
	ld (wOpenedMenuType),a
	xor a
	ld (wMenuActiveState),a
	ld a,SND_OPENMENU
	jp playSound

;;
; Écrit un nombre en lettres
; @param	a	Le nombre
; @param	hl	Où (suivi de 0)
numberText:
	ld c,$00		; (pas de zéro devant)
	ld b,100
	call @digit
	ld b,10
	call @digit
	add '0'
	ldi (hl),a
	ld (hl),$00
	ret

; Le chiffre a / b ; rend le reste dans a
@digit:
	ld e,$ff
-
	inc e
	sub b
	jr nc,-
	add b
	ld d,a
	ld a,e
	or c
	jr z,+
	ld c,$10		; (un chiffre est écrit : les zéros suivants aussi)
	ld a,e
	add '0'
	ldi (hl),a
+
	ld a,d
	ret

.include "code/ages/balladeCreditsData.s"
.include "code/ages/balladeImageFinData.s"
.include "code/ages/balladeImageMerciData.s"
