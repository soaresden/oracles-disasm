; FR: letters and numbers around the overworld map (OPT_MAP_COORDS), and list of the soft
; soils (OPT_REMOTE_GASHA).

; Small letters and numbers (fr/make_gasha_font.py), in vram bank 0
.define FR_MAPFONT_VRAM		$8c00
.define FR_MAPFONT_LETTERS	$c0
.define FR_MAPFONT_NUMBERS	FR_MAPFONT_LETTERS + $10
.define FR_MAPFONT_DASH		FR_MAPFONT_LETTERS + $39
.define FR_MAPFONT_BLANK	FR_MAPFONT_LETTERS + $3a

; The numbers again, in color 1 instead of 0: enemies left, in the list of the soft soils.
; They take the place of the graphics of the dungeon maps (gfx_minimap_tiles_dungeon).
.define FR_MAPFONT_COUNTS_VRAM	$8900
.define FR_MAPFONT_COUNTS	$90

; BG palettes of the map menu, whose color 3 is black
.define FR_MAPFONT_PAL_NORMAL	$04
.ifdef ROM_AGES
.define FR_MAPFONT_PAL_DARK	$02
.define FR_MAPFONT_PAL_SELECTED	$03
.else
.define FR_MAPFONT_PAL_SELECTED	$01
.endif

; Same thing for their color 1, and number of enemies left from which they are used
.define FR_GASHA_PAL_RED	$00
.define FR_GASHA_PAL_ORANGE	$03
.define FR_GASHA_PAL_GREEN	$06
.define FR_GASHA_RED_FROM	26
.define FR_GASHA_ORANGE_FROM	11

;;
; Called while the map menu is loading (screen off), once its graphics and its tilemap are
; ready.
frMapLoading:
	ld a,(wSubmenuState)
	or a
	call nz,frLoadMapCounts ; list of the soft soils
	ld a,(OPT_MAP_COORDS)
	or a
	ret z

;;
; Letters above the map (columns), numbers on its left (rows).
frDrawMapCoords:
	call frLoadMapFont
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap + (OVERWORLD_MAP_START_Y-1)*$20 + OVERWORLD_MAP_START_X-1
	ldbc OVERWORLD_WIDTH, OVERWORLD_HEIGHT
.ifdef ROM_SEASONS
	ld a,(wMapMenu.mode)
	rrca
	jr nc,+
	ld hl,w4TileMap + (SUBROSIA_MAP_START_Y-1)*$20 + SUBROSIA_MAP_START_X-1
	ldbc SUBROSIA_WIDTH, SUBROSIA_HEIGHT
+
.endif
	ld d,FR_MAPFONT_PAL_NORMAL
	push hl
	ld a,FR_MAPFONT_BLANK
	call frDrawMapFontTile
	ld a,FR_MAPFONT_LETTERS
-
	call frDrawMapFontTile
	inc a
	dec b
	jr nz,-
	pop hl

	ld b,FR_MAPFONT_NUMBERS+1
-
	ld a,$20
	rst_addAToHl
	ld a,b
	call frDrawMapFontTile
	dec hl
	inc b
	dec c
	jr nz,-
	xor a
	ld ($ff00+R_SVBK),a
	ret

;;
; Letters and numbers: color 0 on a black background (color 3). The screen must be off.
frLoadMapFont:
	xor a
	ld ($ff00+R_VBK),a
	ld hl,@font
	ld de,FR_MAPFONT_VRAM
	ld bc,@fontEnd-@font
-
	ldi a,(hl)
	cpl
	ld (de),a
	inc de
	ld (de),a
	inc de
	dec bc
	ld a,b
	or c
	jr nz,-
	ret

@font:
	.incbin "gfx/common/gfx_fr_gasha_font.bin"
@fontEnd:

;;
; Numbers from 0 to 40: color 1 on a black background (color 3). The screen must be off.
frLoadMapCounts:
	xor a
	ld ($ff00+R_VBK),a
	ld hl,frLoadMapFont@font + (FR_MAPFONT_NUMBERS - FR_MAPFONT_LETTERS)*8
	ld de,FR_MAPFONT_COUNTS_VRAM
	ld bc,(FR_GASHA_RIPE+1)*8
-
	ld a,$ff
	ld (de),a
	inc de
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
; @param	a	Tile
; @param	d	Palette
; @param	hl	Address in w4TileMap (incremented)
frDrawMapFontTile:
	ld (hl),a
	set 2,h ; w4AttributeMap
	ld (hl),d
	res 2,h
	inc hl
	ret


