; ==================================================================================================
; BALLADE: le casse-pierres des Gorons, dans la mine de Mont-Braise (5:b2). Roulo ($34) propose une partie
; (10 rubis) ; elle a son écran (3:2d, tools/make_briques.py), vu de face.
;
; Roulo se met en boule : c'est lui la balle ($36). Link reste en bas, le dos tourné ; il porte une poutre
; ($37) et renvoie Roulo vers les pierres : plus il tombe près d'un bout de la poutre, plus il part de biais.
; Une pierre brune : un coup ; une grise : deux (elle devient brune) ; une dorée lâche un rubis ($38), à
; rattraper avec la poutre. Trois tableaux, trois chances pour la partie : Roulo par terre, une chance en moins.
; Après six renvois sans rien casser, une pierre se détache toute seule : la fin d'un tableau ne traîne pas.
; Gagné : un quart de cœur (drapeau $40 de 5:b2), les fois d'après (ou s'il a déjà ses douze cœurs) 20 rubis.
;
; Les pierres sont des briques du plan (BRIQUES_STONES + 4 x celle du haut + celle du bas), l'écran se
; met à jour tout seul (setTile).
;
; wBriquesState : 0 rien, 1 un tableau se prépare, 2 en jeu, 3 gagné et 4 perdu (Roulo le dit, dans la mine)
; wBriquesBall : 0 Roulo attend sur la poutre, 1 il vole, 2 il est par terre
; ==================================================================================================
.define BRIQUES_BEAM_Y		$69	; le milieu de la poutre
.define BRIQUES_LINK_Y		$76
.define BRIQUES_LINK_MIN	$20	; (la poutre dépasse de 16 de chaque côté)
.define BRIQUES_LINK_MAX	$80
.define BRIQUES_RADIUS		$05	; Roulo en boule
.define BRIQUES_REST_Y		$5e	; posé sur la poutre
.define BRIQUES_FLOOR_Y		$74	; par terre
.define BRIQUES_LEFT		$15	; contre le mur de gauche, de droite, le plafond
.define BRIQUES_RIGHT		$8b
.define BRIQUES_TOP		$15
.define BRIQUES_CHANCES		3
.define BRIQUES_RALLY		6	; les renvois pour rien, avant qu'une pierre se détache
.define BRIQUES_WON_FLAG	$40	; dans 5:b2 : le quart de cœur est pris
.define BRIQUES_MET_FLAG	$80	; Roulo s'est présenté

; ==================================================================================================
; Roulo dans la mine ($34). var30 : ce qui attend la fin du texte (1 le choix, 2 le quart de cœur, 3 les 20
; rubis, 0 rien)
; ==================================================================================================
roulo:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @wait
	.dw @back

@init:
	call interactionInitGraphics
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	call objectSetVisiblec2
	; On revient d'une partie ?
	ld a,(wBriquesState)
	cp $03
	ld a,$01
	jr c,+
	ld a,$03
+
	ld e,Interaction.state
	ld (de),a
	cp $01
	ret nz
	xor a
	ld (wBriquesState),a
	ret

@idle:
	call interactionAnimate
	call objectPreventLinkFromPassing
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	; La première fois : la mine est bouchée ; puis « On y va ? » ; le quart de cœur gagné : « on recasse ? »
	call getThisRoomFlags
	ld bc,TX_5ca2
	bit 6,(hl)		; BRIQUES_WON_FLAG
	jr nz,+
	ld bc,TX_5c9b
	bit 7,(hl)		; BRIQUES_MET_FLAG
	jr nz,+
	ld bc,TX_5c9a
	set 7,(hl)
+
	ld a,$01
@say:
	ld e,Interaction.var30
	ld (de),a
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	jp showText

@wait:
	call interactionAnimate
	call objectPreventLinkFromPassing
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	inc a
	ld (de),a
	ld e,Interaction.var30
	ld a,(de)
	rst_jumpTable
	.dw @nothing
	.dw @choice
	.dw @heart
	.dw @rupees
@nothing:
	ret

