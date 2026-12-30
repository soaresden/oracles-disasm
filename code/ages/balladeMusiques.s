; ==================================================================================================
; BALLADE: la liste des musiques, en plein écran.
; Zelda, en visite (balladeFin.zeldaVisit), l'ouvre : c'est le menu de voyage
; (MENU_BALLADE_VOYAGE ; la banque 2 est pleine) qui passe la main ici quand l'objet est elle.
; Le premier choix, « Comme d'habitude » : plus rien de choisi, la musique du lieu revient.
; Haut / Bas : l'air ; Gauche / Droite : cinq d'un coup ; A : écouter ; B, Start ou Select : retour sur
; l'île, et la chanson continue :
; wBalladeSong remplace la musique de l'île, dehors et chez Marine (roomMusic), jusqu'à ce
; qu'on reprenne le bateau.
;
; L'ocarina de Zelda (offert quand ses 20 picross sont finis : balladeFin.zeldaVisit) ouvre la même liste
; n'importe où : la chanson choisie
; suit alors Link partout, même la console rallumée, jusqu'à « Comme d'habitude ».
; Et Select, dans un picross (balladePicross.s ; var38 de Zelda : + $80) : la chanson n'est que pour les
; picross, et B y retourne.
;
; Les 34 noms ne tiennent pas ensemble en mémoire vidéo : huit places de 32 tuiles (banque 1), l'air n
; va dans la place n modulo 8. Une seule chose par image : la carte, ou deux noms (1 Ko). Un nom pas
; encore copié est une ligne vide : jamais une place à l'écran pendant qu'on la remplit.
; Les images, les numéros : tools/make_musiques.py (balladeMusiques{Data,Gfx}.s, et les noms : Fr, En, Pt, De, Es).
; ==================================================================================================
.define musicCursor wMenuUnionStart	; l'air choisi (0-33)
.define musicScroll wMenuUnionStart+1	; le premier air à l'écran (0-26)
.define musicPlaying wMenuUnionStart+2	; l'air qu'on écoute ; $ff : aucun de la liste
.define musicDirty wMenuUnionStart+3	; la carte est à refaire
.define musicSlots wMenuUnionStart+4	; (8 octets) l'air dans chaque place ; $ff : rien
.define musicRow wMenuUnionStart+12	; la ligne qu'on dessine
.define musicLeaving wMenuUnionStart+13	; on retourne au picross

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jp nz,@run

	; (un picross s'est peut-être servi de cette mémoire)
	ld hl,wMenuUnionStart
	ld b,$10
	call clearMemory
	; (un menu baisse la musique : ici, on l'écoute)
	ld a,$03
	call setMusicVolume
	ld hl,musicSlots
	ld b,$08
	ld a,$ff
-
	ldi (hl),a
	dec b
	jr nz,-
	; rien de choisi : « Comme d'habitude » ; sinon, l'air qui joue
	call @fromPicross
	jr nz,+
	ld a,(wBalladeSong)
	or a
	jr z,@found
+
	ld a,(wActiveMusic)
	ld c,a
	ld hl,musicNumbers
	ld b,$00
-
	ldi a,(hl)
	cp c
	jr z,+
	inc b
	ld a,b
	cp MUSIC_COUNT
	jr c,-
	ld b,$ff
+
	ld a,b
@found:
	ld (musicPlaying),a

	call disableLcd
	ld hl,musicSprites
	ld de,$8000
	ldbc MUSIC_SPRITE_BLOCKS-1, :musicSprites
	call queueDmaTransfer
	ldLanguageWord @titles
	ld de,$8800
	ldbc MUSIC_TITLE_BLOCKS-1, :musicTitleEn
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
	ld a,(musicLeaving)
	or a
	jp nz,@toPicross
	; la carte, ou deux noms qui manquent (puis la carte, qui les montre)
	ld hl,musicDirty
	ld a,(hl)
	or a
	jr z,+
	ld (hl),$00
	call @drawMap
	jr @input
+
	call @loadName
	jr z,@input
	call @loadName
	ld a,$01
	ld (musicDirty),a

@input:
	call getInputWithAutofire
	ld c,a
	and BTN_B | BTN_START | BTN_SELECT
	jp nz,@close
	bit BTN_BIT_A,c
	jr nz,@play
	ld a,(musicCursor)
	bit BTN_BIT_DOWN,c
	jr nz,@down
	bit BTN_BIT_UP,c
	jr nz,@up
	bit BTN_BIT_RIGHT,c
	jr nz,@right
	bit BTN_BIT_LEFT,c
	ret z
	; Gauche : cinq plus haut
	sub $05
	jr nc,@move
	xor a
	jr @move
@right:
	add $05
	cp MUSIC_COUNT
	jr c,@move
	ld a,MUSIC_COUNT-1
	jr @move
@down:
	inc a
	cp MUSIC_COUNT
	jr c,@move
	xor a
	jr @move
@up:
	sub $01
	jr nc,@move
	ld a,MUSIC_COUNT-1
@move:
	ld hl,musicCursor
	cp (hl)
	ret z
	ldi (hl),a
	; la liste suit
	cp (hl)
	jr nc,+
	ld (hl),a
+
	sub $07
	jr c,+
	cp (hl)
	jr c,+
	ld (hl),a
+
	ld a,$01
	ld (musicDirty),a
	ld a,SND_MENU_MOVE
	jp playSound

@play:
	ld a,$01
	ld (musicDirty),a
	ld a,(musicCursor)
	ld (musicPlaying),a
	ld hl,musicNumbers
	rst_addAToHl
	ld b,(hl)
	call @fromPicross
	ld a,b
	jr nz,@@picross
	ld (wBalladeSong),a
	or a
	jr z,@@place
	ld (wActiveMusic2),a
@@now:
	ld (wActiveMusic),a
	jp playSound
@@picross:
	; (d'habitude, c'est la berceuse)
	or a
	jr nz,@@now
	ld a,MUS_BALLADE_PICROSS
	jr @@now
@@place:
	; la musique de cet endroit
	call loadScreenMusic
	callab bank1.checkPlayRoomMusic
	ret

;;
; @param[out]	zflag	nz : la liste est ouverte depuis un picross (b, de gardés)
@fromPicross:
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	cp FIRST_INTERACTION_INDEX
	jr c,+
	ld h,a
	ld l,Interaction.var38
	bit 7,(hl)
	ret
+
	xor a
	ret

; De retour au picross, l'écran déjà blanc (balladeVoyage.main passe la main à balladePicross.main)
@toPicross:
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var38
	res 7,(hl)
	set 6,(hl)
	xor a
	ld (wMenuActiveState),a
	ret

@close:
	call @fromPicross
	jr z,+
	ld a,$01
	ld (musicLeaving),a
	ld a,SND_CLOSEMENU
	call playSound
	jp fastFadeoutToWhite
+
	xor a
	ld (wcbaa+1),a
	ld a,SND_CLOSEMENU
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	jp fastFadeoutToWhite

;;
; L'air d'une ligne, et sa place
; @param	c	La ligne (0-7)
; @param[out]	b	L'air
; @param[out]	a	Sa place (0-7)
; @param[out]	hl	Ce qu'il y a dans cette place
@getRow:
	ld a,(musicScroll)
	add c
	ld b,a
	and $07
	ld hl,musicSlots
	rst_addAToHl
	ld a,b
	and $07
	ret

;;
; Copier le premier nom qui manque
; @param[out]	zflag	Il n'en manque pas
@loadName:
	ld c,$00
-
	call @getRow
	ld a,(hl)
	cp b
	jr nz,@@load
	inc c
	ld a,c
	cp $08
	jr c,-
	xor a
	ret
@@load:
	ld (hl),b
	; la place : $8800 + place * 512, banque 1
	ld a,b
	and $07
	add a
	add $88
	ld d,a
	ld e,$01
	; le nom : l'air * 512 ; à partir du 33e, ils sont avec les dessins
	ld a,b
	cp $20
	jr nc,@@more
	add a
	ld b,a
	ldLanguagePointer @names
	jr @@copy
@@more:
	and $1f
	add a
	ld b,a
	ldLanguageWord @moreNames
	ld c,:musicNamesEn2
@@copy:
	ld a,h
	add b
	ld h,a
	ld b,$1f
	call queueDmaTransfer
	or d
	ret

; Dans chaque langue (wActiveLanguage) : le titre et sa carte, les noms, ceux qui ne tiennent pas dans sa banque
@titles:
	.dw musicTitleEn musicTitleFr musicTitlePt musicTitleDe musicTitleEs
@titleMaps:
	.dw musicTitleMapEn musicTitleMapFr musicTitleMapPt musicTitleMapDe musicTitleMapEs
@names:
	Pointer3Byte musicNamesEn
	Pointer3Byte musicNamesFr
	Pointer3Byte musicNamesPt
	Pointer3Byte musicNamesDe
	Pointer3Byte musicNamesEs
@moreNames:
	.dw musicNamesEn2 musicNamesFr2 musicNamesPt2 musicNamesDe2 musicNamesEs2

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
	ld hl,w4AttributeMap
	ld b,$40
	call clearMemory
	xor a
	ld (musicRow),a

@@line:
	ld a,(musicRow)
	ld c,a
	call @getRow
	; e la 1re tuile du nom, d le pas, c la banque ; un nom pas encore copié : une ligne vide
	swap a
	add a
	xor $80
	ld e,a
	ld d,$01
	ld c,$08
	ld a,(hl)
	cp b
	jr z,+
	ld de,MUSIC_BLANK
	ld c,d
+
	; b la palette : l'air choisi, celui qu'on écoute, les autres
	ld a,(musicCursor)
	cp b
	ld a,$02
	jr z,+
	ld a,(musicPlaying)
	cp b
	ld a,$03
	jr z,+
	ld a,$01
+
	ld b,a
	; la place de la ligne : deux rangées de 32 cases, après les deux du titre
	ld a,(musicRow)
	inc a
	swap a
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	push de
	push hl
	ld de,w4AttributeMap
	add hl,de
	call @@attributes
	call @@attributes
	pop hl
	ld de,w4TileMap
	add hl,de
	pop de
	call @@tiles
	call @@tiles
	ld hl,musicRow
	inc (hl)
	ld a,(hl)
	cp $08
	jr c,@@line
	ld a,UNCMP_GFXH_12
	jp loadUncompressedGfxHeader

; Une rangée : quatre cases (le dessin), puis le nom
@@attributes:
	ld e,$04
	ld a,b
-
	ldi (hl),a
	dec e
	jr nz,-
	ld e,28
	or c
-
	ldi (hl),a
	dec e
	jr nz,-
	ret

@@tiles:
	ld b,$04
	ld a,MUSIC_BLANK
-
	ldi (hl),a
	dec b
	jr nz,-
	ld b,16
-
	ld a,e
	ldi (hl),a
	add d
	ld e,a
	dec b
	jr nz,-
	ld a,12
	rst_addAToHl
	ret

;;
; Le cadre de l'air choisi (devant tout : le premier), la note qui danse devant l'air qu'on écoute, les
; flèches s'il y en a d'autres plus haut ou plus bas, les dessins (celui de l'air choisi saute)
@drawSprites:
	ld a,(musicScroll)
	ld b,a
	ld a,(musicCursor)
	sub b
	inc a
	swap a
	ld b,a
	ld hl,music_cadre
	call @@put
	ld a,(musicPlaying)
	ld hl,musicScroll
	sub (hl)
	cp $08
	jr nc,+
	inc a
	swap a
	ld b,a
	call @@hop
	ld hl,music_note
	call @@put
+
	ld a,(wFrameCounter)
	and $20
	jr z,@@icons
	ld a,(musicScroll)
	or a
	ld b,$10
	ld hl,music_haut
	call nz,@@put
	ld a,(musicScroll)
	cp MUSIC_COUNT-8
	ld b,$80
	ld hl,music_bas
	call c,@@put

@@icons:
	ld c,$00
-
	push bc
	ld a,c
	inc a
	swap a
	ld b,a		; y = la ligne * 16
	ld a,(musicScroll)
	add c
	ld c,a
	ld a,(musicCursor)
	cp c
	call z,@@hop
	ld a,c
	ld hl,musicIcons
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	call @@put
	pop bc
	inc c
	ld a,c
	cp $08
	jr c,-
	ret

@@hop:
	ld a,(wFrameCounter)
	rrca
	rrca
	and $07
	ld hl,@hopHeights
	rst_addAToHl
	ld a,b
	sub (hl)
	ld b,a
	ret

@@put:
	push bc
	ld c,$00
	call addSpritesToOam_withOffset
	pop bc
	ret

@hopHeights:
	.db 0 1 2 2 2 1 0 0

;;
; Les couleurs, dans les palettes « de base » (le fondu part de là)
@loadPalettes:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,musicBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$20
	call copyMemory
	ld hl,musicSpritePalettes
	ld de,w2TilesetSprPalettes
	ld b,$40
	jp copyMemory

;;
; La musique d'une salle (bank1.s checkPlayRoomMusic) : sur l'île de Marine (les seules salles qui ont la
; Ballade), celle qu'on a choisie ; dehors ailleurs, on est parti : plus rien de choisi, sauf si on a
; l'ocarina
roomMusic:
	ld a,GLOBALFLAG_BALLADE_OCARINA
	call checkGlobalFlag
	jr nz,@island
	ld a,(wActiveMusic2)
	cp MUS_BALLADE_THEME
	jr z,@island
	ld a,(wActiveGroup)
	dec a
	ret nz
	ld (wBalladeSong),a
	ret
@island:
	ld a,(wBalladeSong)
	or a
	ret z
	cp SND_GETITEM		; (le premier bruitage : pas une musique)
	ret nc
	ld (wActiveMusic2),a
	ret

.include "code/ages/balladeMusiquesData.s"
