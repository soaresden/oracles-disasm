; FR: tight letters (OPT_TIGHT_TEXT). In the dialogues, each letter takes its own
; width instead of 8 pixels, and the texts are wrapped again to fill the lines.
;
; - tools/build/tightText.py makes the font (letters moved to the left, 1 = ink),
;   the widths, and a second copy of the texts with other line breaks. The widths
;   it computes must match this code.
; - code/textbox.s calls these functions when w7FrTight is set (textboxes). The scrolling
;   text of the inventory keeps the original texts, but not the letters (w7FrInvTight, see
;   frTightDrawInvCharacter).
;
; The textbox still shows its lines tile by tile: the buffers w7LineTextBuffer and
; the next ones have one entry per tile, whatever is drawn in it.

; See tightText.py
.define FR_THIN_SPACE $9e	; 1 pixel
.define FR_WIDE_SPACE $9f	; 8 pixels

;;
; Draws the character [w7FrChar] at [w7FrPen] and moves the pen. Wram bank 7.
frTightDrawCharacter:
	ld a,(w7FrPen)
	cp $80
	ret nc

	ld a,(w7FrChar)
	ld hl,frTightWidths
	rst_addAToHl
	ld a,(hl)
	ldh (<hFF8C),a

	ld a,(w7FrChar)
	cp $20
	jr z,@space
	cp FR_WIDE_SPACE
	jr z,@space
	cp FR_THIN_SPACE
	jr nz,@letter

@space:
	ld a,$20
	ld (w7FrChar),a
	ld a,(w7FrPen)
	call frTightMarkTile
	ld hl,w7FrPen
	ldh a,(<hFF8C)
	add (hl)
	ld (hl),a
	ret

@letter:
	; The tile was started with another palette: go to the next one
	ld a,(w7FrPen)
	and $07
	jr z,@draw
	ld a,(w7FrPen)
	call frTightGetTile
	ld a,(hl)
	or a
	jr z,@draw
	cp $20
	jr z,@draw
	set 4,l ; w7LineAttributesBuffer
	ld a,(w7TextAttribute)
	cp (hl)
	jr z,@draw
	call frTightAlign
	ld a,(w7FrPen)
	cp $80
	ret nc