; List of the soft soils (OPT_REMOTE_GASHA), opened with A on the gasha seeds of the
; inventory. It is a mode of the map menu (wMenuActiveState = 4, see bank2.s).
;
; Left: the overworld map, with the cursor on the selected square. Right: the 16 soft soils
; of the game, one per row: square (A4: column A, row 4), then an icon (soil, sprout or
; nut) and the number of enemies left. There is less room in Seasons, whose map is wider:
; the number takes the place of the sprout. Those which have not been found yet are only
; a dash.
; In Ages, the first 8 are in the present, the last 8 in the past: the map changes when the
; selection goes from ones to the others.
;
; A does the same as on the map (frGasha_getSquareText, frGasha_doAnswer).

; The map is moved to the left, after its numbers; the list takes the other columns
.define FR_GASHA_MAP_SHIFT	OVERWORLD_MAP_START_X-1
.define FR_GASHA_LIST_X		OVERWORLD_WIDTH+1
.define FR_GASHA_LIST_WIDTH	19-OVERWORLD_WIDTH
.ifdef ROM_AGES
.define FR_GASHA_NAME_X		FR_GASHA_LIST_X+1
.else
.define FR_GASHA_NAME_X		FR_GASHA_LIST_X
.endif
.define FR_GASHA_ICON_X		FR_GASHA_NAME_X+2

;;
frGashaMenu_run:
	ld a,(wSubmenuState)
	rst_jumpTable
	.dw @state0
	.dw @state1
	.dw @state2

;;
; State 0: loads the map of the selected spot, and the list
@state0:
	call disableLcd

	call frLoadMapFont

	ld a,(wFrGashaSpot)
	inc a
	call z,@selectFirst

	; The map menu shows the map where Link is: make it believe that he is outside, in the
	; era of the selected spot
	ld a,$01
	ld (wSubmenuState),a ; see frMapLoading
	xor a
	ld (wMenuActiveState),a ; loading (see frDrawRewardMarkers)
.ifdef ROM_AGES
	ld a,(wTilesetFlags)
	push af
	ld c,a
	and TILESETFLAG_PAST
	ld b,a
	ld a,(wFrGashaSpot)
	inc a
	jr z,+
	dec a
	and $08
	swap a ; TILESETFLAG_PAST for the last 8 spots
	ld b,a
+
	ld a,c
	and $ff - TILESETFLAG_PAST - TILESETFLAG_DUNGEON
	or b
	ld (wTilesetFlags),a
	cp c
	ld a,$01
	jr z,+
	dec a
+
	push af
	callab bank2.frMapMenu_state0
	pop af
	ld (wFrGashaShowLink),a
	pop af
	ld (wTilesetFlags),a
.else
	ld hl,wMinimapGroup
	ld a,(hl)
	push af
	ld b,$01
	or a
	jr z,+
	cp $02
	jr z,+
	cp $03
	jr z,+
	ld (hl),$00
	dec b
+
	push bc
	callab bank2.frMapMenu_state0
	pop bc
	ld a,b
	ld (wFrGashaShowLink),a
	pop af
	ld (wMinimapGroup),a
.endif
	ld a,$04
	ld (wMenuActiveState),a

	call @setCursor

	; Move the map to the left
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap
	call @shift
	ld hl,w4AttributeMap
	call @shift
	xor a
	ld ($ff00+R_SVBK),a

	call @drawList
	jp @drawSprites

@shift:
	ld d,h
	ld e,FR_GASHA_MAP_SHIFT
	ld bc,$0240 - FR_GASHA_MAP_SHIFT
-
	ld a,(de)
	ldi (hl),a
	inc de
	dec bc
	ld a,b
	or c
	jr nz,-
	ret

;;
; State 1: waiting for input
@state1:
	ld a,(wPaletteThread_mode)
	or a
	call z,@checkInput

@drawSprites:
	ld a,(wFrGashaSpot)
	inc a
	jr z,+
	callab bank2.frMapMenu_drawCursor
+
	ld a,(wFrGashaShowLink)
	or a
	jr z,+
	callab bank2.frMapMenu_drawArrow
+
	callab frDrawSoftSoil

	; Same move as the map
	ld hl,wOam+1
	ldh a,(<hOamTail)
	srl a
	srl a
	jr z,++
	ld b,a
