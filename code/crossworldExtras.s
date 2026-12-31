; FR: code of the v2.3 options, in a bank that the original games leave empty (ages.s /
; seasons.s). Called with callab.

;;
; OPT_GALE_DUNGEON: a gale seed used in a dungeon takes Link back to its entrance.
;
; The entrance is the death respawn point: every dungeon sets it when its name is shown
; ("save and quit" uses it too), and leaving the dungeon sets another one, in the
; overworld. So it is a dungeon room (groups 4-5) only while Link is in that dungeon.
;
; @param[out]	c	$01 if the seed can be used here
frCheckGaleInDungeon:
	ld c,$00
	ld a,(OPT_GALE_DUNGEON)
	or a
	ret z
	ld a,(wTilesetFlags)
	and TILESETFLAG_DUNGEON | TILESETFLAG_SIDESCROLL | TILESETFLAG_OUTDOORS
	cp TILESETFLAG_DUNGEON
	ret nz
	ld a,(wDeathRespawnBuffer.group)
	cp $04
	ret c
	cp $06
	ret nc
	inc c
	ret

;;
; Link left the screen with the gale seed: warp to the entrance of the dungeon. (The
; interaction that shows its name, INTERACID_DUNGEON_STUFF, resets the dungeon's
; mechanisms, as when walking in: it recognizes this warp by the $10 in wWarpTransition.)
;
; @param[out]	c	$01 if the warp was started
frWarpToDungeonEntrance:
	call frCheckGaleInDungeon
	ld a,c
	or a
	ret z

	; In the cave of the bosses, give up (Link respawns near the portal)
	xor a
	ld (wFrBossRush),a

	ld hl,wDeathRespawnBuffer.group
	ldi a,(hl)
	or $80
	ld (wWarpDestGroup),a
	ld a,(hl)
	ld (wWarpDestRoom),a
	ld a,(wDeathRespawnBuffer.y)
	and $f0
	ld b,a
	ld a,(wDeathRespawnBuffer.x)
	swap a
	and $0f
	or b
	ld (wWarpDestPos),a
	ld a,TRANSITION_DEST_FALL | $10
	ld (wWarpTransition),a
	ld a,$03
	ld (wWarpTransition2),a

	xor a
	ld (wMenuDisabled),a
	ld (wLinkCanPassNpcs),a
	ld (wDisableScreenTransitions),a
	ret

;;
; A pressed on a slot of the ring box in the inventory: put on or take off this ring.
; Without OPT_THREE_RINGS, putting on a ring takes the other one off, like in the original
; games.
;
; @param	c	Ring in this slot ($ff if none)
frToggleRing:
	ld a,(OPT_THREE_RINGS)
	or a
	jr nz,@threeRings

	ld a,(wActiveRing)
	cp c
	jr nz,@setFirst
	inc a
	ret z
@removeFirst:
	ld c,$ff
@setFirst:
	ld a,c
	ld (wActiveRing),a
@sound:
	ld a,SND_SELECTITEM
	jp playSound

@threeRings:
	ld a,c
	inc a
	ret z

	; Already worn?
	ld b,$00
	ld hl,wActiveRing2
	cp (hl)
	jr z,@set
	inc l
	cp (hl)
	jr z,@set
	ld a,(wActiveRing)
	cp c
	jr z,@removeFirst

	; No: is there room for it?
	inc a
	jr z,@setFirst
	ld b,c
	inc b
	ld l,<wActiveRing2
	ld a,(hl)
	or a
	jr z,@set
	inc l
	ld a,(hl)
	or a
	jr z,@set
	ld a,SND_ERROR
	jp playSound
@set:
	ld (hl),b
	jr @sound

;;
; Leaving the menu that fills the ring box: the rings that were put away aren't worn
; anymore (wActiveRing is already done).
frRemoveRingsNotInBox:
	ld hl,wActiveRing2
	call @check
	inc l ; wActiveRing3
@check:
	ld c,(hl)
	dec c
	push hl
	ld hl,wRingBoxContents
	ld b,$05
-
	ldi a,(hl)
	cp c
	jr z,@found
	dec b
	jr nz,-
	pop hl
	ld (hl),b ; 0
	ret
@found:
	pop hl
	ret

;;
; OPT_RING_ATTACKS: with A or B, Link uses the attack of the creature that he's turned
; into (one at a time).
;
; @param	d	Link
frTransformedAttack:
	ld a,(OPT_RING_ATTACKS)
	or a
	ret z
	ld a,(wGameKeysJustPressed)
	and BTN_A | BTN_B
	ret z

	ld e,SpecialObject.id
	ld a,(de)
	sub SPECIALOBJECTID_LINK_AS_SUBROSIAN
	cp $05
	ret nc
	ld hl,@items
	rst_addAToHl
	ld b,(hl)

	; The Subrosian's fire: not before Link has fire
	ld a,b
	cp ITEMID_EMBER_SEED
	jr nz,+
	ld a,TREASURE_EMBER_SEEDS
	call checkTreasureObtained
	ret nc
