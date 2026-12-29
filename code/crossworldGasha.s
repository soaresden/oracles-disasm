; FR: gasha seeds on the overworld map.
;
; - OPT_SOFT_SOIL: a blinking sprout where there is soft soil with nothing planted yet.
; - OPT_REMOTE_GASHA: the map shows the state of each soft soil (empty, growing, ripe).
;   A on such a square tells how many enemies are left to beat, or offers to plant a seed
;   or to open the nut from there. A on the gasha seeds in the inventory opens the list of
;   the soft soils (code/crossworldGashaMenu.s), and a message says when a nut is ripe.
;
; OPT_SOFT_SOIL concerns all the squares which Link has visited. OPT_REMOTE_GASHA only
; concerns the soft soil which he has found: most of it is under a bush, a rock or earth
; (planting there would make a nut float without its tree).
;
; Called from bank 2 with callab; placed in a free bank (ages.s / seasons.s).

.define FR_GASHA_RIPE		40	; enemies to beat (see interactionCodeb6)

; Return values of frGasha_getState
.define FR_GASHA_EMPTY		0
.define FR_GASHA_GROWING	1
.define FR_GASHA_IS_RIPE	2

; Position of the gasha seeds in the second page of the inventory (_subscreen1TreasureData)
.define FR_GASHA_INVENTORY_POS	$04

; For the list, in wMapMenu: free on the overworld map
.define wFrGashaSpot		wMapMenu.warpIndex	; selected gasha spot ($ff: none)
.define wFrGashaShowLink	wMapMenu.cbb8		; nonzero if Link is on this map
.define wFrGashaRedraw		wMapMenu.cbba		; nonzero to write the list again

; Rooms of the gasha spots, in the order of their subids (see gashaSpotRooms)
frGashaRooms:
.ifdef ROM_AGES
	.db $05 $2c $30 $7b $90 $ad $cb $d7 ; present
	.db $01 $0a $28 $34 $55 $95 $d0 $ca ; past
.else
	.db $1f $22 $38 $3b $44 $3f $75 $80
	.db $89 $95 $a6 $ac $c0 $ef $f0 $c8
.endif

; Room flag which is set once each soft soil has been found: ROOMFLAG_80 if it has to be
; uncovered (see applyStandardTileSubstitutions), else ROOMFLAG_VISITED
frGashaFoundFlags:
.ifdef ROM_AGES
	.db $80 $80 $80 $10 $80 $80 $80 $80
	.db $80 $80 $80 $80 $10 $80 $80 $80
.else
	.db $10 $80 $80 $80 $80 $80 $80 $80
	.db $80 $80 $10 $80 $80 $10 $10 $10
.endif

;;
; @param	c	Gasha spot
; @param[out]	a	FR_GASHA_EMPTY, FR_GASHA_GROWING or FR_GASHA_IS_RIPE
; @param[out]	hl	Address of the number of enemies beaten (if something is planted)
frGasha_getState:
	ld a,c
	ld hl,wGashaSpotsPlantedBitset
	call checkFlag
	ret z ; a = FR_GASHA_EMPTY

	ld a,c
	ld hl,wGashaSpotKillCounters
	rst_addAToHl
	ld a,(hl)
	cp FR_GASHA_RIPE
	ld a,FR_GASHA_GROWING
	ret c
	inc a
	ret

;;
; @param	c	Gasha spot
; @param[out]	b	Room
; @param[out]	hl	Address of its flags
frGasha_getRoom:
	ld a,c
	ld hl,frGashaRooms
	rst_addAToHl
	ld b,(hl)

	ld hl,wPresentRoomFlags
.ifdef ROM_AGES
	bit 3,c
	jr z,+
	ld hl,wPastRoomFlags
+
.endif
	ld a,b
	rst_addAToHl
	ret

;;
; @param	c	Gasha spot
; @param[out]	b	Room
; @param[out]	d	Its state (see frGasha_getState), or $ff if Link has not found it yet
; @param[out]	e	Number of enemies beaten (if something is planted)
frGasha_getSpot:
	call frGasha_getRoom
	ld e,(hl)
	ld a,c
	ld hl,frGashaFoundFlags
	rst_addAToHl
	ld a,(hl)
	and e
	ld d,a

	call frGasha_getState
	ld e,(hl)
	or a
	jr nz,+
	cp d
	jr nz,+
	dec a ; nothing planted, and not found
+
	ld d,a
	ret