-
	ld a,(hl)
	sub FR_GASHA_MAP_SHIFT*8
	ld (hl),a
.ifdef ROM_SEASONS
	; Right half of the cursor on the last column: it would hide the list
	cp FR_GASHA_LIST_X*8 + 1
	jr c,+
	ld (hl),$00
+
.endif
	inc l
	inc l
	inc l
	inc l
	dec b
	jr nz,-
++
	; Icons of the list
	ld c,$00
@nextIcon:
	push bc
	callab frGasha_getSpot
	ld a,d
	inc a
	jr z,@skipIcon
.ifdef ROM_SEASONS
	cp FR_GASHA_GROWING+1
	jr z,@skipIcon ; its number is there
.endif
	push de
	call @getRow
	pop de
	add a
	add a
	add a
	add $0c
	ld b,a
	ld c,FR_GASHA_ICON_X*8 + 8
	ld a,d
	add a
	add a
	add d
	ld hl,@iconSprites
	rst_addAToHl
	call addSpritesToOam_withOffset
@skipIcon:
	pop bc
	inc c
	bit 4,c
	jp z,@nextIcon

	; Line under the selected square
	ld a,(wFrGashaSpot)
	ld c,a
	inc a
	ret z
	call @getRow
	add a
	add a
	add a
	add $10
	ld b,a
	ld c,FR_GASHA_NAME_X*8 + 8
	ld hl,@lineSprite
	jp addSpritesToOam_withOffset

@lineSprite:
	.db $02
	.db $00 $00 $74 $05
	.db $00 $08 $74 $05

; Same as in frDrawSoftSoil
@iconSprites:
	.db $01 ; empty
	.db $00 $00 $70 $03
	.db $01 ; growing
	.db $00 $00 $6e $00
	.db $01 ; ripe
	.db $00 $00 $72 $06

;;
; State 2: asked whether to plant or harvest; waiting for the answer
@state2:
	call @checkAnswer
	jp @drawSprites

@checkAnswer:
	call retIfTextIsActive
	ld a,$01
	ld (wSubmenuState),a
	ld (wFrGashaRedraw),a
	jpab frGasha_doAnswer

;;
@checkInput:
	call retIfTextIsActive

	ld a,(wFrGashaRedraw)
	or a
	call nz,@drawList

	ld a,(wKeysJustPressed)
	bit BTN_BIT_A,a
	jr nz,@pressedA
	and BTN_B | BTN_START | BTN_SELECT
	jr nz,@close

	call getInputWithAutofire
	ld b,$01
	bit BTN_BIT_DOWN,a
	jr nz,@move
	ld b,$ff
	bit BTN_BIT_UP,a
	jr nz,@move
.ifdef ROM_AGES
	; Left or right: the first one of the other era
	and BTN_LEFT | BTN_RIGHT
	ret z
	ld a,(wFrGashaSpot)
	and $08
	xor $08
	dec a
	ld c,a
	ld b,$01
	jr @moveFrom
.else
	ret
.endif

@close:
	jpab bank2.frCloseMenu

@move:
	ld a,(wFrGashaSpot)
	ld c,a
@moveFrom:
	call @findSpot
	ret nc
	ld hl,wFrGashaSpot
	ld b,(hl)
	cp b
	ret z
	ld (hl),a
	push bc
	push af
	ld a,SND_MENU_MOVE
	call playSound
	pop af
	pop bc
.ifdef ROM_AGES
	xor b
	and $08
	jr z,+
	xor a
	ld (wSubmenuState),a ; load the map of the other era
	ret
+
.endif
	call @setCursor
	jp @drawList

@pressedA:
	ld a,(wFrGashaSpot)
	inc a
	ret z

	; Text at the bottom, or at the top if the square is in the lower half (as on the map)
	ld a,(wMapMenu.cursorIndex)
	cp $80
	ld a,$03
	jr c,+
	xor a
+
	ld (wTextboxPosition),a
	ld a,TEXTBOXFLAG_NOCOLORS | TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a

	callab frGasha_getSquareText
	ld a,d
	or a
	jr z,+
	ld a,$02
	ld (wSubmenuState),a
+
	jp showText

;;
; Selects the first spot discovered (in Ages, where Link is if possible)
@selectFirst:
	ld c,$ff
.ifdef ROM_AGES
	ld a,(wTilesetFlags)
	and TILESETFLAG_PAST
	jr z,+
	ld c,$07
