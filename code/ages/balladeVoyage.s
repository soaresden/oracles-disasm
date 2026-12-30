; ==================================================================================================
; BALLADE: le menu de voyage du Bateau-Rondin et des Arbres-Passages (MENU_BALLADE_VOYAGE, un menu du
; jeu, comme Select).
; Une ligne par île : son dessin, son numéro, son nom ; celles pas encore
; repérées : « ? ». Après la fin, il y en a une 9e. Puis les donjons cachés, une fois découverts (la Fosse de Bulle, le
; Terrier des Serpents). Au-delà de huit lignes, la liste monte. Le ciel, la mer, le cadre, la flèche rouge (« tu es
; ici ») : comme la carte.
; Haut / Bas : l'île ; A : on y va ; B, Start ou Select : on reste.
;
; Ouvert par balladeObjects.raft : l'adresse haute de l'objet dans wcbaa+1 ; il donne le nombre d'îles
; repérées (var38) et l'île où l'on est (var39) ; le menu met l'île choisie (0 = la Brume ; 9 et 10 : la Fosse et le
; Terrier) dans var38, ou $ff.
; Les images : tools/make_voyage.py (balladeVoyageGfx.s, balladeVoyageData.s), art/voyage.txt.
; ==================================================================================================
.define voyageCursor wMenuUnionStart	; la ligne choisie (1 = la Brume)
.define voyageKnown wMenuUnionStart+1	; le nombre d'îles repérées (2-9)
.define voyageHere wMenuUnionStart+2	; l'île où l'on est (1-9)
.define voyageScroll wMenuUnionStart+3	; le nombre de lignes cachées en haut (0-3)
.define voyageCount wMenuUnionStart+4	; le nombre de lignes (8-11)
.define voyageList wMenuUnionStart+5	; chaque ligne (11 octets) : l'île (1-9 ; 10 la Fosse, 11 le Terrier) ; bit 7 : « ? »

main:
	; Ouvert par l'ocarina (balladeObjects.playOcarina ; pas d'objet) : la liste des musiques. Par Zelda
	; (balladeFin.zeldaVisit), pas par le Bateau-Rondin : cette liste, ou ses picross (var38 ; + $80 : la
	; liste, demandée depuis un picross)
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	cp FIRST_INTERACTION_INDEX
	jr c,@music
	ld h,a
	ld l,Interaction.id
	ld a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,+
	; (le forain, sous-type 0 : son tuto, son grand huit)
	inc l
	ld a,(hl)
	or a
	jr z,@tuto
	; (la borne de Tarkin, sous-type 1)
	dec a
	jr z,@pac
	ld l,Interaction.var38
	ld a,(hl)
	or a
	jr z,@music
	rlca
	jr c,@music
	jpab balladePicross.main
@tuto:
	; (var30 = 5 : le grand huit des Lynels)
	ld l,Interaction.var30
	ld a,(hl)
	cp $05
	jr z,@chariot
	jpab balladeTuto.main
@chariot:
	jpab balladeChariot.main
@pac:
	jpab balladePac.main
@music:
	jpab balladeMusiques.main
+
	cp INTERAC_BALLADE_OBJECT
	jr nz,+
	; (un appareil de la salle secrète, sous-types $4a et $4b : le sound test)
	inc l
	ld a,(hl)
	and $fe
	cp $4a
	jr nz,+
	jpab balladeSons.main
+
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jp nz,@choose

	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var38
	ldi a,(hl)
	ld (voyageKnown),a
	ld a,(hl)
	inc a
	ld (voyageHere),a
	ld (voyageCursor),a
	xor a
	ld (voyageScroll),a
	call @makeList
	call @scroll

	call disableLcd
	ld hl,voyageSprites
	ld de,$8000
	ldbc VOYAGE_SPRITE_BLOCKS-1, :voyageSprites
	call queueDmaTransfer
	ldLanguagePointer @tiles
	ld de,$8801
	ld b,$7f
	push hl
	push bc
	call queueDmaTransfer
	pop bc
	pop hl
	ld de,$0800
	add hl,de
	ld de,$9001
	call queueDmaTransfer
	call @drawList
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

