; FR: blinking circles on the overworld map where a linked-secret reward waits
; (OPT_REWARD_MARKERS). Called from _mapMenu_drawSprites (bank 2) with callab;
; placed in a free bank (ages.s / seasons.s).
;
; - First game (not linked), once finished: the characters who give a reward
;   for a secret the other game handed out (other game's BEGAN flag set, own DONE
;   flag not set yet).
; - Linked game: Farore, when a return secret is waiting (same test as
;   frAutoFaroreSecret).

frDrawRewardMarkers:
	call frDrawMapHearts
	call frDrawSoftSoil
	ld a,(OPT_REWARD_MARKERS)
	or a
	ret z

	; Animated circle (like the warp destinations), built in wTmpcec0
	ld hl,wTmpcec0
	ld a,$01
	ldi (hl),a
	ld a,$0c
	ldi (hl),a
	ld a,$08
	ldi (hl),a
	ld a,(wFrameCounter)
	and $18
	rrca
	rrca
	add $10
	ldi (hl),a
	ld (hl),$07

	call checkIsLinkedGame
	jr nz,@linkedGame

	ld a,GLOBALFLAG_FINISHEDGAME
	call checkGlobalFlag
	ret z

	ld c,$00
@nextReceiver:
	push bc
.ifdef ROM_AGES
	ld a,GLOBALFLAG_FIRST_SEASONS_BEGAN_SECRET
.else
	ld a,GLOBALFLAG_FIRST_AGES_BEGAN_SECRET
.endif
	add c
	call frCheckOtherGameFlag
	jr z,@skipReceiver
	ld a,c
.ifdef ROM_AGES
	add GLOBALFLAG_FIRST_SEASONS_DONE_SECRET
.else
	add GLOBALFLAG_FIRST_AGES_DONE_SECRET
.endif
	call checkGlobalFlag
	jr nz,@skipReceiver

	ld a,c
	ld hl,frRewardReceiverSquares
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,(hl)
	call @drawAt
@skipReceiver:
	pop bc
	inc c
	ld a,c
	cp $0a
	jr c,@nextReceiver
	ret

@linkedGame:
	ld c,$00
@nextFarore:
	ld a,c
	cp $03
	jr z,@skipFarore
	cp $06
	jr z,@skipFarore
.ifdef ROM_AGES
	add GLOBALFLAG_FIRST_AGES_DONE_SECRET
.else
	add GLOBALFLAG_FIRST_SEASONS_DONE_SECRET
.endif
	push af
	call frCheckOtherGameFlag
	pop de
	jr z,@skipFarore
	ld a,d
	call checkGlobalFlag
	jr nz,@skipFarore
	ld a,c
.ifdef ROM_AGES
	add GLOBALFLAG_FIRST_AGES_BEGAN_SECRET
.else
	add GLOBALFLAG_FIRST_SEASONS_BEGAN_SECRET
.endif
	call checkGlobalFlag
	jr z,@skipFarore
	ld a,FR_FARORE_MAP_GROUP
	ld b,FR_FARORE_MAP_ROOM
	jr @drawAt
@skipFarore:
	inc c
	ld a,c
	cp $0a
	jr c,@nextFarore
	ret

;;
; @param	a	Map: 0 = present / Holodrum, 1 = past / Subrosia, $ff = none,
;			$fe = Seasons deku scrub (depends on the animal companion)
; @param	b	Room (square) on that map
@drawAt:
	cp $fe
	jr nz,+
	; Seasons deku scrub: Ricky's region or Moosh's / Dimitri's
	ld b,$79
	ld a,(wAnimalCompanion)
	cp $0b
	ld a,$00
	jr z,+
	ld b,$59
+
	ld hl,wTmpcec0

;;
; @param	a	Map (0 = present / Holodrum, 1 = past / Subrosia)
; @param	b	Room (square) on that map
; @param	hl	Sprite data (addSpritesToOam_withOffset)
frDrawMapSprite:
	ld e,a
	ld a,(wMapMenu.mode)
	cp e
	ret nz

	ld c,b
	ldde OVERWORLD_MAP_START_Y*8, OVERWORLD_MAP_START_X*8
.ifdef ROM_SEASONS
	ld a,(wMapMenu.mode)
	rrca
	jr nc,+
	ldde SUBROSIA_MAP_START_Y*8, SUBROSIA_MAP_START_X*8
+
.endif
	ld a,c
	and $f0
	srl a
	add d
	ld b,a
	ld a,c
	and $0f
	add a
	add a
	add a
	add e
	ld c,a
	jp addSpritesToOam_withOffset

; Square of the character who gives the reward for exchange i (map, room)
frRewardReceiverSquares:
.ifdef ROM_AGES
	; Secrets from Seasons, rewarded in Ages
	.db $00 $a1	; 0 King Zora
	.db $00 $70	; 1 Fairy
	.db $00 $1d	; 2 Troy
	.db $00 $57	; 3 Plen
	.db $01 $a5	; 4 Library (past)
	.db $00 $bd	; 5 Tokay
	.db $ff $00	; 6 Mamamu (never sets its DONE flag: no marker)
	.db $00 $79	; 7 Tingle
	.db $01 $1d	; 8 Goron Elder (past)
	.db $01 $13	; 9 Symmetry (past)