+
.endif
	ld b,$01
	call @findSpot
	ret nc
	ld (wFrGashaSpot),a
	ret

;;
; @param	b	$01: next, $ff: previous
; @param	c	Where to start from
; @param[out]	a	Next or previous spot discovered
; @param[out]	cflag	c if there is one
@findSpot:
	ld a,$10
-
	push af
	ld a,c
	add b
	and $0f
	ld c,a
	push bc
	callab frGasha_getSpot
	pop bc
	inc d
	jr nz,+
	pop af
	dec a
	jr nz,-
	ret
+
	pop af
	ld a,c
	scf
	ret

;;
; Puts the cursor of the map on the selected spot
@setCursor:
	ld a,(wFrGashaSpot)
	ld c,a
	inc a
	ret z
	callab frGasha_getSpot
	ld a,b
	ld (wMapMenu.cursorIndex),a
	ret

;;
; @param	c	Gasha spot
; @param[out]	a	Its row on the screen
@getRow:
	ld a,c
	inc a
.ifdef ROM_AGES
	cp $09
	ret c
	inc a ; empty row between the present and the past
.endif
	ret

;;
; Writes the list in the tilemap, and copies it to vram
@drawList:
	xor a
	ld (wFrGashaRedraw),a
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a

	; Black columns
	ld hl,w4TileMap + FR_GASHA_LIST_X
	ld c,18 ; rows
@nextRow:
	ld b,FR_GASHA_LIST_WIDTH
-
	ld (hl),FR_MAPFONT_BLANK
	set 2,h
	ld (hl),FR_MAPFONT_PAL_NORMAL
	res 2,h
	inc hl
	dec b
	jr nz,-
	ld a,$20 - FR_GASHA_LIST_WIDTH
	rst_addAToHl
	dec c
	jr nz,@nextRow

	ld c,$00
@nextSpot:
	push bc
	call @drawSpot
	pop bc
	inc c
	bit 4,c
	jr z,@nextSpot

	xor a
	ld ($ff00+R_SVBK),a
	jpab bank2.frMapMenu_copyTilemapToVram

;;
; @param	c	Gasha spot
@drawSpot:
	; hl = address in the tilemap
	call @getRow
	swap a
	ld l,a
	and $0f
	ld h,a
	ld a,l
	and $f0
	ld l,a
	add hl,hl
	ld de,w4TileMap + FR_GASHA_NAME_X
	add hl,de
	push hl
	callab frGasha_getSpot ; b = room, d = state, e = enemies beaten
	pop hl

	ld a,d
	inc a
	jr nz,+
	ld d,FR_MAPFONT_PAL_NORMAL
	ld a,FR_MAPFONT_DASH
	call frDrawMapFontTile
	ld a,FR_MAPFONT_DASH
	jp frDrawMapFontTile
+
	; e = number of enemies left ($00: not growing)
	dec a
	cp FR_GASHA_GROWING
	ld a,$00
	jr nz,+
	ld a,FR_GASHA_RIPE
	sub e
+
	ld e,a

	; d = palette: selected, or on the other map
	ld d,FR_MAPFONT_PAL_NORMAL
	ld a,(wFrGashaSpot)
	cp c
	jr nz,+
	ld d,FR_MAPFONT_PAL_SELECTED
+
.ifdef ROM_AGES
	xor c
	and $08
	jr z,+
	ld d,FR_MAPFONT_PAL_DARK
+
.endif

	ld a,b
	and $0f
	add FR_MAPFONT_LETTERS
	call frDrawMapFontTile
	ld a,b
	swap a
	and $0f
	add FR_MAPFONT_NUMBERS+1
	call frDrawMapFontTile
.ifdef ROM_AGES
	inc hl ; icon: sprite
.endif
	ld a,e
	or a
	ret z ; not growing

	; Red, then orange, then green when the nut is about to ripen
	ld d,FR_GASHA_PAL_RED
	cp FR_GASHA_RED_FROM
	jr nc,@drawCount
	ld d,FR_GASHA_PAL_ORANGE
	cp FR_GASHA_ORANGE_FROM
	jr nc,@drawCount
	ld d,FR_GASHA_PAL_GREEN
.ifdef ROM_AGES
	ld a,(wMapMenu.mode)
	add d ; the next palette is greener in the past
	ld d,a
	ld a,e
.endif
@drawCount:
	add FR_MAPFONT_COUNTS
	jp frDrawMapFontTile