@choice:
	ld a,(wSelectedTextOption)
	or a
	ret nz
	ld a,RUPEEVAL_010
	call cpRupeeValue
	ld bc,TX_5ca3
	ld a,$00
	jr nz,@say
	ld a,RUPEEVAL_010
	call removeRupeeValue
	ld a,SND_ENTERCAVE
	call playSound
	ld a,$01
	ld bc,$832d
	ld l,$74
	jp briquesWarp

@heart:
	; (douze cœurs : une partie d'avant le casse-pierres, qui a déjà tous les quarts : des rubis)
	ld a,(wLinkMaxHealth)
	cp $30
	jr nc,@allHearts
	ldbc TREASURE_HEART_PIECE, $00
	call createTreasure
	ret nz
	push de
	ld de,w1Link.yh
	call objectCopyPosition_rawAddress
	pop de
	call getThisRoomFlags
	set 6,(hl)		; BRIQUES_WON_FLAG
	ret

@allHearts:
	call getThisRoomFlags
	set 6,(hl)		; BRIQUES_WON_FLAG
@rupees:
	push de
	ld a,TREASURE_RUPEES
	ld c,RUPEEVAL_020
	call giveTreasure
	pop de
	ld a,SND_RUPEE
	jp playSound

; Après une partie, une fois l'écran revenu
@back:
	call interactionAnimate
	call objectPreventLinkFromPassing
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld hl,wBriquesState
	ld a,(hl)
	ld (hl),$00
	cp $03
	ld bc,TX_5c9f
	ld a,$00
	jp nz,@say
	call getThisRoomFlags
	bit 6,(hl)		; BRIQUES_WON_FLAG
	ld bc,TX_5ca0
	ld a,$02
	jp z,@say
	ld bc,TX_5ca1
	inc a
	jp @say

;;
; Fondu vers la salle bc, à la case l ; wBriquesState = a
briquesWarp:
	ld (wBriquesState),a
	ld a,b
	ld (wWarpDestGroup),a
	ld a,c
	ld (wWarpDestRoom),a
	ld a,l
	ld (wWarpDestPos),a
	xor a
	ld (wDisabledObjects),a
	ld (wWarpTransition),a
	ld a,$03
	ld (wWarpTransition2),a
	ret


; ==================================================================================================
; La partie ($35, invisible, dans 3:2d). counter1 le temps qui reste, var30 la rangée de briques à poser
; ==================================================================================================
game:
	call @keepLink
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @fade
	.dw @build
	.dw @text
	.dw @play
	.dw @fallen
	.dw @cleared
	.dw @end

@init:
	call interactionIncState
	xor a
	ld (wBriquesLevel),a
	ld (wBriquesBall),a
	inc a
	ld (wBriquesState),a
	ld a,$50
	ld (w1Link.xh),a
	ld a,BRIQUES_CHANCES
	ld (wBriquesChances),a
	call @drawChances
	ld b,$37
	call createObject
	ld b,$36
	jp createObject

; Les chances, en haut à droite
@drawChances:
	ld b,$00
-
	ld a,(wBriquesChances)
	cp b
	ld a,BRIQUES_NO_CHANCE
	jr c,+
	jr z,+
	ld a,BRIQUES_CHANCE
+
	push bc
	push af
	ld a,$08
	sub b
	ld c,a
	pop af
	push de
	call setTile
	pop de
	pop bc
	inc b
	ld a,b
	cp BRIQUES_CHANCES
	jr nz,-
	ret

; Link : pas d'objets, sur sa ligne, dos à nous ; il court plus vite que d'habitude, la poutre au-dessus de lui
@keepLink:
	callab balladeCreuse.setNothingLoadout
	ld a,$02
	ld (wInstrumentsDisabledCounter),a
	ld a,$80
	ld (wLinkTurningDisabled),a
	ld a,BRIQUES_LINK_Y
	ld (w1Link.yh),a
	xor a			; DIR_UP
	ld (w1Link.direction),a
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wPaletteThread_mode)
	or b
	jr nz,@clamp
	ld hl,w1Link.x
	ld a,(wGameKeysPressed)
	bit BTN_BIT_LEFT,a
	jr z,+
	ld a,(hl)
	sub $c0
	ldi (hl),a
	ld a,(hl)
	sbc $00
	ld (hl),a
	jr @clamp
