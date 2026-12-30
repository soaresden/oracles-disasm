; ==================================================================================================
; BALLADE: le vinaigre arrive trop tard (Link a déjà la Master Sword), et Marine est là : elle le prend, elle tape Link,
; et part bouder sur la plage noire de l'est (1:3b). Il ne reste à Link qu'un demi-cœur ; il les retrouve tous quand ils
; se réconcilient. En attendant (GLOBALFLAG_BALLADE_BOUDE), Link est seul : Select, le bateau et l'Arbre-Passage le
; renvoient la chercher (TX_530c) ; ni bisou, ni Sifflet, ni bombe lancée (balladeMarine.isAway).
;
; Mouette avant la fin (INTERAC_MARINE $0f et $10), humaine après (INTERAC_BALLADE_CREUSE $44 et $45).
; var34 : de quel côté elle regarde ; var32-var33 : où elle va (y, x) ; var36 : les coups qui restent
; ==================================================================================================
.define BOUDE_SLAP	24	; un coup : elle fonce, elle tape au milieu, elle recule
.define BOUDE_SLAPS	3

;;
; @param[out]	zflag	nz : le jeu est fini, Marine est humaine
isHuman:
	ld a,GLOBALFLAG_BALLADE_FIN
	jp checkGlobalFlag

;;
; La dispute commence (Link ne bouge déjà plus)
startAnger:
	ld a,GLOBALFLAG_BALLADE_BOUDE
	call setGlobalFlag
	ld a,$01
	ld (wMenuDisabled),a
	call isHuman
	jr nz,@human
	call getFreeInteractionSlot
	jr nz,free
	ld (hl),INTERAC_MARINE
	inc l
	ld (hl),$0f
	jr @onLink

@human:
	; celle qui suivait Link : à sa place
	xor a
	ld (wBalladeMarineFollow),a
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.id
	ldi a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,+
	ld a,(hl)
	cp $19
	jr z,@follower
	cp $3f
	jr z,@follower
+
	inc h
	ld a,h
	cp $e0
	jr c,-
	call getFreeInteractionSlot
	jr nz,free
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$44
@onLink:
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ret

@follower:
	ld l,Interaction.yh
	ld b,(hl)
	ld l,Interaction.xh
	ld c,(hl)
	push bc
	push hl
	ld l,Interaction.start
	ld b,$40
	call clearMemory
	pop hl
	pop bc
	ld l,Interaction.enabled
	ld (hl),$01
	inc l
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$44
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	ret

;;
; Link a de nouveau la main
free:
	xor a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ret

;;
; Les quatre sous-types
marine:
	ld e,Interaction.subid
	ld a,(de)
	cp $0f
	jr z,angry
	cp $44
	jp nz,sulk

angry:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @arrive
	.dw @scold
	.dw @slap
	.dw @words
	.dw @turn
	.dw @leave
	.dw @alone
	.dw @thought

; Elle sort de la tunique (ou s'approche), à droite de Link
@init:
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),40
	ld l,Interaction.var36
	ld (hl),BOUDE_SLAPS
	ld l,Interaction.var32
	ld a,(w1Link.yh)
	ldi (hl),a
	ld a,(w1Link.xh)
	add $14
	ld (hl),a
	ld a,DIR_RIGHT
	ld (w1Link.direction),a
	call objectSetVisible80
	call isHuman
	ret nz
	ld a,$02		; en vol, vers la gauche
	call interactionSetAnimation
	ld h,d
	ld l,Interaction.zh
	ld (hl),-$04
	call puff
	ld a,SND_BALLADE_GULL
	jp playSound

@arrive:
	call goTo
	call faceLeft
	call interactionDecCounter1
	ret nz
	ld bc,TX_5308
	jr @say

@scold:
	call faceLeft
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.counter1
	ld a,BOUDE_SLAP
	ld (de),a
	jp interactionIncState

; Trois coups : elle fonce sur lui (12 images), tape, recule
@slap:
	call animate
	call interactionDecCounter1
	jr z,@@next
	ld a,(hl)
	cp BOUDE_SLAP/2
	jr c,+
	cpl
	add BOUDE_SLAP+1
+
	ld b,a
	ld l,Interaction.var33
	ld a,(hl)
	sub b
	ld l,Interaction.xh
	ld (hl),a
	ld l,Interaction.counter1
	ld a,(hl)
	cp BOUDE_SLAP/2
	ret nz
	call isHuman
	ld bc,$0007		; le bras tendu
	call nz,show
	jp hit
@@next:
	ld (hl),BOUDE_SLAP
	call faceLeft
	ld h,d
	ld l,Interaction.var36
	dec (hl)
	ret nz
	ld l,Interaction.counter1
	ld (hl),40
	jp interactionIncState

@words:
	call animate
	call interactionDecCounter1
	ret nz
	ld bc,TX_530a
@say:
	call interactionIncState
	call isHuman
	ld a,SND_BALLADE_GULL
	call z,playSound
	jp showText

; Elle s'en va, par le bas
@turn:
	call animate
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld l,Interaction.var32
	ld (hl),$98
	inc l
	ld (hl),$48
	call isHuman
	ret nz
	ld a,SND_BALLADE_GULL
	jp playSound

@leave:
	call isHuman
	jr z,+
	; (elle marche)
	ld a,(wFrameCounter)
	swap a
	rlca
	and $01
	ld b,a
	ld c,$00
	call show
