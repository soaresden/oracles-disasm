; ==================================================================================================
; BALLADE: la couleur de la tunique (l'Anneau Caméléon ; wBalladeTunicRGB, réglée dans le menu : code/bank2.s
; balladeTunicEditor). La palette 0 des sprites est celle de Link, mais aussi celle de l'épée, des objets
; de la barre d'état, de bien des personnages et de bien des monstres : la recolorer les teint tous. Link,
; seul, prend donc une palette que rien d'autre n'utilise à l'image (assign, une fois les sprites écrits) ;
; ses couleurs y sont mises juste avant que les palettes ne partent à l'écran (refresh) et n'y restent
; pas : w2TilesetSprPalettes et w2FadingSprPalettes gardent celles du jeu.
;
; wBalladeTunic : bits 0-3 la palette de Link (0-7 ; $f aucune), bits 4-7 celle qui est à l'écran.
; ==================================================================================================

.define TUNIC_LINK_TILES	$70	; les tuiles de Link (banque 1) : $70-$73
.define TUNIC_NONE		$0f
.define TUNIC_USED		<hFF8C	; (hFF8C-hFF93 : du brouillon)

;;
; Choisit la palette de Link et la donne à ses sprites (fin de drawAllSprites). Il garde la même tant
; que rien d'autre ne s'en sert ; s'il n'y en a pas de libre, la palette 0. À chaque image : un seul passage,
; sur les sprites écrits seulement (sinon le jeu ralentit dès qu'il y a du monde à l'écran).
assign:
	ldh a,(<hOamTail)
	rrca
	rrca
	ld b,a
; @param	b	Le nombre de sprites à regarder
assignTo:
	ld a,(wActiveRing)
	cp BALLADE_CAMELEON_RING
	jr nz,@none
	ld a,b
	or a
	jr z,@none

	; Les palettes des autres sprites : une case non nulle chacune (TUNIC_USED)
	xor a
	ld hl,$ff00|TUNIC_USED
	.rept 8
		ldi (hl),a
	.endr
	ld hl,wOam
	ld e,a			; e = combien de sprites pour Link ; d = la tuile du premier
@scan:
	ldi a,(hl)
	inc l
	dec a
	cp $9f			; (caché)
	jr nc,@hidden
	ldi a,(hl)		; sa tuile
	ld c,(hl)		; ses attributs
	sub TUNIC_LINK_TILES
	cp $04
	jr c,@maybeLink
@other:
	ld a,c
	and $07
	add TUNIC_USED
	ld c,a
	ld ($ff00+c),a
@next:
	inc l
	dec b
	jr nz,@scan
	ld a,e
	or a
	jr nz,@choose
@none:
	ld b,TUNIC_NONE
	jr setPalette

@hidden:
	inc l
	jr @next

; Les tuiles de Link, avec sa palette 0
@maybeLink:
	ld a,c
	and $0f
	cp $08
	jr nz,@other
	ld a,e
	or a
	jr nz,+
	ld d,l
	dec d
+
	inc e
	jr @next

@choose:
	; La même qu'avant ?
	ld a,(wBalladeTunic)
	and $0f
	ld b,a
	cp $08
	call c,@isFree
	jr z,@found
	ld hl,@order
-
	ldi a,(hl)
	ld b,a
	or a
	jr z,@found
	call @isFree
	jr nz,-
@found:
	; Les sprites de Link, depuis le premier
	ld h,>wOam
	ld l,d
-
	call isLink
	jr nc,+
	inc l
	ld a,(hl)
	and $f8
	or b
	ldd (hl),a
	dec e
	jr z,setPalette
+
	ld a,l
	add $04
	ld l,a
	jr -

; b = une palette -> z si elle est libre
@isFree:
	ld a,b
	add TUNIC_USED
	ld c,a
	ld a,($ff00+c)
	or a
	ret

@order:
	.db $07 $06 $04 $05 $03 $01 $02 $00

