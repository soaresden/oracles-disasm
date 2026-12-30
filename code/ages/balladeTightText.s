; BALLADE: les lettres resserrées, reprises de Zelda Oracles Combined (OPT_TIGHT_TEXT, idée
; des versions Redux de ShadowOne333). Dans les dialogues, chaque lettre prend sa propre largeur au
; lieu de 8 pixels, et les textes sont recoupés pour remplir les lignes. Toujours actif ici.
;
; - tools/build/tightText.py fabrique la police (lettres poussées à gauche, 1 = encre), les
;   largeurs, et recoupe les textes des deux langues. Ses calculs doivent suivre ce code.
; - code/textbox.s appelle ces fonctions quand w7TightText est mis (les boîtes de dialogue). Le texte
;   qui défile dans l'inventaire a les siennes (voir tightDrawInvCharacter) et garde ses fins de ligne.
;
; La boîte affiche toujours ses lignes case par case : w7LineTextBuffer et les suivants ont une entrée
; par case, quoi qu'on y dessine.

; Voir tightText.py
.define TIGHT_THIN_SPACE $9e	; 1 pixel
.define TIGHT_WIDE_SPACE $9f	; 8 pixels

; Au début de la banque : tightShifts sur une page ($100), tightFont sur 16 octets
.section BalladeTightText SUPERFREE ALIGN $100

tightShifts:
	.incbin {"{BUILD_DIR}/tightShifts.bin"}
tightFont:
	.incbin {"{BUILD_DIR}/tightFont.bin"}
tightWidths:
	.incbin {"{BUILD_DIR}/tightWidths.bin"}

;;
; Draws the character [w7TightChar] at [w7TightPen] and moves the pen. Wram bank 7.
tightDrawCharacter:
	ld a,(w7TightPen)
	cp $80
	ret nc

	ld a,(w7TightChar)
	ld hl,tightWidths
	rst_addAToHl
	ld a,(hl)
	ldh (<hFF8C),a

	ld a,(w7TightChar)
	cp $20
	jr z,@space
	cp TIGHT_WIDE_SPACE
	jr z,@space
	cp TIGHT_THIN_SPACE
	jr nz,@letter

@space:
	ld a,$20
	ld (w7TightChar),a
	ld a,(w7TightPen)
	call tightMarkTile
	ld hl,w7TightPen
	ldh a,(<hFF8C)
	add (hl)
	ld (hl),a
	ret

@letter:
	; The tile was started with another palette: go to the next one
	ld a,(w7TightPen)
	and $07
	jr z,@draw
	ld a,(w7TightPen)
	call tightGetTile
	ld a,(hl)
	or a
	jr z,@draw
	cp $20
	jr z,@draw
	set 4,l ; w7LineAttributesBuffer
	ld a,(w7TextAttribute)
	cp (hl)
	jr z,@draw
	call tightAlign
	ld a,(w7TightPen)
	cp $80
	ret nc