@draw:
	call frTightDrawLetter

	; Tiles used by this letter: from the first to the last pixel (the width
	; includes the space after the letter, except when it's 8 pixels wide)
	ld a,(w7FrPen)
	call frTightMarkTile
	ldh a,(<hFF8C)
	cp $08
	jr z,+
	dec a
+
	dec a
	ld hl,w7FrPen
	add (hl)
	bit 7,a
	jr nz,+
	ld b,a
	xor (hl)
	and $78
	ld a,b
	call nz,frTightMarkTile
+

	ld hl,w7FrPen
	ldh a,(<hFF8C)
	add (hl)
	ldi (hl),a
	ld (hl),a ; w7FrInk
	ret

;;
; Moves the pen to the next free tile, and past it (for what takes a whole tile).
; @param[out]	de	Address of this tile in w7LineTextBuffer
; @param[out]	bc	Address of this tile in w7TextGfxBuffer
frTightNextTile:
	call frTightAlign
	ld a,(w7FrPen)
	cp $80
	jr c,+
	ld a,$78
+
	push af
	add $08
	ld hl,w7FrPen
	ldi (hl),a
	ld (hl),a ; w7FrInk
	pop af

	push af
	call frTightGetTile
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
frTightAlign:
	ld a,(w7FrPen)
	and $07
	ret z

	; The tile of the pen may be skipped: it must not stay empty (0 = end of the line)
	ld hl,w7FrChar
	ld a,(hl)
	push af
	ld (hl),$20
	ld a,(w7FrPen)
	bit 7,a
	call z,frTightMarkTile
	pop af
	ld (w7FrChar),a

	ld hl,w7FrPen
	ldi a,(hl)
	ld b,a
	ldd a,(hl) ; w7FrInk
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
frTightGetTile:
	rrca
	rrca
	rrca
	and $0f
	ld l,a
	ld h,>w7LineTextBuffer
	ret

;;
; Sets the values of a tile in the line buffers, like _setLineTextBuffers.
; @param	a	Position in pixels
frTightMarkTile:
	call frTightGetTile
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
	ld a,(w7FrChar)
	cp $20
	jr z,@soundEffect

@write:
	ld a,(w7FrChar)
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
frTightDrawLetter:
	; hFF8D: bit 0 = the letter clears the first bitplane, bit 1 = the second one
	; (see retrieveTextCharacter: color 0 = both, 1 = second, 2 = first)
	ld a,(w7FrChar)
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

;;
; @param	hFF8D	Color of the letter (see above)
frTightDrawLetterWithColor:
	; de = letter
	ld a,(w7FrChar)
	call multiplyABy16
	ld hl,frTightFont
	add hl,bc
	ld d,h
	ld e,l

	ld a,(w7FrPen)
	and $07
.ifdef CART_MBC3
	; Rotate each row instead of storing all 4096 shifted masks.
	ld hl,@masks
	rst_addAToHl
	ld h,(hl)
.else
	; h = table for this position in the tile
	add a
	add >frTightShifts
	ld h,a
.endif

	; bc = tile
	ld a,(w7FrPen)
	and $78
	add a
	add a
	ld c,a
	ld a,>w7TextGfxBuffer
	adc $00
	ld b,a
	call @drawTile

	; Next tile (there is none after the 16th)
	ld a,(w7FrPen)
	and $07
	ld l,a
	ldh a,(<hFF8C)
	add l
	cp $09
	ret c
	ld a,(w7FrPen)
	cp $78
	ret nc
.ifdef CART_MBC3
	; Only the bits that wrapped around belong in the next tile.
	ld a,h
	cpl
	ld h,a
.else
	inc h
.endif
	ld a,c
	add $20
	ld c,a
	jr nc,@drawTile
	inc b

;;
; @param	bc	Tile (unchanged)
; @param	de	Letter (unchanged)
; @param	h	Shift table page or ink mask (unchanged)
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

.ifdef CART_MBC3
@masks:
	.db $ff $7f $3f $1f $0f $07 $03 $01

@drawBitplane:
	push bc
	push de
	push hl
	push bc ; destination, popped into hl after rst_jumpTable
	ld b,h
	ld c,$04
	ld a,(w7FrPen)
	and $07
	rst_jumpTable
	.dw @shift0 @shift1 @shift2 @shift3 @shift4 @shift5 @shift6 @shift7

	; Select the shortest rotation once per plane. Four rows per iteration
	; keep the entire line fast without a second copy of the font.
	.macro m_frTightPlane
	pop hl
-
	.rept 4
		ld a,(de)
		inc e
		.if \1 != 0
			.if \1 < 4
				.rept \1
					rrca
				.endr
			.endif
			.if \1 == 4
				swap a
			.endif
			.if \1 > 4
				.rept 8-\1
					rlca
				.endr
			.endif
			and b
		.endif
		cpl
		and (hl)
		ldi (hl),a
		inc l
	.endr
	dec c
	jr nz,-
	pop hl
	pop de
	pop bc
	ret
	.endm

@shift0:
	m_frTightPlane 0
@shift1:
	m_frTightPlane 1
@shift2:
	m_frTightPlane 2
@shift3:
	m_frTightPlane 3
@shift4:
	m_frTightPlane 4
@shift5:
	m_frTightPlane 5
@shift6:
	m_frTightPlane 6
@shift7:
	m_frTightPlane 7
.else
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
.endif

;;
; Same as _clearTextGfxBuffer, faster.
frTightClearBuffer:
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

;;
; Text scrolling in the inventory. The text moves by one tile (8 pixels) at a time, like the
; original one: then as many letters as possible are drawn at the pen, on the right side.
; @param[out]	a	Width of the character [w7FrChar]
frTightGetWidth:
	ld a,(w7FrChar)
	ld hl,frTightWidths
	rst_addAToHl
	ld a,(hl)
	ret

;;
; Width of the name: adds the character [w7FrChar] to w7FrPen.
frTightCountCharacter:
	call frTightGetWidth
	jr frTightMovePen

;;
; Draws the character [w7FrChar] at [w7FrPen] and moves the pen (there must be 8 pixels left).
frTightDrawInvCharacter:
	call frTightGetWidth
	ldh (<hFF8C),a
	ld a,(w7FrChar)
	cp $20
	jr z,@end
	cp FR_WIDE_SPACE
	jr z,@end
	cp FR_THIN_SPACE
	call nz,frTightDrawLetter
@end:
	ldh a,(<hFF8C)

frTightMovePen:
	ld hl,w7FrPen
	add (hl)
	ld (hl),a
	ret

;;
; The text has moved by one tile: empties the last one, and moves the pen too.
frTightShiftPen:
	ld hl,w7TextGfxBuffer+$1e0
	ld a,$ff
	ld b,$20
-
	ldi (hl),a
	dec b
	jr nz,-
	ld a,$f8
	jr frTightMovePen

;;
; The name of the item goes in the middle.
; @param	w7FrPen	Width of the name (more than $80 = too long, it will scroll)
; @param[out]	w7FrPen	Where it starts
; @param[out]	w7InvTextSpacesAfterName	Where it ends
frTightCenterName:
	ld hl,w7FrPen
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
; Lists of the menus (code/crossworldSecretList.s): draws the row in w7FrMenuText (see
; frTightMenuDraw), as wide as 16 characters.
; @param	bc	Destination (vram, lcd off)
frTightMenuRow:
	push bc
	call frTightClearBuffer
	xor a
	ld (w7FrPen),a
	ld hl,w7FrMenuText
	call frTightMenuDraw
	pop de
	ld hl,w7TextGfxBuffer
	ld bc,$0200
	jp copyMemoryBc

;;
; Same for the bottom box: two lines of 12 characters in w7FrMenuText, centered again, white
; on black, to w7d800.
frTightMenuBox:
	ld hl,w7FrMenuText+$c
	ld de,w7d800+$180
	call @line
	ld hl,w7FrMenuText
	ld de,w7d800

@line:
	push de
	push hl
	; Cut the spaces at the end, skip the ones at the beginning
	ld a,$0c
	ld b,a
	rst_addAToHl
-
	ld (hl),$00
	dec hl
	ld a,(hl)
	cp $20
	jr nz,+
	dec b
	jr nz,-
+
	pop hl
-
	ldi a,(hl)
	cp $20
	jr z,-
	dec hl

	call frTightMenuWidth
	ld a,$61
	sub b
	srl a
	ld (w7FrPen),a
	push hl
	call frTightClearBuffer
	pop hl
	call frTightMenuDraw

	pop de
	ld hl,w7TextGfxBuffer
	ld bc,$0180
-
	ldi a,(hl)
	cpl
	ld (de),a
	inc de
	dec bc
	ld a,b
	or c
	jr nz,-
	ret

;;
; @param	hl	Text ($00 = end)
; @param[out]	b	Width in pixels
frTightMenuWidth:
	push hl
	ld b,$00
-
	ldi a,(hl)
	or a
	jr z,+
	ld de,frTightWidths
	add e
	ld e,a
	jr nc,++
	inc d
++
	ld a,(de)
	add b
	ld b,a
	jr -
+
	pop hl
	ret

;;
; Draws a text at [w7FrPen] in w7TextGfxBuffer, in color 0. Codes:
;   $00 end    $02 the rest goes to the right end of the row    $03 xx go to pixel xx
; @param	hl	Text
frTightMenuDraw:
	ldi a,(hl)
	or a
	ret z
	cp $02
	jr z,@right
	cp $03
	jr z,@goto

	push hl
	ld (w7FrChar),a
	ld hl,frTightWidths
	rst_addAToHl
	ld a,(hl)
	ldh (<hFF8C),a
	ld a,(w7FrPen)
	cp $80
	jr nc,@next
	ld a,(w7FrChar)
	cp $20
	jr z,+
	ld a,$03
	ldh (<hFF8D),a
	call frTightDrawLetterWithColor
+
	ld hl,w7FrPen
	ldh a,(<hFF8C)
	add (hl)
	ld (hl),a
@next:
	pop hl
	jr frTightMenuDraw

@right:
	call frTightMenuWidth
	ld a,$7f
	sub b
	jr @setPen
@goto:
	ldi a,(hl)
@setPen:
	ld (w7FrPen),a
	jr frTightMenuDraw

.ifndef CART_MBC3
;;
; Prepares the texts of the current language, for _getTextAddress.
; @param	w7FrTight	1 = texts for the tight letters
frLoadTextTables:
	ld a,(wFrLanguage)
	add a
	ld b,a
	ld a,(w7FrTight)
	add b
	swap a
	ld hl,frLangTexts
	rst_addAToHl
	ld de,w7TextTableAddr
	ld b,$03
-
	ldi a,(hl)
	ld (de),a
	inc e
	dec b
	jr nz,-
	ld de,w7FrTextSplits
	ld b,$0b
-
	ldi a,(hl)
	ld (de),a
	inc e
	dec b
	jr nz,-
	ret

	.include "build/langText.s"
.endif