+
	call goTo
	call goTo
	ret nz
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),40
	jp objectSetInvisible

@alone:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_530b
	jp showText

@thought:
	ld a,(wTextIsActive)
	or a
	ret nz
	call free
	jp interactionDelete

;;
; Un coup : le bruit, l'écran tremble, et la moitié de ses cœurs ; au dernier, il lui reste un demi-cœur
hit:
	ld hl,wLinkHealth
	ld a,(hl)
	cp $03
	jr c,@done
	srl a
	cp $02
	jr nc,+
	ld a,$02
+
	ld b,a
	ld e,Interaction.var36
	ld a,(de)
	dec a
	jr nz,+
	ld b,$02
+
	ld (hl),b
@done:
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_CLINK
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
+
	ld a,8
	ld (wScreenShakeCounterX),a
	ld a,SND_STRIKE
	call playSound
	ld a,SND_DAMAGE_LINK
	jp playSound

;;
; Elle boude sur la plage, le dos tourné à Link ; A : ils se réconcilient
sulk:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @answer
	.dw @forgive
	.dw @join

@init:
	ld a,GLOBALFLAG_BALLADE_BOUDE
	call checkGlobalFlag
	jp z,interactionDelete
	call isHuman
	jr z,+
	; (humaine : ses autres images)
	ld e,Interaction.id
	ld a,(de)
	cp INTERAC_BALLADE_CREUSE
	jr z,+
	ld a,INTERAC_BALLADE_CREUSE
	ld (de),a
	inc e
	ld a,$45
	ld (de),a
	ret
+
	call interactionInitGraphics
	call interactionIncState
	ld l,Interaction.collisionRadiusY
	ld a,$06
	ldi (hl),a
	ld (hl),a
	ld l,Interaction.var34
	ld (hl),$ff
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisible82

@idle:
	call animate
	call turnAway
	call objectPreventLinkFromPassing
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	call interactionIncState
	ld bc,TX_530d
	jp showText

; « Pardon » : elle se retourne
@answer:
	call animate
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	call turnTo
	ld bc,TX_530e
	jp showText

@forgive:
	call animate
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld l,Interaction.var32
	ld a,(w1Link.yh)
	sub $08
	ldi (hl),a
	ld a,(w1Link.xh)
	ld (hl),a
	ld a,GLOBALFLAG_BALLADE_BOUDE
	call unsetGlobalFlag
	ld a,TREASURE_HEART_REFILL
	ld c,$40
	call giveTreasure
	call isHuman
	ret nz
	call objectSetVisible80
	ld e,Interaction.var34
	ld a,(de)
	add $02
	call interactionSetAnimation
	ld a,SND_BALLADE_GULL
	jp playSound

; Dans la tunique ; ou derrière lui, après la fin
@join:
	call isHuman
	jr nz,+
	call goTo
	ret nz
	call puff
	call free
	jp interactionDelete
+
	call puff
	ld a,$01
	ld (wBalladeMarineFollow),a
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$19
	call objectCopyPosition
+
	call free
	jp interactionDelete

;;
; Le dos à Link, où qu'il soit (la mouette : à gauche ou à droite)
turnAway:
	call linkSide
	xor $01
	jr face

;;
; Tournée vers lui
turnTo:
	call linkSide

; @param	a	0 vers la gauche, 1 la droite, 2 le bas, 3 le haut
face:
	ld h,d
	ld l,Interaction.var34
	cp (hl)
	ret z
	ld (hl),a
	ld b,a
	call isHuman
	ld a,b
	jp z,interactionSetAnimation
	add a
	ld hl,humanPoses
	rst_addAToHl
	ldi a,(hl)
	ld b,(hl)
	ld c,a

; Marine humaine : l'image c, retournée si b = 1
show:
	callab balladeFin.humanShowC
	ret

humanPoses:
	.db $02 $00, $02 $01, $00 $00, $01 $00

;;
; @param[out]	a	Où est Link : 0 à gauche, 1 à droite, 2 dessous, 3 dessus (la mouette : 0 ou 1)
linkSide:
	ld h,d
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	sub (hl)
	ld c,$01
	jr nc,+
	cpl
	inc a
	dec c
+
	ld b,a
	push bc
	call isHuman
	pop bc
	ld a,c
	ret z
	ld h,d
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	sub (hl)
	ld e,$02
	jr nc,+
	cpl
	inc a
	inc e
+
	cp b
	ld a,c
	ret c
	ld a,e
	ret

;;
; Elle regarde Link, à gauche
faceLeft:
	call isHuman
	jr z,animate
	ld bc,$0002
	jr show

;;
; La mouette bat des ailes (humaine, ses images sont fixes)
animate:
	call isHuman
	ret nz
	jp interactionAnimate

;;
puff:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_PUFF
	jp objectCopyPosition

;;
; Vers (var32, var33), un pixel par image dans chaque sens
; @param[out]	zflag	z : elle y est
goTo:
	call animate
	ld h,d
	ld e,Interaction.var32
	ld l,Interaction.yh
	call @step
	ld b,a
	inc e
	ld l,Interaction.xh
	call @step
	or b
	ret

@step:
	ld a,(de)
	sub (hl)
	ret z
	jr c,+
	inc (hl)
	inc (hl)
+
	dec (hl)
	ld a,$01
	ret