+
	ldhl FIRST_DYNAMIC_ITEM_INDEX, Item.id
-
	ld a,(hl)
	cp b
	ret z
	inc h
	ld a,h
	cp LAST_DYNAMIC_ITEM_INDEX+1
	jr c,-

	call getFreeItemSlot
	ret nz
	inc (hl)
	inc l
	ld (hl),b

	; Link's direction and position
	push de
	ld de,w1Link.direction
	ld l,Item.direction
	ld b,$08
	call copyMemoryReverse
	pop de
	ret

@items:
	.db ITEMID_EMBER_SEED	; SPECIALOBJECTID_LINK_AS_SUBROSIAN
	.db ITEMID_SWORD_BEAM	; SPECIALOBJECTID_LINK_AS_RETRO
	.db ITEMID_FR_ROCK	; SPECIALOBJECTID_LINK_AS_OCTOROK
	.db ITEMID_FR_ARROW	; SPECIALOBJECTID_LINK_AS_MOBLIN
	.db ITEMID_FR_MOUTH	; SPECIALOBJECTID_LINK_AS_LIKELIKE

;;
; New game menu: has at least one of the files finished both games? Then the hero button
; is there.
;
; @param[out]	c	$04 if yes, $00 if no
frCheckHeroUnlocked:
	ld c,$04
	ld de,$a010 ; First copy of each file (fileManagement@saveFileAddresses)
	call @checkFile
	jr nz,@end
	ld de,$a560
	call @checkFile
	jr nz,@end
	ld de,$aab0
	call @checkFile
	jr nz,@end
	ld c,$00
@end:
	ld a,SRAMBANK_BOOTSTRAP
	ld ($4444),a
	ret

;;
; @param	de	Address of the file
; @param[out]	zflag	Unset if the file has finished both games
@checkFile:
	ld a,SRAMBANK_AGES
	call @checkGame
	ret z
	ld a,SRAMBANK_SEASONS
@checkGame:
	ld ($4444),a
	ld hl,wSavefileString-wFileStart
	add hl,de
	ld a,(hl)
	sub 'Z' ; "Z21216-0" or "Z11216-0"
	jr z,+
	xor a ; no file
	ret
+
	ld hl,wFileIsCompleted-wFileStart
	add hl,de
	ld a,(hl)
	or a
	ret

;;
; Cave of the bosses (OPT_BOSS_CAVE): is the portal there?
;
; @param[out]	c	$01 if yes
frCheckBossCave:
	ld c,$00
	ld a,(OPT_BOSS_CAVE)
	or a
	ret z
	ld a,(wFileIsCompleted) ; $02 for a linked game, see frMarkGanonBeaten
	or a
	jr nz,+
	ld a,GLOBALFLAG_FINISHEDGAME
	call checkGlobalFlag
	ret z
+
	inc c
	ret

;;
; Link took the portal: go to the first boss.
frStartBossRush:
	ld a,(wActiveRoom)
	ld (wFrBossRushFrom),a
	ld a,$01
	ld (wFrBossRush),a