@draw:
	call tightDrawLetter

	; Tiles used by this letter: from the first to the last pixel (the width
	; includes the space after the letter, except when it's 8 pixels wide)
	ld a,(w7TightPen)
	call tightMarkTile
	ldh a,(<hFF8C)
	cp $08
	jr z,+
	dec a
+
	dec a
	ld hl,w7TightPen
	add (hl)
	bit 7,a
	jr nz,+
	ld b,a
	xor (hl)
	and $78
	ld a,b
	call nz,tightMarkTile
+

	ld hl,w7TightPen
	ldh a,(<hFF8C)
	add (hl)
	ldi (hl),a
	ld (hl),a ; w7TightInk
	ret

;;
; Le texte qui défile dans l'inventaire. Il avance toujours d'une case (8 pixels) à la fois ; puis on dessine à
; w7TightPen autant de lettres que la droite peut en prendre.
; @param[out]	a	Largeur du caractère [w7TightChar]
tightGetWidth:
	ld a,(w7TightChar)
	ld hl,tightWidths
	rst_addAToHl
	ld a,(hl)
	ret

;;
; La largeur du nom : ajoute le caractère [w7TightChar] à w7TightPen.
tightCountCharacter:
	call tightGetWidth
	jr tightMovePen

;;
; Dessine le caractère [w7TightChar] à [w7TightPen], qui avance (il doit rester 8 pixels).
tightDrawInvCharacter:
	call tightGetWidth
	ldh (<hFF8C),a
	ld a,(w7TightChar)
	cp $20
	jr z,@end
	cp TIGHT_WIDE_SPACE
	jr z,@end
	cp TIGHT_THIN_SPACE
	call nz,tightDrawLetter
@end:
	ldh a,(<hFF8C)

;;
; @param	a	De combien w7TightPen avance
tightMovePen:
	ld hl,w7TightPen
	add (hl)
	ld (hl),a
	ret

;;
; Le texte a reculé d'une case : vide la dernière, et w7TightPen recule aussi.
tightShiftPen:
	ld hl,w7TextGfxBuffer+$1e0
	ld a,$ff
	ld b,$20
-
	ldi (hl),a
	dec b
	jr nz,-
	ld a,$f8
	jr tightMovePen

;;
; Le nom de l'objet au milieu.
; @param	w7TightPen	Largeur du nom (plus de $80 : trop long, il défilera)
; @param[out]	w7TightPen	Où il commence
; @param[out]	w7InvTextSpacesAfterName	Où il finit
tightCenterName:
	ld hl,w7TightPen
	ld a,(hl)
	cp $80
	jr c,+
	ld a,$80
+
	ld b,a
	ld a,$80
	sub b
	srl a
	ld (hl),a
	add b
	ld (w7InvTextSpacesAfterName),a
	ret

;;
; Moves the pen to the next free tile, and past it (for what takes a whole tile).
; @param[out]	de	Address of this tile in w7LineTextBuffer
; @param[out]	bc	Address of this tile in w7TextGfxBuffer
tightNextTile:
	call tightAlign
	ld a,(w7TightPen)
	cp $80
	jr c,+
	ld a,$78
+
	push af
	add $08
	ld hl,w7TightPen
	ldi (hl),a
	ld (hl),a ; w7TightInk
	pop af

	push af
	call tightGetTile
	ld d,h
	ld e,l
	pop af
	add a
	add a
	ld c,a
	ld a,>w7TextGfxBuffer
	adc $00
	ld b,a
	ret

;;
; Moves the pen to the start of a tile. Keeps at least 2 pixels if there was a space.
tightAlign:
	ld a,(w7TightPen)
	and $07
	ret z

	; The tile of the pen may be skipped: it must not stay empty (0 = end of the line)
	ld hl,w7TightChar
	ld a,(hl)
	push af
	ld (hl),$20
	ld a,(w7TightPen)
	bit 7,a
	call z,tightMarkTile
	pop af
	ld (w7TightChar),a

	ld hl,w7TightPen
	ldi a,(hl)
	ld b,a
	ldd a,(hl) ; w7TightInk
	ld c,$07
	cp b
	jr z,+
	ld c,$09
+
	add c
	and $f8
	ld (hl),a
	ret

;;
; @param	a	Position in pixels
; @param[out]	hl	Address of this tile in w7LineTextBuffer
tightGetTile:
	rrca
	rrca
	rrca
	and $0f
	ld l,a
	ld h,>w7LineTextBuffer
	ret

;;
; Sets the values of a tile in the line buffers, like setLineTextBuffers.
; @param	a	Position in pixels
tightMarkTile:
	call tightGetTile
	ld a,(hl)
	or a
	jr nz,@used

	set 6,l ; w7LineSoundEffectsBuffer
	ld (hl),a
	res 6,l
	jr @write

@used:
	; A letter replaces a space, and nothing else
	cp $20
	jr nz,@soundEffect
	ld a,(w7TightChar)
	cp $20
	jr z,@soundEffect

@write:
	ld a,(w7TightChar)
	ld (hl),a
	set 4,l ; w7LineAttributesBuffer
	ld a,(w7TextAttribute)
	ld (hl),a
	res 4,l
	set 5,l ; w7LineDelaysBuffer
	ld a,(w7CharacterDisplayLength)
	ld (hl),a
	set 4,l ; w7LineSoundsBuffer
	ld a,(w7TextSound)
	ld (hl),a
	ld a,l
	and $0f
	ld l,a

@soundEffect:
	ld a,(w7SoundEffect)
	or a
	ret z
	set 6,l
	ld (hl),a
	xor a
	ld (w7SoundEffect),a
	ret

;;
; Draws the letter over the graphics of the line (background color: 3).
tightDrawLetter:
	; hFF8D: bit 0 = the letter clears the first bitplane, bit 1 = the second one
	; (see retrieveTextCharacter: color 0 = both, 1 = second, 2 = first)
	ld a,(w7TightChar)
	cp $14 ; the heart is always red
	ld a,$02
	jr z,+
	ld a,(wTextGfxColorIndex)
	and $0f
	ld b,$03
	jr z,++
	dec a
	ld b,$02
	jr z,++
	ld b,$01
++
	ld a,b
+
	ldh (<hFF8D),a

	; de = letter
	ld a,(w7TightChar)
	call multiplyABy16
	ld hl,tightFont
	add hl,bc
	ld d,h
	ld e,l

	; h = table for this position in the tile
	ld a,(w7TightPen)
	and $07
	add a
	add >tightShifts
	ld h,a

	; bc = tile
	ld a,(w7TightPen)
	and $78
	add a
	add a
	ld c,a
	ld a,>w7TextGfxBuffer
	adc $00
	ld b,a
	call @drawTile

	; Next tile (there is none after the 16th)
	ld a,(w7TightPen)
	and $07
	ld l,a
	ldh a,(<hFF8C)
	add l
	cp $09
	ret c
	ld a,(w7TightPen)
	cp $78
	ret nc
	inc h
	ld a,c
	add $20
	ld c,a
	jr nc,@drawTile
	inc b

;;
; @param	bc	Tile (unchanged)
; @param	de	Letter (unchanged)
; @param	h	Table (unchanged)
@drawTile:
	ldh a,(<hFF8D)
	rrca
	call c,@drawBitplane
	ldh a,(<hFF8D)
	bit 1,a
	ret z
	inc c
	call @drawBitplane
	dec c
	ret

@drawBitplane:
	; Unrolled: a whole line must be drawn in the same frame
	push bc
	push de
	.rept 16
		ld a,(de)
		inc e
		ld l,a
		ld a,(bc)
		and (hl)
		ld (bc),a
		inc c
		inc c
	.endr
	pop de
	pop bc
	ret

;;
; Same as clearTextGfxBuffer, faster.
tightClearBuffer:
	ld hl,w7TextGfxBuffer
	ld a,$ff
	ld b,$20
-
	.rept 16
		ldi (hl),a
	.endr
	dec b
	jr nz,-
	ret

; --------------------------------------------------------------------------------------------------
; Une ligne de tout l'écran (le générique et la progression, code/ages/cutscenes/generique.s) : 160 x 16 pixels
; dans w7TightLine, une colonne de 8 pixels après l'autre, deux tuiles chacune (la banque 7 de la WRAM est ouverte).
; On efface (tightLineClear), on écrit un ou plusieurs textes, on finit (tightLineFinish). Un texte : ses lettres,
; puis 0, dans la page de w7TightLineText.

;;
tightLineClear:
	ld hl,w7TightLine
	ld a,$ff
	ld b,640/16
-
	.rept 16
		ldi (hl),a
	.endr
	dec b
	jr nz,-
	ret

;;
; Écrit un texte ; son encre est à 0 dans le premier plan, jusqu'à tightLineFinish
; @param	b	Où, en pixels
; @param	c	Le texte (l'octet bas de son adresse)
; @param[out]	b	Où il finit
; @param[out]	c	Ce qui suit son 0
tightLineWrite:
	ld h,>w7TightLineText
	ld l,c
	ldi a,(hl)
	ld c,l
	or a
	ret z
	push bc
	ld e,a
	ld hl,tightWidths
	rst_addAToHl
	ld a,(hl)
	ldh (<hFF8C),a

	; de = la lettre
	ld a,e
	swap a
	ld d,a
	and $f0
	ld e,a
	ld a,d
	and $0f
	add >tightFont
	ld d,a

	; h = la table de cette position dans la colonne
	ld a,b
	and $07
	ldh (<hFF8D),a
	add a
	add >tightShifts
	ld h,a

	; bc = la colonne
	ld a,b
	and $f8
	ld b,$00
	add a
	rl b
	add a
	rl b
	ld c,a
	ld a,b
	add >w7TightLine
	ld b,a
	call tightDrawLetter@drawBitplane

	; Ce qui dépasse, dans la colonne suivante
	ldh a,(<hFF8D)
	ld l,a
	ldh a,(<hFF8C)
	add l
	cp $09
	jr c,@next
	inc h
	ld a,c
	add $20
	ld c,a
	jr nc,+
	inc b
+
	call tightDrawLetter@drawBitplane
@next:
	pop bc
	ldh a,(<hFF8C)
	add b
	ld b,a
	jr tightLineWrite

;;
; @param	c	Un texte (l'octet bas de son adresse)
; @param[out]	b	Sa largeur, en pixels (avec le blanc après la dernière lettre)
tightLineWidth:
	ld h,>w7TightLineText
	ld l,c
	ld b,$00
-
	ldi a,(hl)
	or a
	ret z
	push hl
	ld hl,tightWidths
	rst_addAToHl
	ld a,(hl)
	pop hl
	add b
	ld b,a
	jr -

;;
; La ligne est écrite : l'encre dans les deux plans (la couleur 3 ; le fond : la 0)
tightLineFinish:
	ld hl,w7TightLine
	ld b,640/32
-
	.rept 16
		ld a,(hl)
		cpl
		ldi (hl),a
		ldi (hl),a
	.endr
	dec b
	jr nz,-
	ret

.ends