.else
	; Secrets from Ages, rewarded in Seasons
	.db $00 $d7	; 0 Clock shop
	.db $00 $e0	; 1 Graveyard
	.db $01 $04	; 2 Subrosian (Subrosia)
	.db $00 $5d	; 3 Diver
	.db $01 $33	; 4 Smith (Subrosia)
	.db $01 $72	; 5 Pirate (Subrosia)
	.db $01 $72	; 6 Temple (Subrosia)
	.db $fe $00	; 7 Deku scrub (depends on the companion)
	.db $00 $08	; 8 Biggoron
	.db $00 $c8	; 9 Ruul (mayor's house)
.endif

;;
; FR: the tree gfx slot ($9200-$93ff, see loadTreeGfx) also holds, put there by
; this project: the status bar game icon (tile $3f, OPT_HUD_GAME_ICON), the icons
; above Vasu's doors ($3a-$3d, OPT_DOOR_ICONS) and, in Ages, the status bar tiles
; of the Seasons items ($2c-$31: seasons, magnet polarity). Shops load the
; inventory graphics there, and the slot stayed marked as loaded after leaving,
; so that closing a menu reloaded the last shop's graphics anywhere.
; Called on every room load, before the room's own tree gfx (loaded after this,
; frRestoreHudIcon in bank $3f puts the game icon back after them): the slot is
; marked free and this project's tiles are put back.
frRestoreHudIconOnRoomLoad:
	xor a
	ld (wLoadedTreeGfxActive),a

.ifdef ROM_SEASONS
	; Coming from the caravan's room, the status bar used other tiles (see frRestoreHudIcon)
	ld hl,wStatusBarNeedsRefresh
	set 1,(hl)
.endif
	ld c,a
	call frRestoreHudExtras

	; Vasu's shop / Farore's library (OPT_DOORS_PLACE): icons of the doors
	ld a,(OPT_DOOR_ICONS)
	or a
	jr z,++
	ld a,(wActiveGroup)
	ld b,a
	ld a,(wActiveRoom)
	ld c,a
	ld a,b
	cp VASU_GROUP
	ld a,c
	jr nz,+
	cp VASU_ROOM
	jr z,@doors
+
	ld a,b
	cp FARORE_GROUP
	jr nz,++
	ld a,c
	cp FARORE_ROOM
	jr nz,++
@doors:
	ld hl,gfx_fr_door_icons
	ld de,$93a0
	ldbc $03, :gfx_fr_door_icons
	call queueDmaTransfer
++
	ld a,(OPT_HUD_GAME_ICON)
	or a
	ret z
	ld hl,gfx_fr_hud_icon
	ld de,$93f0
	ldbc $00, :gfx_fr_hud_icon
	jp queueDmaTransfer

;;
; FR: status bar tiles of the other game's items, in the tree gfx slot.
; Ages: $2c-$31 (seasons, magnet polarity).
; Seasons: $32-$36 (magnet polarity "S", harp): $5b-$5f are overwritten by the text box.
; @param	c	Tree gfx index that has just been loaded (0 if none)
frRestoreHudExtras:
.ifdef ROM_AGES
	ld a,c
	cp $03 ; shops: the inventory graphics (prices) use $2c-$31
	ret z
	ld hl,frHudExtraRaw
	ld de,$92c0
	ldbc $05, :frHudExtraRaw
.else
	ld hl,gfx_fr_hud_extra
	ld de,$9320
	ldbc $04, :gfx_fr_hud_extra
.endif
	jp queueDmaTransfer

.ifdef ROM_AGES
frHudExtraRaw:
	.incbin "gfx/ages/gfx_fr_hud_extra.bin"
.endif

;;
; FR: blinking hearts on the overworld map where a heart piece is still
; waiting (OPT_MAP_HEARTS). The table (frMapHearts) is generated by
; fr/make_completion.py: map, square, flag address, mask (set = taken).
frDrawMapHearts:
	ld a,(OPT_MAP_HEARTS)
	or a
	ret z
	ld a,(wFrameCounter)
	and $10
	ret z

	ld hl,frMapHearts
@next:
	ldi a,(hl)
	cp $ff
	ret z
	ld b,a
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	ld a,(de)
	and (hl)
	inc hl
	jr nz,@next

	push hl
	ld a,b
	ld b,c
	ld hl,@heartSprite
	call frDrawMapSprite
	pop hl
	jr @next

@heartSprite:
	.db $01
	.db $0c $08 $6c $05

;;
; FR: blinking sprout on the overworld map where there is soft soil with nothing
; planted yet (OPT_SOFT_SOIL), only on the squares Link has visited. It alternates
; with the hearts, as both can be on the same square.
frDrawSoftSoil:
	ld a,(OPT_SOFT_SOIL)
	or a
	ret z
	ld a,(wFrameCounter)
	and $10
	ret nz

	ld c,$00
@next:
	ld a,c
	ld hl,wGashaSpotsPlantedBitset
	call checkFlag
	jr nz,@skip

	; The spots are in the order of their subids (see gashaSpotRooms)
	ld a,c
	ld hl,@rooms
	rst_addAToHl
	ld b,(hl)

	ld hl,wPresentRoomFlags
	ld e,$00
.ifdef ROM_AGES
	bit 3,c
	jr z,+
	ld hl,wPastRoomFlags
	inc e
+
.endif
	ld a,b
	rst_addAToHl
	bit ROOMFLAG_BIT_VISITED,(hl)
	jr z,@skip

	push bc
	ld a,e
	ld hl,@sproutSprite
	call frDrawMapSprite
	pop bc
@skip:
	inc c
	bit 4,c
	jr z,@next
	ret

@sproutSprite:
	.db $01
	.db $0c $08 $6e $00

@rooms:
.ifdef ROM_AGES
	.db $05 $2c $30 $7b $90 $ad $cb $d7 ; present
	.db $01 $0a $28 $34 $55 $95 $d0 $ca ; past
.else
	.db $1f $22 $38 $3b $44 $3f $75 $80
	.db $89 $95 $a6 $ac $c0 $ef $f0 $c8
.endif
