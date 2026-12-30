; ==================================================================================================
; Le vinaigre (ITEM_10 / TREASURE_10), donné par Brasia, la forgeronne (balladeObjects.brasia) après le Bracelet
; de force. Sur un bouton, l'épée sur l'autre : il dérouille l'épée, qui passe au niveau 2 ; la bouteille est vide,
; elle quitte l'inventaire. Rien d'autre à sauver : le trésor (wObtainedTreasureFlags) et wSwordLevel suffisent.
; Il ne fait jamais baisser l'épée : avec la Master Sword (niveau 3, au fond de la Fosse), Marine le prend et râle ; sans
; elle, il finit en salade. Brasia ne le donne qu'une fois (GLOBALFLAG_BALLADE_BOUTEILLE).
; Il ne compte pas dans les 100 % (balladeTracker) : la Master Sword, elle, y est.
; ==================================================================================================

;;
; Le bouton du vinaigre (parentItemCode_vinaigre)
use:
	; (un texte, une scène, Link en l'air : rien)
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wDisableLinkCollisionsAndMenu)
	or b
	ld b,a
	ld a,(w1Link.zh)
	or b
	ret nz
	; sous l'eau : le Récif Murmurant, la Fosse de Bulle (vue de côté, donjon 9)
	ld bc,TX_5cce
	ld a,(wTilesetFlags)
	and TILESETFLAG_UNDERWATER
	jp nz,showText
	ld a,(wDungeonIndex)
	cp $09
	jp z,showText
	ld a,(wSwordLevel)
	cp $02
	jr c,+
	ld a,GLOBALFLAG_BALLADE_BOUTEILLE
	call setGlobalFlag
	call withMarine
	ld bc,TX_5ccd
	jr z,++
	ld bc,TX_5308
++
	push bc
	ld a,TREASURE_10
	call loseTreasure
	pop bc
	jp showText
+
	ld hl,wInventoryB
	ldi a,(hl)
	cp ITEM_SWORD
	jr z,+
	ld a,(hl)
	cp ITEM_SWORD
	ld bc,TX_5cca
	jp nz,showText
+
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$23
	ret

;;
; Le vinaigre reçu alors que Link a déjà la Master Sword : Marine le prend et se fâche (balladeBoude.s) ; sans elle, Link se
; dit qu'il l'a échappé belle
; @param[out]	bc	Son texte ; b = 0 : c'est Marine
tooLate:
	call withMarine
	ld bc,TX_5309
	ret z
	ld a,TREASURE_10
	call loseTreasure
	call startAnger
	ld b,$00
	ret

;;
; @param[out]	zflag	nz si Marine est avec Link : dans sa tunique, ou derrière lui après la fin
withMarine:
	ld a,GLOBALFLAG_BALLADE_PRISON
	call checkGlobalFlag
	jr nz,@alone
	ld a,GLOBALFLAG_BALLADE_BOUDE
	call checkGlobalFlag
	jr nz,@alone
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jr z,@here
	ld a,(wBalladeMarineFollow)
	or a
	ret
@here:
	or $01
	ret
@alone:
	xor a
	ret

;;
; La scène (INTERAC_BALLADE_CREUSE $23) : la bouteille au-dessus de Link, elle se verse, il frotte l'épée rouillée, puis
; un coup tournoyant et l'épée brille au bout de son bras (TREASURE_OBJECT_SWORD_04).
; var3e : l'image montrée (en tuiles, art/vinaigre.txt)
main:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @bottle
	.dw @pour
	.dw @scrub
	.dw @raise
	.dw @shines
	.dw @wait
	.dw @marine

@init:
	call interactionInitGraphics
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),30
	ld a,$91
	ld (wDisabledObjects),a
	ld a,$01
	ld (wDisableLinkCollisionsAndMenu),a
	call dropLinkHeldItem
	call clearAllParentItems
	ld h,d
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	sub $14
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ld a,SND_PICKUP
	call playSound
	jp objectSetVisible80

@bottle:
	call interactionDecCounter1
	ret nz
	ld (hl),40
	call interactionIncState
	ld a,SND_SPLASH
	call playSound
	ld a,$04
	jp showTile

@pour:
	call interactionDecCounter1
	ret nz
	ld (hl),96
	jp interactionIncState

; Il frotte : la mousse passe d'un côté à l'autre
@scrub:
	call interactionDecCounter1
	jr z,@@done
	ld a,(hl)
	and $07
	ret nz
	ld a,(hl)
	and $08
	ld a,$08
	jr z,+
	push af
	ld a,SND_CUTGRASS
	call playSound
	pop af
	add $04
+
	call showTile
	ld e,Interaction.counter1
	ld a,(de)
	and $0f
	ret nz
	jp sparkle
@@done:
	ld (hl),100
	call interactionIncState
	call objectSetInvisible
	ld a,TREASURE_10
	call loseTreasure
	; (elle passe au niveau 2 ; le coup tournoyant, puis SND_SWORD_OBTAINED)
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_TREASURE
	inc l
	ld (hl),TREASURE_SWORD
	inc l
	ld (hl),$04
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ret

@raise:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	; (s'il n'y avait plus de place pour l'objet : l'épée passe au niveau 2 quand même)
	ld a,TREASURE_SWORD
	ld c,$02
	call giveTreasure
	ld bc,TX_5ccb
	jp showText

; Le texte fini : Link baisse le bras
@shines:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	ld (wDisableLinkCollisionsAndMenu),a
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),30
	ret

@wait:
	call interactionDecCounter1
	ret nz
	jp interactionIncState

; Marine, si elle est avec lui (ni en cage dans la Tour, ni restée dehors, ni humaine)
@marine:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,GLOBALFLAG_BALLADE_PRISON
	call checkGlobalFlag
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp nz,interactionDelete
	ld a,(wDungeonIndex)
	cp $03
	jp z,interactionDelete
	cp $09
	jp z,interactionDelete
	ld bc,TX_5ccc
	call showText
	jp interactionDelete

;;
; Montre l'image a (en tuiles), en relatif : le jeu recale oamTileIndexBase selon la place des images en mémoire vidéo
showTile:
	ld h,d
	ld l,Interaction.var3e
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ret

;;
; Une étincelle autour de l'épée
sparkle:
	call getRandomNumber
	ld b,a
	and $0f
	sub $08
	ld c,a
	ld a,b
	swap a
	and $07
	sub $04
	ld b,a
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_SPARKLE
	inc l
	ld (hl),$00
	jp objectCopyPositionWithOffset