;;
; @param[out]	c	Gasha spot on the square under the cursor
; @param[out]	cflag	c if there is one
frGasha_getSpotAtCursor:
	ld a,(wMapMenu.mode)
.ifdef ROM_AGES
	; 8 spots in the present, 8 in the past
	add a
	add a
	add a
	ld c,a
	ld b,$08
.else
	; None in Subrosia
	or a
	ret nz
	ld c,a
	ld b,$10
.endif
	ld hl,frGashaRooms
	rst_addAToHl
-
	ld a,(wMapMenu.cursorIndex)
	cp (hl)
	scf
	ret z
	inc hl
	inc c
	dec b
	jr nz,-
	xor a
	ret

;;
; Called while drawing the map.
frDrawSoftSoil:
	ld a,(OPT_REMOTE_GASHA)
	ld hl,OPT_SOFT_SOIL
	or (hl)
	ret z

	ld c,$00
@next:
	push bc
	call frGasha_getRoom
	bit ROOMFLAG_BIT_VISITED,(hl)
	jr z,@skip

	call frGasha_getSpot
	ld a,(OPT_REMOTE_GASHA)
	or a
	jr nz,@remote

	; OPT_SOFT_SOIL only: a sprout where nothing is planted, found or not
	bit 7,d
	jr z,+
	inc d
+
	ld a,d
	or a
	jr nz,@skip
	inc d ; same sprite as FR_GASHA_GROWING
	jr ++

@remote:
	bit 7,d
	jr z,++
	ld a,(OPT_SOFT_SOIL)
	or a
	jr z,@skip ; not found
	inc d
++
	; The ripe nuts are always there. The others blink, alternating with the hearts
	; (frDrawMapHearts), as both can be on the same square.
	ld a,d
	cp FR_GASHA_IS_RIPE
	jr z,+
	ld a,(wFrameCounter)
	and $10
	jr nz,@skip
+
	ld a,d
	add a
	add a
	add d
	ld hl,@sprites
	rst_addAToHl

	; a = map (Ages: 0 present, 1 past)
	xor a
.ifdef ROM_AGES
	bit 3,c
	jr z,+
	inc a
+
.endif
	call frDrawMapSprite
@skip:
	pop bc
	inc c
	bit 4,c
	jr z,@next
	ret

@sprites:
	.db $01 ; empty
	.db $0c $08 $70 $03
	.db $01 ; growing
	.db $0c $08 $6e $00
	.db $01 ; ripe
	.db $0c $08 $72 $06

;;
; A on a square of the map: changes the text if there is soft soil. If it is a question,
; the map goes to its state 3 (see frGasha_answer).
; @param	bc	Text of the square
; @param[out]	bc	Text to show
frGasha_checkSquare:
	ld a,(OPT_REMOTE_GASHA)
	or a
	ret z

	call frGasha_getSquareText
	ld a,d
	or a
	ret z
	ld a,$03
	ld (wMenuActiveState),a
	ret

;;
; @param	bc	Text of the square under the cursor
; @param[out]	bc	Text to show: another one if there is soft soil
; @param[out]	d	Nonzero if it is a question (see frGasha_doAnswer)
frGasha_getSquareText:
	push bc
	call frGasha_getSpotAtCursor
	ld d,$00
	jr c,+
	pop bc
	ret
+
	push de
	call frGasha_getSpot
	ld a,d
	pop de
	inc a
	jr nz,+

	; Not found yet: only OPT_SOFT_SOIL talks about it
	pop bc
	ld a,(OPT_SOFT_SOIL)
	or a
	ret z
	ld bc,TX_FR_GASHA_BURIED
	ret
+
	pop af
	call frGasha_getState
	or a
	jr z,@empty
	dec a
	jr z,@growing

	ld bc,TX_FR_GASHA_HARVEST
	jr @ask

@growing:
	ld a,FR_GASHA_RIPE
	sub (hl)
	call hexToDec ; c = tens, a = units
	swap c
	or c
	ld (wTextNumberSubstitution),a
	xor a
	ld (wTextNumberSubstitution+1),a
	ld bc,TX_FR_GASHA_GROWING
	ret

@empty:
	ld bc,TX_3509 ; "this soil is perfect for planting seeds"
	ld a,(wNumGashaSeeds)
	or a
	ret z
	ld (wTextNumberSubstitution),a
	xor a
	ld (wTextNumberSubstitution+1),a
	ld bc,TX_FR_GASHA_PLANT