;;
; @param	b	La palette de Link
setPalette:
	ld hl,wBalladeTunic
	ld a,(hl)
	and $f0
	or b
	ld (hl),a
	ret

paletteBits:
	.db $01 $02 $04 $08 $10 $20 $40 $80

;;
; @param	hl	La tuile d'un sprite de wOam
; @param[out]	cflag	c si c'est Link, avec sa palette 0
isLink:
	ld a,(hl)
	sub TUNIC_LINK_TILES
	cp $04
	ret nc
	inc l
	ldd a,(hl)
	and $0f
	cp $08
	jr z,+
	or a
	ret
+
	scf
	ret

;;
; Un menu se referme, les sprites de la salle viennent d'être remis (bank2.s) : ceux de Link reprennent la
; palette 0, puis celle que veut l'anneau porté maintenant
onExitMenu:
	ld a,(wBalladeTunic)
	and $0f
	cp $08
	jr nc,@all
	or $08
	ld c,a
	ld hl,wOam+2
-
	ldi a,(hl)
	sub TUNIC_LINK_TILES
	cp $04
	jr nc,+
	ld a,(hl)
	and $0f
	cp c
	jr nz,+
	ld a,(hl)
	and $f8
	ld (hl),a
+
	inc l
	inc l
	inc l
	ld a,l
	cp <wOamEnd
	jr c,-