+
	bit BTN_BIT_RIGHT,a
	jr z,@clamp
	ld a,(hl)
	add $c0
	ldi (hl),a
	ld a,(hl)
	adc $00
	ld (hl),a
@clamp:
	ld hl,w1Link.xh
	ld a,(hl)
	cp BRIQUES_LINK_MIN
	jr nc,+
	ld (hl),BRIQUES_LINK_MIN
+
	cp BRIQUES_LINK_MAX+1
	ret c
	ld (hl),BRIQUES_LINK_MAX
	ret

@fade:
	; (la barre du haut s'est dessinée avant que les objets partent : encore)
	ld a,(wFrameCounter)
	and $07
	jr nz,+
	dec a
	ld (wStatusBarNeedsRefresh),a
+
	ld a,(wPaletteThread_mode)
	or a
	ret nz
@newLevel:
	ld h,d
	ld l,Interaction.state
	ld (hl),$02
	ld l,Interaction.var30
	ld (hl),$00
	ld l,Interaction.counter1
	ld (hl),$01
	ret

; Les pierres se posent, une rangée après l'autre
@build:
	call interactionDecCounter1
	ret nz
	ld (hl),8
	ld a,(wBriquesLevel)
	swap a
	add a			; 32 briques par tableau
	ld c,a
	ld e,Interaction.var30
	ld a,(de)
	ld b,a
	add a
	add a
	add a
	add c
	ld hl,briquesLevels
	rst_addAToHl
	ld a,b
	inc a
	swap a
	inc a
	ld c,a			; la case : rangées 1 à 4, colonnes 1 à 8
	ld b,$08
-
	push bc
	ldi a,(hl)
	push hl
	add BRIQUES_STONES
	push de
	call setTile
	pop de
	pop hl
	pop bc
	inc c
	dec b
	jr nz,-
	ld a,SND_BOMB_LAND
	call playSound
	ld h,d
	ld l,Interaction.var30
	inc (hl)
	ld a,(hl)
	cp $04
	ret nz
	; Le tableau est là : combien de pierres, et Roulo dit un mot
	ld a,(wBriquesLevel)
	ld hl,briquesCounts
	rst_addAToHl
	ld a,(hl)
	ld (wBriquesLeft),a
	xor a
	ld (wBriquesRally),a
	call interactionIncState
	ld a,(wBriquesLevel)
	add <TX_5c9c
	ld c,a
	ld b,>TX_5c9c
	jp showText

@text:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld a,$02
	ld (wBriquesState),a
	ret

@play:
	ld a,(wBriquesLeft)
	or a
	jr z,@won
	ld a,(wBriquesBall)
	cp $02
	ret nz
	; Roulo est par terre
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),75
	ld hl,wBriquesChances
	dec (hl)
	call @drawChances
	ld a,SND_LINK_FALL
	jp playSound
@won:
	; Le tableau est vide
	ld a,$01
	ld (wBriquesState),a
	ld h,d
	ld l,Interaction.state
	ld (hl),$06
	ld l,Interaction.counter1
	ld (hl),75
	ld a,SND_SOLVEPUZZLE_2
	jp playSound

@fallen:
	call interactionDecCounter1
	ret nz
	ld a,(wBriquesChances)
	or a
	ld a,$04
	jr z,@leave
	xor a
	ld (wBriquesBall),a
	ld (wBriquesRally),a
	ld h,d
	ld l,Interaction.state
	ld (hl),$04
	ret

@cleared:
	call interactionDecCounter1
	ret nz
	xor a
	ld (wBriquesBall),a
	ld hl,wBriquesLevel
	inc (hl)
	ld a,(hl)
	cp BRIQUES_LEVELS
	ld a,$03
	jr z,@leave
	jp @newLevel

; On rentre dans la mine, devant Roulo (a : 3 gagné, 4 perdu)
@leave:
	ld h,d
	ld l,Interaction.state
	ld (hl),$07
	ld bc,$85b2
	ld l,$67
	jp briquesWarp
@end:
	ret