@choose:
	call @drawSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call getInputWithAutofire
	ld c,a
	and BTN_B | BTN_START | BTN_SELECT
	jr nz,@cancel
	bit BTN_BIT_A,c
	jr nz,@go
	ld hl,voyageCursor
	ld a,(voyageCount)
	ld b,a
	bit BTN_BIT_DOWN,c
	jr nz,@down
	bit BTN_BIT_UP,c
	ret z
	; (par-dessus les îles pas encore repérées)
@up:
	dec (hl)
	jr nz,+
	ld (hl),b
+
	call @getChosen
	jr c,@up
	jr @moved
@down:
	ld a,(hl)
	cp b
	jr c,+
	ld (hl),$00
+
	inc (hl)
	call @getChosen
	jr c,@down
@moved:
	ld a,SND_MENU_MOVE
	call playSound
	call @scroll
	jp nz,@drawList
	jp @drawAttributes

@go:
	call @getChosen
	dec a
	ld c,SND_SELECTITEM
	jr @close

@cancel:
	ld a,$ff
	ld c,SND_CLOSEMENU

; @param	a	La réponse (var38 de l'objet)
; @param	c	Le son
@close:
	ld b,a
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld hl,wcbaa+1
	ld a,(hl)
	ld (hl),$00
	ld h,a
	ld l,Interaction.var38
	ld (hl),b
	ld a,c
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	jp fastFadeoutToWhite

;;
; Les lignes : les huit îles, la neuvième après la fin, les donjons cachés déjà découverts
@makeList:
	ld hl,voyageList
	ld a,(voyageKnown)
	ld b,a
	ld c,$01
-
	ld a,b
	cp c
	ld a,c
	jr nc,+
	or $80
+
	ldi (hl),a
	inc c
	ld a,c
	cp $09
	jr c,-
	ld a,b
	cp c
	jr c,+
	ld (hl),c
	inc l
+
	; la Fosse : on y a plongé
	ld a,(wGroup5RoomFlags+$d0)
	and ROOMFLAG_VISITED
	jr z,+
	ld (hl),$0a
	inc l
+
	; le Terrier : la tombe est poussée (balladeObjects.terrierTomb)
	ld a,(wPastRoomFlags+$60)
	and $40
	jr z,+
	ld (hl),$0b
	inc l
+
	ld a,l
	sub <voyageList
	ld (voyageCount),a
	ret

;;
; La ligne choisie
; @param[out]	a	L'île (1-11)
; @param[out]	cflag	Pas encore repérée
@getChosen:
	push hl
	ld a,(voyageCursor)
	ld hl,voyageList-1
	rst_addAToHl
	ld a,(hl)
	pop hl
	cp $80
	ccf
	ret

;;
; Huit lignes à l'écran : la liste suit la ligne choisie
; @param[out]	zflag	Elle n'a pas bougé
@scroll:
	ld hl,voyageScroll
	ld a,(voyageCursor)
	ld c,a
	sub $08
	jr c,+
	cp (hl)
	jr z,++
	jr nc,@@set
+
	; (plus haut que la première ?)
	ld a,c
	dec a
	cp (hl)
	jr c,@@set
++
	xor a
	ret
@@set:
	ld (hl),a
	or $ff
	ret

;;
; L'île d'une ligne de l'écran
; @param	b	La ligne (0-8)
; @param[out]	a	L'île (1-11 ; bit 7 : pas encore repérée), 0 : le titre
@getIsland:
	ld a,b
	or a
	ret z
	push hl
	ld a,(voyageScroll)
	add b
	ld hl,voyageList-1
	rst_addAToHl
	ld a,(hl)
	pop hl
	or a
	ret

;;
; @param	b	La ligne de l'écran (1-8)
; @param[out]	zflag	C'est la ligne choisie
@isChosen:
	push hl
	ld hl,voyageCursor
	ld a,(voyageScroll)
	add b
	cp (hl)
	pop hl
	ret

;;
@drawList:
	call @drawMap
	jp @drawAttributes

;;
; La carte (w4TileMap) : le titre, puis les îles ; les noms sont dans voyageMapFr, voyageMapEn...
@drawMap:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld de,w4TileMap
	ld b,$00
@@line:
	push bc
	push de
	call @getIsland
	or a
	jr z,+
	; l'île n : 2n - 1 (son nom) ou 2n (« ? »)
	add a
	jr c,+
	dec a
+
	; fois 40 (deux rangées de 20 tuiles)
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,de
	push hl
	ldLanguageWord @maps
	pop de
	add hl,de
	pop de
	ld c,$02
@@row:
	ld b,20
	call copyMemory
	ld a,e
	add 12
	ld e,a
	jr nc,+
	inc d
+
	dec c
	jr nz,@@row
	pop bc
	inc b
	ld a,b
	cp $09
	jr c,@@line
	ret

; Dans chaque langue : les tuiles des noms, la carte
@tiles:
	Pointer3Byte voyageTilesEn
	Pointer3Byte voyageTilesFr
	Pointer3Byte voyageTilesPt
	Pointer3Byte voyageTilesDe
	Pointer3Byte voyageTilesEs
@maps:
	.dw voyageMapEn voyageMapFr voyageMapPt voyageMapDe voyageMapEs

;;
; Les palettes des lignes (w4AttributeMap), puis la carte et elles vont à l'écran
@drawAttributes:
	ld a,:w4AttributeMap
	ld ($ff00+R_SVBK),a
	ld hl,w4AttributeMap
	ld b,$00
@@line:
	call @getIsland
	ld c,a
	or a
	ld e,$08	; (le bit 3 : les tuiles de la banque 1)
	jr z,@@fill
	ld e,$0a
	call @isChosen
	jr z,@@fill
	ld e,$09
	bit 7,c
	jr z,@@fill
	ld e,$0b
@@fill:
	ld c,64
	ld a,e
-
	ldi (hl),a
	dec c
	jr nz,-
	inc b
	ld a,b
	cp $09
	jr c,@@line
	ld a,UNCMP_GFXH_12
	jp loadUncompressedGfxHeader

;;
; Les dessins des îles repérées ; celui de l'île choisie saute, dans son cadre (devant tout : le premier) ;
; la flèche rouge, où l'on est ; une flèche, s'il y a des lignes de plus en bas, et une autre en haut
@drawSprites:
	ld a,(voyageScroll)
	ld b,a
	ld a,(voyageCursor)
	sub b
	swap a
	ld b,a
	ld hl,voyage_cadre
	call @@put
	ld a,(wFrameCounter)
	and $20
	jr z,+
	ld a,(voyageScroll)
	or a
	ld b,$00
	ld hl,voyage_retour
	call nz,@@put
	ld a,(voyageScroll)
	ld hl,voyageCount
	add $08
	cp (hl)
	ld b,$80
	ld hl,voyage_suite
	call c,@@put
+
	ld b,$00
@@line:
	push bc
	call @getIsland
	ld c,a
	or a
	jr z,@@next
	bit 7,a
	jr nz,@@next
	call @isChosen
	ld e,$00
	jr nz,+
	inc e
+
	ld a,b
	swap a
	ld b,a		; y = la ligne * 16
	ld a,(voyageHere)
	cp c
	jr nz,+
	ld a,(wFrameCounter)
	and $20
	ld hl,voyage_ici
	push de
	call z,@@put
	pop de
+
	dec e
	jr nz,@@icon
	ld a,(wFrameCounter)
	rrca
	rrca
	and $07
	ld hl,@hop
	rst_addAToHl
	ld a,b
	sub (hl)
	ld b,a
@@icon:
	ld a,c
	dec a
	ld hl,voyageIcons
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	call @@put
@@next:
	pop bc
	inc b
	ld a,b
	cp $09
	jr c,@@line
	ret

@@put:
	push bc
	ld c,$00
	call addSpritesToOam_withOffset
	pop bc
	ret

@hop:
	.db 0 1 2 2 2 1 0 0

;;
; Les couleurs, dans les palettes « de base » (le fondu part de là)
@loadPalettes:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,voyageBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$20
	call copyMemory
	ld hl,voyageSpritePalettes
	ld de,w2TilesetSprPalettes
	ld b,$40
	jp copyMemory

.include "code/ages/balladeVoyageData.s"
