; FR: rings appraised at a distance (OPT_REMOTE_APPRAISAL).
;
; - When Link has just received a ring: Vasu's appraisal is offered on the spot, for the same
;   price (20 rupees), and with the same texts. A ring which Link has already is bought back
;   for 30 rupees, as in the shop.
; - A on the unappraised rings in the inventory opens Vasu's appraisal menu.
;
; Nothing changes before the first visit to Vasu's (he explains the rings, and gives the
; ring box). The ring for 100 appraised rings is still given by Vasu in person: a message
; says when he has it.

; Position of the unappraised rings in the second page of the inventory
; (_subscreen1TreasureData)
.define FR_RING_INVENTORY_POS	$0e

; Frames without any text or cutscene before the question
.define FR_RING_DELAY		20

;;
; Called on every frame of the game while no menu is open (b2_updateMenus).
frUpdateMessages:
	call frRing_update
	callab frGasha_checkRipe
	ret

;;
; A on the second page of the inventory, not on a ring of the ring box.
frInventory_openMenu:
	call frRing_openMenu
	callab frGasha_openList
	ret

;;
frRing_openMenu:
	ld a,(OPT_REMOTE_APPRAISAL)
	or a
	ret z
	ld a,(wInventorySubmenu1CursorPos)
	cp FR_RING_INVENTORY_POS
	ret nz
	ld a,GLOBALFLAG_OBTAINED_RING_BOX
	call checkGlobalFlag
	ret z
	ld a,(wNumUnappraisedRingsBcd)
	or a
	ret z

	ld a,SND_SELECTITEM
	call playSound

	; State 0 of the ring menu, on the next frame
	ld hl,wMenuUnionStart
	ld b,wMenuUnionEnd - wMenuUnionStart
	call clearMemory ; a = 0
	ld (wRingMenu_mode),a
	ld (wSubmenuState),a
	ld (wMenuActiveState),a
	ld (wTextIsActive),a ; stops the text of the inventory
	ld (wFrRingNew),a

	; The text box follows the camera, which isn't at 0 in the large rooms (dungeons). Same
	; as in the map menu; the camera is put back when the menu closes.
	ldh (<hCameraY),a
	ldh (<hCameraX),a
	ld (wScreenOffsetY),a
	ld (wScreenOffsetX),a

	ld a,$04
	ld (wOpenedMenuType),a
	ret

;;
frRing_update:
	ld a,(OPT_REMOTE_APPRAISAL)
	or a
	ret z
	ld a,(wFrRingState)
	or a
	jr z,@waiting

	ld b,a
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,b
	dec a
	jr z,@answered
	dec a
	jp z,@showDescription
	jp @showResult

@waiting:
	; The ring for 100 appraised rings
	ld a,GLOBALFLAG_APPRAISED_HUNDREDTH_RING
	call checkGlobalFlag
	ld hl,wFrRingGiftTold
	jr nz,+
	ld (hl),$00
	jr @checkNewRing
+
	ld a,(hl)
	or a
	jr nz,@checkNewRing
	call @checkLinkIsFree
	ret nz
	ld a,$01
	ld (wFrRingGiftTold),a
	ld bc,TX_FR_RING_GIFT
	jp showText

@checkNewRing:
	ld a,(wFrRingNew)
	or a
	ret z

	; Vasu hasn't explained the rings yet, or he has appraised this one in the meantime
	ld a,GLOBALFLAG_OBTAINED_RING_BOX
	call checkGlobalFlag
	jr z,@forget
	ld a,(wNumUnappraisedRingsBcd)
	or a
	jr z,@forget

	call @checkLinkIsFree
	ret nz

	ld a,RUPEEVAL_020
	call cpRupeeValue
	ld bc,TX_FR_RING_POOR
	jr nz,@forgetAndShowText

	ld a,$01
	ld (wFrRingState),a
	ld bc,TX_FR_RING_ASK
	jp showText

@forgetAndShowText:
	call showText
@forget:
	xor a
	ld (wFrRingNew),a
	ld (wFrRingState),a
	ret

@answered:
	ld a,(wSelectedTextOption)
	or a
	jr nz,@forget
	ld a,RUPEEVAL_020
	call cpRupeeValue
	jr nz,@forget
	ld a,RUPEEVAL_020
	call removeRupeeValue

	ld hl,wFrRingNew
	dec (hl)
	ld hl,wNumRingsAppraised
	call incHlRefWithCap

	; The last ring of the list: it leaves it now, so that it can't be paid twice
	ld hl,wUnappraisedRings
	ld a,(wNumUnappraisedRingsBcd)
	call @bcdToHex
	dec a
	rst_addAToHl
	ld a,(hl)
	and $3f
	ld (hl),$ff
	ld c,a
	ld hl,wRingsObtained
	call checkFlag
	jr nz,+
	ld a,c
	call setFlag
	ld a,c
	jr ++
+
	ld a,c
	or $80 ; Link has it already
++
	ld (wFrRingValue),a
	callab bank3f.realignUnappraisedRings
	call @check100thRing

	; No name and no description for a ring that Link has already (OPT_LESS_GRIND)
	ld hl,wFrRingValue
	ld a,(OPT_LESS_GRIND)
	or a
	jr z,+
	bit 7,(hl)
	jr nz,@showResult
+
	ld a,$02
	ld (wFrRingState),a
	ld a,(hl)
	and $3f
	add <TX_3040
	ld (wTextSubstitutions+2),a
	ld bc,TX_301c ; "I call this the..."
	jp showText

@showDescription:
	ld a,$03
	ld (wFrRingState),a
	ld a,(wFrRingValue)
	and $3f
	add <TX_3080
	ld c,a
	ld b,>TX_3000
	jp showText

@showResult:
	xor a
	ld (wFrRingState),a
	ld a,(wFrRingValue)
	rlca
	ld bc,TX_3017 ; "I'll put it in your ring box"
	jp nc,showText

	ld c,RUPEEVAL_030
	ld a,TREASURE_RUPEES
	call giveTreasure
	ld bc,TX_3007 ; "You already have this"
	jp showText

;;
; @param[out]	zflag	z if Link has been free to move for a while: no text, no cutscene, no
;			transition (same as frGasha_checkRipe), no race with Maple, not in the air
@checkLinkIsFree:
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
	ld hl,wIsMaplePresent
	or (hl)
	ld hl,wLinkInAir
	or (hl)
	ld hl,wFrRingDelay
	jr z,+
	ld (hl),FR_RING_DELAY
	ret
+
	ld a,(hl)
	or a
	ret z
	dec (hl)
	or a
	ret

;;
; @param[in,out]	a	Number (0-64)
@bcdToHex:
	ld b,a
	and $f0
	swap a
	ld c,a
	add a
	add a
	add c
	add a ; * 10
	ld c,a
	ld a,b
	and $0f
	add c
	ret

;;
; Same condition as _frRingMenu_check100thRing.
@check100thRing:
	ld a,(OPT_LESS_GRIND)
	or a
	ld a,(wNumRingsAppraised)
	jr nz,+
	cp 100
	ret nz
	jr ++
+
	cp 50
	ret c
	ld a,HUNDREDTH_RING
	call frRing_checkHasRing
	ret nz
++
	ld a,GLOBALFLAG_APPRAISED_HUNDREDTH_RING
	jp setGlobalFlag

frRing_checkHasRing:
	m_FrCheckHasRing