; ==================================================================================================
; Roulo en boule ($36). var30-31 sa vitesse en x (8.8), var32-33 en y, var34 ses renvois depuis le lancer, var35 l'attente avant
; de pouvoir le lancer, var38
; l'angle, var3e-3f l'image montrée
; ==================================================================================================
ball:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	inc a
	ld (de),a
	call interactionInitGraphics
	call objectSetVisiblec1
	ld a,PALH_BALLADE_ROULO
	call loadPaletteHeader
	ld h,d
	ld l,Interaction.var30
	ld b,$10
	xor a
-
	ldi (hl),a
	dec b
	jr nz,-
@run:
	ld a,(wBriquesBall)
	rst_jumpTable
	.dw @onBeam
	.dw @fly
	.dw @down

@onBeam:
	ld h,d
	ld l,Interaction.yh
	ld (hl),BRIQUES_REST_Y
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ld l,Interaction.var38
	ld (hl),$00
	call @draw
	; (l'appui qui ferme le texte ne le lance pas)
	ld e,Interaction.var35
	ld a,(wBriquesState)
	cp $02
	ld a,10
	jr nz,+
	ld a,(de)
	or a
	jr z,++
	dec a
+
	ld (de),a
	ret
++
	ld a,(wGameKeysJustPressed)
	bit BTN_BIT_A,a
	ret z
	; A : il part, du côté où Link court
	ld a,$01
	ld (wBriquesBall),a
	ld e,Interaction.var34
	xor a
	ld (de),a
	ld a,(wGameKeysPressed)
	bit BTN_BIT_LEFT,a
	ld a,$02
	jr nz,+
	ld a,$05
+
	call @setSpeed
	ld a,SND_THROW
	jp playSound

; Par terre, sonné
@down:
	ld h,d
	ld l,Interaction.yh
	ld (hl),BRIQUES_FLOOR_Y
	ld a,$1c
	call briquesShowTile
	ld l,Interaction.var3f
	ld a,(hl)
	or a
	ret z
	xor a
	ld (hl),a
	jp interactionSetAnimation

@fly:
	; (le tableau est fini : il s'arrête là)
	ld a,(wBriquesState)
	cp $02
	jp nz,@draw
	ld a,(wTextIsActive)
	or a
	jp nz,@draw

	; En x : les murs, puis une pierre au bout de la boule
	call @moveX
	ld l,Interaction.xh
	ld a,(hl)
	cp BRIQUES_LEFT
	ld b,BRIQUES_LEFT
	jr c,@wallX
	cp BRIQUES_RIGHT+1
	ld b,BRIQUES_RIGHT
	jr c,+
@wallX:
	ld (hl),b
	call @bounceX
	call @wallSound
	jr @vertical
+
	ld c,a
	ld l,Interaction.var31
	bit 7,(hl)
	ld a,BRIQUES_RADIUS
	jr z,+
	ld a,-BRIQUES_RADIUS
+
	add c
	ld c,a
	ld l,Interaction.yh
	ld b,(hl)
	call hitStone
	jr nc,@vertical
	call @bounceX
	call @moveX

@vertical:
	call @moveY
	ld l,Interaction.yh
	ld a,(hl)
	cp BRIQUES_TOP
	jr nc,+
	ld (hl),BRIQUES_TOP
	call @bounceY
	call @wallSound
	jr @beam
+
	ld b,a
	ld l,Interaction.var33
	bit 7,(hl)
	ld a,BRIQUES_RADIUS
	jr z,+
	ld a,-BRIQUES_RADIUS
+
	add b
	ld b,a
	ld l,Interaction.xh
	ld a,(hl)
	sub $03
	ld c,a
	push bc
	call hitStone
	pop bc
	jr c,+
	ld a,c
	add $06
	ld c,a
	call hitStone
	jr nc,@beam
+
	call @bounceY
	call @moveY

	; La poutre : il descend, à sa hauteur, au-dessus d'elle
@beam:
	ld h,d
	ld l,Interaction.var33
	bit 7,(hl)
	jr nz,@draw
	ld l,Interaction.yh
	ld a,(hl)
	cp BRIQUES_FLOOR_Y
	jr nc,@ground
	sub BRIQUES_REST_Y
	cp $0b
	jr nc,@draw
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld b,a
	ld a,(hl)
	sub b
	add 20
	cp 40
	jr nc,@draw
	; renvoyé : le biais selon l'endroit (huit parts de la poutre)
	push af
	ld l,Interaction.yh
	ld (hl),BRIQUES_REST_Y
	ld l,Interaction.var34
	inc (hl)
	ld a,SND_JUMP
	call playSound
	pop af
	ld b,$ff
-
	inc b
	sub 5
	jr nc,-
	ld a,b
	call @setSpeed
	; trop de renvois pour rien : une pierre se détache
	ld hl,wBriquesRally
	inc (hl)
	ld a,(hl)
	cp BRIQUES_RALLY
	jr c,@draw
	call loosenStone
	jr @draw

@ground:
	ld a,$02
	ld (wBriquesBall),a
	ld a,SND_BOMB_LAND
	call playSound
	jp @down

; Il tourne, dans le sens où il va ; huit images : les quatre dernières, la tête en bas (l'animation 7)
@draw:
	ld h,d
	ld a,(wBriquesBall)
	or a
	jr z,+
	ld l,Interaction.var30
	ld c,(hl)
	inc l
	ld a,(hl)
	sla c
	rla
	sla c
	rla
	sla c
	rla
	ld l,Interaction.var38
	add (hl)
	ld (hl),a
+
	ld l,Interaction.var38
	ld a,(hl)
	swap a
	rrca
	and $07
	ld b,a
	and $03
	add a
	add a
	call briquesShowTile
	ld l,Interaction.var3f
	ld a,b
	and $04
	cp (hl)
	ret z
	ld (hl),a
	or a
	jr z,+
	ld a,$07
+
	jp interactionSetAnimation

@wallSound:
	ld a,SND_CLINK
	jp playSound

; La place += la vitesse (rendent h = d)
@moveX:
	ld h,d
	ld l,Interaction.var30
	ldi a,(hl)
	ld b,(hl)
	ld l,Interaction.x
	jr @move
@moveY:
	ld h,d
	ld l,Interaction.var32
	ldi a,(hl)
	ld b,(hl)
	ld l,Interaction.y
@move:
	add (hl)
	ldi (hl),a
	ld a,(hl)
	adc b
	ld (hl),a
	ret

@bounceX:
	ld h,d
	ld l,Interaction.var30
	jr @negate
@bounceY:
	ld h,d
	ld l,Interaction.var32
@negate:
	xor a
	sub (hl)
	ldi (hl),a
	ld a,$00
	sbc (hl)
	ld (hl),a
	ret

; La vitesse pour la part a de la poutre (0 à 7) : plus rapide à chaque tableau, et après dix renvois
@setSpeed:
	add a
	add a
	ld c,a
	ld a,(wBriquesLevel)
	ld b,a
	ld e,Interaction.var34
	ld a,(de)
	cp 10
	jr c,+
	inc b
+
	ld a,b
	swap a
	add a
	add c
	ld hl,briquesSpeeds
	rst_addAToHl
	ld e,Interaction.var30
	ld b,$04
-
	ldi a,(hl)
	ld (de),a
	inc e
	dec b
	jr nz,-
	ret


;;
; Une pierre au point b (y), c (x) ? Elle prend un coup.
; @param[out]	cflag	set s'il y en avait une
hitStone:
	ld a,b
	cp $10
	jp c,@none
	cp $50
	jp nc,@none
	and $f0
	ld l,a
	ld a,c
	swap a
	and $0f
	or l
	ld l,a
	ld h,>wRoomLayout
	ld a,(hl)
	sub BRIQUES_STONES
	cp $10
	jp nc,@none
	ld h,a			; h = les deux pierres, l = la case
	; la pierre touchée : celle du haut ou celle du bas (e)
	bit 3,b
	jr nz,+
	rrca
	rrca
+
	and $03
	jp z,@none
	ld e,a
	ld (wBalladeTerrierTmp),a
	; ce qu'il en reste : la grise (2) devient brune (1), les autres partent
	cp $02
	ld a,$01
	jr z,+
	xor a
+
	ld c,a
	bit 3,b
	jr nz,@bottom
	add a
	add a
	ld c,a
	ld a,h
	and $03
	jr +
@bottom:
	ld a,h
	and $0c
+
	or c
	add BRIQUES_STONES
	ld h,a
	; le milieu de la pierre
	ld a,l
	and $f0
	add $04
	bit 3,b
	jr z,+
	add $08
+
	ld (wBalladeTerrierTmp+1),a
	ld a,l
	swap a
	and $f0
	add $08
	ld (wBalladeTerrierTmp+2),a
	push de
	ld a,h
	ld c,l
	call setTile
	pop de
	jr z,@hit		; (la file des briques à redessiner est pleine : la prochaine fois)
	xor a
	ld (wBriquesRally),a
	ld a,e
	cp $02
	ld a,SND_CLINK
	jr z,@sound
	ld hl,wBriquesLeft
	dec (hl)
	; une dorée : son rubis tombe
	ld a,e
	cp $03
	ld b,$38
	call z,createObjectAtTmp
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_ROCKDEBRIS
	ld l,Interaction.yh
	ld a,(wBalladeTerrierTmp+1)
	ldi (hl),a
	inc l
	ld a,(wBalladeTerrierTmp+2)
	ld (hl),a
+
	ld a,SND_BREAK_ROCK
@sound:
	call playSound
@hit:
	scf
	ret
@none:
	and a
	ret

;;
; Une pierre, la plus basse, prend un coup toute seule
loosenStone:
	ld h,>wRoomLayout
	ld l,$48
-
	ld a,(hl)
	sub BRIQUES_STONES
	jr z,@next
	cp $10
	jr c,@found
@next:
	dec l
	ld a,l
	cp $10
	jr nz,-
	ret
@found:
	; celle du bas de la brique, s'il y en a une
	and $03
	ld a,l
	jr z,+
	and $f0
	or $08
+
	ld b,a
	ld a,l
	swap a
	and $f0
	or $08
	ld c,a
	call hitStone
	; (la suivante viendra plus vite)
	ld a,BRIQUES_RALLY-2
	ld (wBriquesRally),a
	ret


; ==================================================================================================
; La poutre ($37), au-dessus de la tête de Link
; ==================================================================================================
beam:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	inc a
	ld (de),a
	call interactionInitGraphics
	call objectSetVisiblec2
+
	ld h,d
	ld l,Interaction.yh
	ld (hl),BRIQUES_BEAM_Y
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ret


; ==================================================================================================
; Le rubis d'une pierre dorée ($38) : il tombe ; sur la poutre, 5 rubis
; ==================================================================================================
gem:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	inc a
	ld (de),a
	call interactionInitGraphics
	call objectSetVisiblec1
+
	ld a,(wTextIsActive)
	or a
	ret nz
	ld h,d
	ld l,Interaction.yh
	inc (hl)
	ld a,(hl)
	cp BRIQUES_FLOOR_Y+6
	jp nc,interactionDelete
	sub BRIQUES_REST_Y
	cp $0d
	ret nc
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld b,a
	ld a,(hl)
	sub b
	add 19
	cp 38
	ret nc
	push de
	ld a,TREASURE_RUPEES
	ld c,RUPEEVAL_005
	call giveTreasure
	pop de
	ld a,SND_RUPEE
	call playSound
	jp interactionDelete


;;
; Crée un objet du casse-pierres (b = son sous-type) ; createObjectAtTmp : à la pierre qu'on vient de toucher
createObjectAtTmp:
	call createObject
	ret nz
	ld l,Interaction.yh
	ld a,(wBalladeTerrierTmp+1)
	ldi (hl),a
	inc l
	ld a,(wBalladeTerrierTmp+2)
	ld (hl),a
	ret
createObject:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),b
	xor a
	ret

;;
; Montre l'image a (en tuiles) de l'objet, en relatif (le jeu recale oamTileIndexBase selon la place des images
; en mémoire vidéo). var3e l'image montrée. Rend h = d
briquesShowTile:
	ld h,d
	ld l,Interaction.var3e
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ret