@all:
	ld b,$28		; (hOamTail n'est pas celui des sprites remis)
	jp assignTo

;;
; Les palettes partent à l'écran (à la place de bank3f.refreshDirtyPalettes, qu'il appelle)
refresh:
	; Link est-il toujours là (pas dans un menu) ?
	ld a,(wBalladeTunic)
	and $0f
	ld b,a
	cp $08
	jr nc,@none
	or $08
	ld c,a
	; Dans un menu (mais pas pendant les fondus autour, où l'on voit encore la salle) : les palettes
	; normales ; celle de Link reste retenue
	ld a,(wOpenedMenuType)
	or a
	jr z,+
	ld a,(wMenuLoadState)
	dec a
	cp $02
	jr nc,+
	ld e,b
	ld b,TUNIC_NONE
	jr @set
+
	ld hl,wOam
-
	ldi a,(hl)
	inc l
	dec a
	cp $9f
	jr nc,+
	ld a,(hl)
	sub TUNIC_LINK_TILES
	cp $04
	jr nc,+
	inc l
	ldd a,(hl)
	and $0f
	cp c
	jr z,@here
+
	inc l
	inc l
	ld a,l
	cp <wOamEnd
	jr c,-
@none:
	ld b,TUNIC_NONE
@here:
	ld e,b
@set:
	; Une autre palette qu'à l'image d'avant : l'ancienne redevient normale
	ld hl,wBalladeTunic
	ld a,(hl)
	swap a
	and $0f
	ld c,a
	ld a,b
	swap a
	or e
	ld (hl),a
	ld a,b
	cp c
	jr z,+
	call @setDirty
	ld a,c
	call @setDirty
+
	ld a,b
	cp $08
	jr nc,@refresh
	ldh a,(<hDirtySprPalettes)
	rrca
	ld a,b
	call c,@setDirty
	ld a,b
	ld hl,paletteBits
	rst_addAToHl
	ld c,(hl)
	ldh a,(<hDirtySprPalettes)
	and c
	jr z,@refresh

	; Ses couleurs à la place de celles de cette palette, le temps de l'envoi
	ld a,:w2TilesetSprPalettes
	ld ($ff00+R_SVBK),a
	ldh a,(<hSprPaletteSources)
	and c
	ld h,>w2TilesetSprPalettes
	jr z,+
	inc h
+
	ld a,b
	add a
	add a
	add a
	add <w2TilesetSprPalettes
	ld l,a
	ld b,$04
-
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	push de
	dec b
	jr nz,-
	ld bc,-8		; (la palette 7 finit à $xxff)
	add hl,bc
	push hl
	call @writeColors
	callab bank3f.refreshDirtyPalettes
	pop hl
	ld a,l
	add $07
	ld l,a
	ld b,$04
-
	pop de
	ld a,d
	ldd (hl),a
	ld a,e
	ldd (hl),a
	dec b
	jr nz,-
	ret

@refresh:
	callab bank3f.refreshDirtyPalettes
	ret

; a = une palette (rien si 8 et plus) : à renvoyer à l'écran
@setDirty:
	cp $08
	ret nc
	ld hl,paletteBits
	rst_addAToHl
	ldh a,(<hDirtySprPalettes)
	or (hl)
	ldh (<hDirtySprPalettes),a
	ret

;;
; hl = où écrire les couleurs de Link : celles de la palette 0, et la couleur 2, la tunique
@writeColors:
	ld de,w2TilesetSprPalettes
	ldh a,(<hSprPaletteSources)
	rrca
	jr nc,+
	inc d
+
	ld b,$08
-
	ld a,(de)
	ldi (hl),a
	inc e
	dec b
	jr nz,-
	ld bc,-4
	add hl,bc
	push hl
	push de
	call balladeTunicColor	; bc
	pop de
	pop hl
	ldh a,(<hSprPaletteSources)
	rrca
	jr c,@fading
	ld (hl),c
	inc l
	ld (hl),b
	ret

; Un fondu : la tunique s'éclaircit ou s'assombrit comme le blanc et le noir de la palette 0 (ses
; couleurs 0 et 1). hl = où l'écrire, bc = sa couleur
@fading:
	push hl
	ld d,b
	ld e,c
	ld hl,w2FadingSprPalettes
	ldi a,(hl)
	ld b,(hl)
	ld c,a			; bc = le blanc
	inc l
	push de
	ldi a,(hl)
	ld d,(hl)
	ld e,a			; de = le noir
	pop hl			; hl = la tunique
	; bleu, vert, puis rouge : les 5 bits du haut de chacun, puis 5 décalages
	push bc
	ld a,b
	and $7c
	rrca
	rrca
	ldh (<hFF8B),a
	ld a,d
	and $7c
	rrca
	rrca
	ldh (<hFF8A),a
	ld a,h
	and $7c
	rrca
	rrca
	call @fadeComponent
	add a
	add a
	ldh (<hFF8C),a		; le bleu
	pop bc
	ld a,c
	and $1f
	ldh (<hFF8B),a
	ld a,e
	and $1f
	ldh (<hFF8A),a
	ld a,l
	and $1f
	call @fadeComponent
	ldh (<hFF8D),a		; le rouge
	ld a,c
	ld c,b
	call @green
	ldh (<hFF8B),a
	ld a,e
	ld c,d
	call @green
	ldh (<hFF8A),a
	ld a,l
	ld c,h
	call @green
	call @fadeComponent
	; le vert : 3 bits en bas (5-7), 2 en haut (0-1)
	swap a
	rlca
	ld b,a
	and $e0
	ld c,a
	ldh a,(<hFF8D)
	or c
	ld c,a
	ld a,b
	and $03
	ld b,a
	ldh a,(<hFF8C)
	or b
	pop hl
	ld (hl),c
	inc l
	ld (hl),a
	ret

; a = l'octet bas d'une couleur, c = l'octet haut -> a = le vert
@green:
	rlca
	rlca
	rlca
	and $07
	ld b,a
	ld a,c
	and $03
	add a
	add a
	add a
	or b
	ret

; a = une composante de la tunique, hFF8B celle du blanc, hFF8A celle du noir -> a
@fadeComponent:
	push bc
	ld b,a
	ldh a,(<hFF8B)
	add b
	sub $1f
	jr nc,+
	xor a
+
	ld b,a
	ldh a,(<hFF8A)
	add b
	cp $20
	jr c,+
	ld a,$1f
+
	pop bc
	ret