@ask:
	; Not in the room where Link is: its soft soil, or its nut, is already there
	ld a,(wActiveGroup)
	ld hl,wMapMenu.mode
	cp (hl)
	jr nz,+
	ld a,(wActiveRoom)
	ld hl,wMapMenu.cursorIndex
	cp (hl)
	jr nz,+
	ld bc,TX_FR_GASHA_HERE
	ret
+
	inc d
	ret

;;
; State 3 of the map: waiting for the answer.
frGasha_answer:
	call retIfTextIsActive

	ld a,$01
	ld (wMenuActiveState),a

;;
; The question of frGasha_getSquareText has been answered.
frGasha_doAnswer:
	ld a,(wSelectedTextOption)
	or a
	ret nz

	call frGasha_getSpotAtCursor
	ret nc
	call frGasha_getState
	or a
	jr z,@plant

@harvest:
	ld a,c
	ld hl,wGashaSpotsPlantedBitset
	call unsetFlag

	; b = GASHATREASURE_X
.ifdef ROM_AGES
	callab interactionBank0b.frGashaGetTreasure
.else
	callab frGashaGetTreasure
.endif
	push bc
	callab bank2.frMapMenu_loadPopupData
	pop bc
	ld a,b
	or a ; GASHATREASURE_HEART_PIECE: its text has a sound
	ld a,SND_GETITEM
	call nz,playSound

	ld a,TEXTBOXFLAG_NOCOLORS | TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a
	ld a,b
	ld hl,@lowTextIndices
	rst_addAToHl
	ld c,(hl)
	ld b,>TX_3500
	jp showText

@plant:
	ld a,c
	ld hl,wGashaSpotsPlantedBitset
	call setFlag

	ld a,c
	ld hl,wGashaSpotKillCounters
	rst_addAToHl
	ld (hl),$00

	ld hl,wNumGashaSeeds
	ld a,(hl)
	sub $01
	daa
	ld (hl),a

	ld a,SND_GETSEED
	call playSound
	callab bank2.frMapMenu_loadPopupData
	ret

; Text of each treasure (same as interactionCodeb6)
@lowTextIndices:
	.db <TX_3503 <TX_3504 <TX_3504 <TX_3504 <TX_3504 <TX_3504 <TX_3505 <TX_3506
	.db <TX_3508 <TX_3507

;;
; A on the second page of the inventory, not on a ring: opens the list of the soft soils
; (code/crossworldGashaMenu.s) if the cursor is on the gasha seeds.
frGasha_openList:
	ld a,(OPT_REMOTE_GASHA)
	or a
	ret z
	ld a,(wInventorySubmenu1CursorPos)
	cp FR_GASHA_INVENTORY_POS
	ret nz
	ld a,TREASURE_GASHA_SEED
	call checkTreasureObtained
	ret nc

	ld a,SND_SELECTITEM
	call playSound

	; State 4 of the map menu, on the next frame
	ld hl,wMenuUnionStart
	ld b,wMenuUnionEnd - wMenuUnionStart
	call clearMemory ; a = 0
	ld (wSubmenuState),a
	ld (wTextIsActive),a ; stops the text of the inventory
	dec a
	ld (wFrGashaSpot),a
	ld a,$02
	ld (wOpenedMenuType),a
	ld a,$04
	ld (wMenuActiveState),a
	ret

;;
; Called on every frame of the game while no menu is open: message when a nut is ripe.
;
; The number of enemies beaten goes on after FR_GASHA_RIPE (up to $ff), without any effect:
; its bit 7 is set once the message has been shown, so that it is in the save file too.
frGasha_checkRipe:
	ld a,(OPT_REMOTE_GASHA)
	or a
	ret z

	; One spot per frame
	ld a,(wFrameCounter)
	and $0f
	ld c,a
	call frGasha_getState
	cp FR_GASHA_IS_RIPE
	ret nz
	bit 7,(hl)
	ret nz

	; Not during a cutscene, a transition or another text
	ld b,h
	ld c,l
	ld a,(wPaletteThread_mode)
	ld hl,wTextIsActive
	or (hl)
	ld hl,wMenuDisabled
	or (hl)
	ld hl,wDisableLinkCollisionsAndMenu
	or (hl)
	ld hl,wDisabledObjects
	or (hl)
	ld hl,wLinkDeathTrigger
	or (hl)
	ld hl,wLinkPlayingInstrument
	or (hl)
	ret nz

	ld h,b
	ld l,c
	set 7,(hl)
	ld a,SND_COMPASS ; as with the discovery ring
	call playSound
	ld bc,TX_FR_GASHA_NUT_RIPE
	jp showText
