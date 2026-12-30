; ==================================================================================================
; BALLADE: le sound test de la salle secrète, en plein écran : les musiques à gauche, les bruitages à droite.
; Les deux appareils de la salle (balladeObjects.easterJukebox) l'ouvrent, chacun dans sa colonne : c'est le menu de voyage
; (MENU_BALLADE_VOYAGE ; la banque 2 est pleine) qui passe la main ici.
; Gauche / Droite : l'autre colonne ; Haut / Bas : un son ; A : l'écouter (son triangle devient un carré), ou l'arrêter ; B ou
; Start : retour dans la salle. La musique choisie y continue ; arrêtée, celle de la salle revient.
;
; Une ligne : ▶, un petit dessin (des sprites, @drawPictures), un nom : une ou deux lignes de la petite police (@drawName),
; dessinées quand il arrive à l'écran. Seize places dans la banque 1, huit par colonne, le son n dans la place n modulo 8 :
; 16 tuiles pour le nom, 8 pour le dessin. Une seule chose par image : la carte, ou un nom et son dessin.
; La police, les numéros, les couleurs, les dessins, les noms : tools/make_sons.py (balladeSons{Data,Gfx}.s, Dessins0 et 1, et
; Fr, En, Pt, De, Es).
; ==================================================================================================
.define sonsColumn wMenuUnionStart	; 0 les musiques, 1 les bruitages
.define sonsCursor wMenuUnionStart+1	; (2 octets, un par colonne) le son choisi
.define sonsScroll wMenuUnionStart+3	; (2 octets) le premier à l'écran
.define sonsPlaying wMenuUnionStart+5	; (2 octets) celui qu'on entend ; $ff : aucun
.define sonsDirty wMenuUnionStart+7	; la carte est à refaire : 1, tout de suite ; 2, quand il ne manque plus de nom
.define sonsWait wMenuUnionStart+8	; le temps qu'un bruitage commence
.define sonsSlots w4Filler5		; (16 octets) le son dans chaque place ; $ff : rien
.define sonsList w4Filler5+$10		; (17 octets) les sprites d'un dessin
.define sonsName w7TextGfxBuffer	; ($100 octets) les tuiles du nom qu'on dessine
.define sonsLetters w7TextGfxBuffer+$100	; ses lettres
.define SONS_LETTERS_MAX 40

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jp nz,@run

	ld hl,wMenuUnionStart
	ld b,$09
	call clearMemory
	; (un menu baisse la musique : ici, on l'écoute)
	ld a,$03
	call setMusicVolume
	ld a,:sonsSlots
	ld ($ff00+R_SVBK),a
	ld hl,sonsSlots
	ld b,$10
	ld a,$ff
-
	ldi (hl),a
	dec b
	jr nz,-
	ld (sonsPlaying+1),a
	; la colonne de l'appareil
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.subid
	ld a,(hl)
	cp $4a
	jr nz,+
	ld a,$01
	ld (sonsColumn),a
+
	; la musique qui joue déjà
	ld a,(wActiveMusic)
	ld c,a
	ld hl,sonsMusics
	ld b,$00
-
	ldi a,(hl)
	cp c
	jr z,+
	inc b
	ld a,b
	cp SONS_MUSICS
	jr c,-
	ld b,$ff
+
	ld a,b
	ld (sonsPlaying),a

	call disableLcd
	ld hl,sonsSprites
	ld de,$8000
	ldbc SONS_SPRITE_BLOCKS-1, :sonsSprites
	call queueDmaTransfer
	ldLanguageWord @tiles
	ld de,$8800
	ldbc SONS_TITLE_BLOCKS-1, :sonsTilesEn
	call queueDmaTransfer
-
	call @loadName
	jr nz,-
	call @drawMap
	call @loadPalettes
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld hl,wMenuActiveState
	inc (hl)
	call @drawSprites
	jp fastFadeinFromWhite

@run:
	call @drawSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call @watch
	; la carte, ou un nom qui manque (quand ils sont tous là : la carte, qui les montre)
	ld a,(sonsDirty)
	dec a
	jr z,@map
	call @loadName
	ld a,$02
	jr nz,+
	ld a,(sonsDirty)
	or a
	jr z,@input
@map:
	call @drawMap
	xor a
+
	ld (sonsDirty),a

@input:
	ld a,(wKeysJustPressed)
	bit BTN_BIT_A,a
	jp nz,@play
	and BTN_B | BTN_START
	jp nz,@close
	call getInputWithAutofire
	ld c,a
	and BTN_LEFT | BTN_RIGHT
	jr z,@vertical
	; l'autre colonne
	and BTN_RIGHT
	jr z,+
	ld a,$01
+
	ld hl,sonsColumn
	cp (hl)
	ret z
	ld (hl),a
	jr @moved

@vertical:
	; hl : le son choisi dans cette colonne ; e : combien elle en a
	ld a,(sonsColumn)
	ld e,a
	ld d,$00
	ld hl,@counts
	add hl,de
	ld b,(hl)
	ld hl,sonsCursor
	add hl,de
	ld e,b
	ld a,(hl)
	bit BTN_BIT_DOWN,c
	jr nz,@down
	bit BTN_BIT_UP,c
	ret z
	or a
	jr nz,+
	ld a,e
+
	dec a
	jr @move
@down:
	inc a
	cp e
	jr c,@move
	xor a
@move:
	ldi (hl),a
	inc l
	; la liste suit
	cp (hl)
	jr nc,+
	ld (hl),a
+
	sub $07
	jr c,@moved
	cp (hl)
	jr c,@moved
	ld (hl),a

@moved:
	ld a,$01
	ld (sonsDirty),a
	; (sans couper le bruitage qu'on écoute)
	ld a,(sonsPlaying+1)
	inc a
	ret nz
	ld a,SND_MENU_MOVE
	jp playSound

@counts:
	.db SONS_MUSICS SONS_SFX

; A : jouer, ou arrêter
@play:
	ld a,$01
	ld (sonsDirty),a
	ld a,(sonsColumn)
	ld e,a
	ld d,$00
	ld hl,sonsCursor
	add hl,de
	ld b,(hl)
	ld hl,sonsPlaying
	add hl,de
	ld a,(hl)
	cp b
	jr z,@stop
	ld (hl),b
	ld a,e
	or a
	jr nz,+
	ld a,b
	ld hl,sonsMusics
	rst_addAToHl
	ld a,(hl)
	ld (wActiveMusic2),a
	ld (wActiveMusic),a
	jp playSound
+
	ld a,$04
	ld (sonsWait),a
	ld a,SNDCTRL_STOPSFX
	call playSound
	ld a,b
	ld hl,sonsSfx
	rst_addAToHl
	ld a,(hl)
	jp playSound
@stop:
	ld (hl),$ff
	ld a,e
	or a
	ld a,SNDCTRL_STOPSFX
	jr nz,+
	ld a,$ff
	ld (wActiveMusic),a
	ld a,SNDCTRL_STOPMUSIC
+
	jp playSound

@close:
	; (il y en a un qui ne finit jamais)
	ld a,SNDCTRL_STOPSFX
	call playSound
	ld a,(sonsPlaying)
	inc a
	jr nz,+
	call loadScreenMusic
	callab bank1.checkPlayRoomMusic
+
	xor a
	ld (wcbaa+1),a
	ld a,SND_CLOSEMENU
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	jp fastFadeoutToWhite

;;
; Le bruitage est fini (ses quatre voies se taisent) : son triangle revient
@watch:
	ld a,(sonsPlaying+1)
	inc a
	ret z
	ld hl,sonsWait
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	ld hl,wChannelsEnabled+2
	ldi a,(hl)
	or (hl)
	inc l
	inc l
	or (hl)
	inc l
	inc l
	or (hl)
	ret nz
	dec a
	ld (sonsPlaying+1),a
	ld a,$01
	ld (sonsDirty),a
	ret

;;
; Le son d'une case de l'écran, et sa place (la banque 4 est là)
; @param	c	La case : la ligne (0-7), + 8 dans la colonne des bruitages
; @param[out]	b	Le son
; @param[out]	hl	Ce qu'il y a dans sa place (l : la place, 0-15)
@getCell:
	ld hl,sonsScroll
	bit 3,c
	jr z,+
	inc l
+
	ld a,c
	and $07
	add (hl)
	ld b,a
	and $07
	ld l,a
	ld a,c
	and $08
	or l
	ld l,a
	ld h,>sonsSlots
	ret

;;
; Le dessin d'un son
; @param	b	Le son
; @param	c	Sa case
; @param[out]	a	Lequel
@getPicture:
	ld a,b
	bit 3,c
	jr z,+
	add SONS_MUSICS
+
	ld hl,sonsPictures
	rst_addAToHl
	ld a,(hl)
	ret

;;
; Dessiner le premier nom qui manque, et charger son dessin
; @param[out]	zflag	Il n'en manque pas
@loadName:
	ld a,:sonsSlots
	ld ($ff00+R_SVBK),a
	ld c,$00
-
	call @getCell
	ld a,(hl)
	cp b
	jr nz,@@load
	inc c
	ld a,c
	cp $10
	jr c,-
	xor a
	ret
@@load:
	ld (hl),b
	ld a,l
	push af
	; le dessin : $8000 + place * 128, banque 1
	push bc
	rrca
	ld d,a
	and $80
	inc a
	ld e,a
	ld a,d
	and $07
	add $80
	ld d,a
	push de
	call @getPicture
	ld c,:sonsPictureTiles0
	ld de,sonsPictureTiles0
	cp SONS_PICTURES_0
	jr c,+
	sub SONS_PICTURES_0
	ld c,:sonsPictureTiles1
	ld de,sonsPictureTiles1
+
	; (128 octets par dessin)
	ld h,a
	xor a
	srl h
	rra
	ld l,a
	add hl,de
	pop de
	ld b,$07
	call queueDmaTransfer
	pop bc
	; les noms : les musiques, puis les bruitages
	ld a,b
	bit 3,c
	jr z,+
	add SONS_MUSICS
+
	call @drawName
	; le trait entre les colonnes : le dernier pixel des noms de gauche
	pop af
	push af
	bit 3,a
	jr nz,@@noEdge
	ld a,:sonsName
	ld ($ff00+R_SVBK),a
	ld hl,sonsName+$60
	call @@edge
	ld l,$e0
	call @@edge
@@noEdge:
	; la place : $8800 + place * 256, banque 1
	pop af
	add $88
	ld d,a
	ld e,$01
	ld hl,sonsName
	ldbc $0f, :sonsName
	call queueDmaTransfer
	or $01
	ret

@@edge:
	ld b,$08
-
	set 0,(hl)
	inc l
	inc l
	dec b
	jr nz,-
	ret

;;
; Un nom : sept tuiles, puis, huit tuiles plus loin, les sept du dessous
; @param	a	Lequel
@drawName:
	push af
	ld a,:sonsName
	ld ($ff00+R_SVBK),a
	ld hl,sonsName
	ld b,$00
	call clearMemory
	pop af
	ld e,a
	ld d,$00
	ldLanguagePointer @names
	add hl,de
	add hl,de
	; son adresse, puis ses lettres (dans la banque de la langue)
	ld b,c
	push bc
	ld c,$02
	ld de,sonsLetters
	call copyBytesFromBank
	pop bc
	ld hl,sonsLetters
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld c,SONS_LETTERS_MAX
	ld de,sonsLetters
	call copyBytesFromBank

	; hFF8B : où l'on écrit, en pixels ; hFF8C : l'octet de la première rangée (le 2e plan : la couleur 2)
	ld de,sonsLetters
	ld a,(de)
	inc e
	ldh (<hFF8C),a
	xor a
	ldh (<hFF8B),a
@@letter:
	ld a,(de)
	inc e
	cp $ff
	ret z
	cp SONS_NEWLINE
	jr nz,+
	xor a
	ldh (<hFF8B),a
	ld a,$81
	ldh (<hFF8C),a
	jr @@letter
+
	push de
	ldh (<hFF8E),a
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	ld de,sonsFont
	add hl,de
	ld d,h
	ld e,l
	ldh a,(<hFF8B)
	ld b,a
	and $07
	ldh (<hFF8D),a
	ld a,b
	and $38
	add a
	ld b,a
	ldh a,(<hFF8C)
	add b
	ld l,a
	ld h,>sonsName
	ld c,$08
@@row:
	ld a,(de)
	inc de
	push bc
	ld b,a
	ld c,$00
	ldh a,(<hFF8D)
	or a
	jr z,+
-
	srl b
	rr c
	dec a
	jr nz,-
+
	ld a,(hl)
	or b
	ld (hl),a
	; ce qui dépasse, dans la tuile d'à côté
	ld a,c
	or a
	jr z,+
	ld a,l
	add $10
	ld l,a
	ld a,(hl)
	or c
	ld (hl),a
	ld a,l
	sub $10
	ld l,a
+
	pop bc
	; la rangée suivante ; au bout de la tuile, celle du dessous
	inc l
	inc l
	ld a,l
	and $0f
	dec a
	jr nz,+
	ld a,l
	add $70
	ld l,a
+
	dec c
	jr nz,@@row
	ld hl,sonsWidths
	ldh a,(<hFF8E)
	rst_addAToHl
	ldh a,(<hFF8B)
	add (hl)
	ldh (<hFF8B),a
	pop de
	jr @@letter

; Dans chaque langue (wActiveLanguage) : les tuiles des titres, leur carte, les noms
@tiles:
	.dw sonsTilesEn sonsTilesFr sonsTilesPt sonsTilesDe sonsTilesEs
@titleMaps:
	.dw sonsTitleMapEn sonsTitleMapFr sonsTitleMapPt sonsTitleMapDe sonsTitleMapEs
@names:
	Pointer3Byte sonsNamesEn
	Pointer3Byte sonsNamesFr
	Pointer3Byte sonsNamesPt
	Pointer3Byte sonsNamesDe
	Pointer3Byte sonsNamesEs

;;
; La carte (w4TileMap) et les palettes (w4AttributeMap), puis à l'écran
@drawMap:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ldLanguageWord @titleMaps
	ld de,w4TileMap
	ld b,20
	call copyMemory
	ld de,w4TileMap+$20
	ld b,20
	call copyMemory
	; le titre de l'autre colonne est plus pâle
	ld hl,w4AttributeMap
	call @@title
	ld hl,w4AttributeMap+$20
	call @@title

	ld c,$00
@@cell:
	; hl : sa place dans la carte ((la ligne + 1) * 64, + 10 à droite)
	ld a,c
	and $07
	inc a
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	bit 3,c
	jr z,+
	ld a,10
	add l
	ld l,a
+
	push hl
	call @getCell
	; hFF8C, hFF8D : la 1re tuile du nom, le pas ; hFF8B : sa banque ; un nom pas encore dessiné : du vide
	ld a,(hl)
	cp b
	ld a,l
	ld de,SONS_BLANK
	ld h,d
	jr nz,+
	swap a
	xor $80
	ld e,a
	ld d,$01
	ld h,$08
+
	ld a,h
	ldh (<hFF8B),a
	ld a,e
	ldh (<hFF8C),a
	ld a,d
	ldh (<hFF8D),a
	; e : jouer ou arrêter ; b : la palette (celui qu'on a choisi, celui qu'on entend, les autres)
	ld a,c
	and $08
	swap a
	rlca
	ld l,a
	ld h,$00
	push hl
	ld de,sonsPlaying
	add hl,de
	ld a,(hl)
	cp b
	ldde $01, SONS_PLAY
	jr nz,+
	ldde $03, SONS_STOP
+
	pop hl
	ld a,(sonsColumn)
	cp l
	jr nz,+
	push de
	ld de,sonsCursor
	add hl,de
	pop de
	ld a,(hl)
	cp b
	jr nz,+
	ld d,$02
+
	ld b,d
	pop hl
	push hl
	push de
	ld de,w4AttributeMap
	add hl,de
	call @@attributes
	call @@attributes
	pop de
	pop hl
	push bc
	ld a,h
	add >w4TileMap
	ld h,a
	ld b,e
	call @@tiles
	inc b
	call @@tiles
	pop bc
	inc c
	ld a,c
	cp $10
	jp c,@@cell
	ld a,UNCMP_GFXH_12
	jp loadUncompressedGfxHeader

; Dix cases de chaque côté : la palette 0 pour la colonne où l'on est, 4 pour l'autre
@@title:
	ld a,(sonsColumn)
	or a
	ldde $00, $04
	jr z,+
	ldde $04, $00
+
	ld a,d
	call +
	ld a,e
+
	ld b,10
-
	ldi (hl),a
	dec b
	jr nz,-
	ret

; Une rangée : le triangle, la place du dessin, les sept cases du nom ; b : la palette
@@attributes:
	ld a,b
	ldi (hl),a
	ldi (hl),a
	ldi (hl),a
	ldh a,(<hFF8B)
	or b
	ld e,$07
-
	ldi (hl),a
	dec e
	jr nz,-
	ld a,$20-10
	rst_addAToHl
	ret

; b : la tuile du triangle
@@tiles:
	ld a,b
	ldi (hl),a
	ld a,SONS_BLANK
	ldi (hl),a
	ldi (hl),a
	ldh a,(<hFF8D)
	ld d,a
	ldh a,(<hFF8C)
	ld e,$07
-
	ldi (hl),a
	add d
	dec e
	jr nz,-
	; (la rangée du dessous : huit tuiles après)
	add d
	ldh (<hFF8C),a
	ld a,$20-10
	rst_addAToHl
	ret

;;
; Les dessins, et une flèche de chaque côté du titre d'une colonne s'il y en a d'autres par là
@drawSprites:
	ld a,:sonsSlots
	ld ($ff00+R_SVBK),a
	ld c,$00
@@cell:
	push bc
	call @getCell
	ld a,(hl)
	cp b
	call z,@@picture
	pop bc
	inc c
	ld a,c
	cp $10
	jr c,@@cell

	ld a,(wFrameCounter)
	and $20
	ret z
	ld e,$00
@@column:
	ld d,$00
	ld hl,sonsScroll
	add hl,de
	ld a,(hl)
	push af
	or a
	ld hl,sons_haut
	call nz,@@arrow
	ld d,$00
	ld hl,@@last
	add hl,de
	pop af
	cp (hl)
	ld hl,sons_bas
	call c,@@arrow
	inc e
	ld a,e
	cp $02
	jr c,@@column
	ret

@@arrow:
	push de
	ldbc 0, 0
	bit 0,e
	jr z,+
	ld c,80
+
	call addSpritesToOam_withOffset
	pop de
	ret

@@last:
	.db SONS_MUSICS-8 SONS_SFX-8

; b : le son ; c : la case ; l : la place
@@picture:
	; (sa première tuile : place * 8)
	ld a,l
	add a
	add a
	add a
	ldh (<hFF8C),a
	call @getPicture
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	ld de,sonsPictureSprites
	add hl,de
	ld d,h
	ld e,l
	ld hl,sonsList
	xor a
	ldi (hl),a
	ld b,$04
@@sprite:
	ld a,(de)
	inc de
	or a
	jr z,@@put
	push de
	ld e,a
	ld a,(sonsList)
	inc a
	ld (sonsList),a
	ld a,$10
	ldi (hl),a
	ld a,e
	and $10
	rrca
	add 8+SONS_PICTURE_X
	ldi (hl),a
	ldh a,(<hFF8C)
	ldi (hl),a
	add $02
	ldh (<hFF8C),a
	ld a,e
	and $07
	or $08
	ldi (hl),a
	pop de
	dec b
	jr nz,@@sprite
@@put:
	; (les lignes commencent sous les titres)
	ld a,c
	and $07
	inc a
	swap a
	ld b,a
	ld a,c
	and $08
	ld c,a
	jr z,+
	ld c,80
+
	ld hl,sonsList
	jp addSpritesToOam_withOffset

;;
; Les couleurs, dans les palettes « de base » (le fondu part de là)
@loadPalettes:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,sonsBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$28
	call copyMemory
	ld hl,sonsSpritePalettes
	ld de,w2TilesetSprPalettes
	ld b,$40
	jp copyMemory

.include "code/ages/balladeSonsData.s"