;;
; Warp to the room of the boss [wFrBossRush] (or back to the portal if it's 9). The rooms are
; the real ones; their flags are a draft, wFrBossRushFlags (see getThisRoomFlags), with the
; "item" flag already set so that no heart container appears.
_frWarpToBoss:
	ld a,(wFrBossRush)
	dec a
.ifdef ROM_SEASONS
	; Back to the portal: which one?
	cp $08
	jr nz,+
	ld a,(wFrBossRushFrom)
	cp <ROOM_SEASONS_530
	ld a,$08
	jr nz,+
	inc a
+
.endif
	ld c,a
	add a
	add c
	ld hl,_frBossRushRooms
	rst_addAToHl
	ldi a,(hl)
	ld (wWarpDestGroup),a
	ldi a,(hl)
	ld (wWarpDestRoom),a
	ld a,(hl)
	ld (wWarpDestPos),a
	lda TRANSITION_DEST_0
	ld (wWarpTransition),a
	ld (wFrBossRushCounter),a
	ld (wDisableLinkCollisionsAndMenu),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,ROOMFLAG_ITEM
	ld (wFrBossRushFlags),a
	ld a,$03
	ld (wWarpTransition2),a ; Fadeout transition
	ld a,DIR_UP
	ld (w1Link.direction),a
	ret

;;
; Called every frame of normal gameplay when wFrBossRush isn't 0.
frUpdateBossRush:
	ld a,(wScrollMode)
	dec a
	ret nz
	ld a,(wWarpTransition2)
	or a
	ret nz
	ld a,(wLinkDeathTrigger)
	or a
	ret nz
	ld a,(wTextIsActive)
	or a
	ret nz

	ld a,(wFrBossRush)
	cp $09
	jr nc,@finished

	; The bosses wait for the door behind Link to close ("_enemyBoss_initializeRoom" sets
	; bit 7, the last door to close resets it): here, all the doors were already closed
	ld hl,wcc93
	ld a,(hl)
	cp $80
	jr nz,+
	ld (hl),$00
+
	; Is Link still in the room of the boss?
	ld a,(wFrBossRush)
	ld c,a
	add a
	add c
	ld hl,_frBossRushRooms-3
	rst_addAToHl
	ld a,(wActiveGroup)
	or $80
	cp (hl)
	jr nz,@otherRoom
	inc hl
	ld a,(wActiveRoom)
	cp (hl)
	jr nz,@otherRoom

@checkBeaten:
	ld a,(wFrBossRushFlags)
	rlca
	ret nc
	; Wait until it's completely gone (Mothula sets the flag during its whole explosion: it
	; would be set for the next room too)
	ld a,(wNumEnemies)
	or a
	ret nz
	; Beaten: leave after a short while
	ld hl,wFrBossRushCounter
	inc (hl)
	ld a,(hl)
	cp 100
	ret c

@nextBoss:
	ld hl,wFrBossRush
	inc (hl)
	ld a,(hl)
	cp $09
	jp z,_frWarpToBoss

	; A little help before the next one: 3 hearts, bombs and seeds
	ld a,TREASURE_HEART_REFILL
	ld c,$0c
	call giveTreasure
	ld a,TREASURE_BOMBS
	call checkTreasureObtained
	jr nc,+
	ld a,TREASURE_BOMBS
	ld c,$99
	call giveTreasure
+
	call refillSeedSatchel
	jp _frWarpToBoss

@otherRoom:
.ifdef ROM_AGES
	; Octogon can be fought in two rooms (the other one is underwater)
	ld a,(wFrBossRush)
	cp $06
	jr nz,+
	ld a,(wActiveRoom)
	cp <ROOM_AGES_52d
	jr z,@checkBeaten
+
.endif
	; Link left (he fell into a hole, or the boss is beaten and he took the door)
	ld a,(wFrBossRushFlags)
	rlca
	jr c,@nextBoss
	jp _frWarpToBoss

@finished:
	jr nz,@giveReward
	ld hl,wFrBossRushCounter
	inc (hl)
	ld a,(hl)
	cp 40
	ret c
	ld hl,wFrBossRush
	inc (hl)
	ld bc,TX_FR_BOSS_CAVE_DONE
	jp showText

@giveReward:
	; A ring of the best class
	ld c,$01
	call getRandomRingOfGivenTier
	ld b,c
	ld c,$00
	call giveRingToLink
	ret nz
	xor a
	ld (wFrBossRush),a
	ret

; Group (with bit 7 set), room, position where Link appears
_frBossRushRooms:
.ifdef ROM_AGES
	.db $84, <ROOM_AGES_413, $97 ; Pumpkin Head
	.db $86, <ROOM_AGES_42b, $91 ; Head Thwomp
	.db $84, <ROOM_AGES_44a, $52 ; Shadow Hag
	.db $84, <ROOM_AGES_46b, $97 ; Eyesoar
	.db $84, <ROOM_AGES_4bf, $97 ; Smog
	.db $85, <ROOM_AGES_536, $97 ; Octogon
	.db $85, <ROOM_AGES_562, $97 ; Plasmarine
	.db $85, <ROOM_AGES_578, $97 ; Ramrock
	.db $84, <ROOM_AGES_404, $53
.else
	.db $84, <ROOM_SEASONS_412, $97 ; Aquamentus
	.db $84, <ROOM_SEASONS_429, $71 ; Dodongo
	.db $84, <ROOM_SEASONS_453, $97 ; Mothula
	.db $84, <ROOM_SEASONS_45f, $22 ; Gohma
	.db $84, <ROOM_SEASONS_48c, $97 ; Digdogger
	.db $84, <ROOM_SEASONS_4d5, $97 ; Manhandla
	.db $85, <ROOM_SEASONS_550, $87 ; Gleeok
	.db $85, <ROOM_SEASONS_564, $93 ; Medusa Head
	.db $84, <ROOM_SEASONS_404, $53
	.db $85, <ROOM_SEASONS_530, $84 ; (linked game's Hero's Cave)
.endif
