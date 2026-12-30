; ==================================================================================================
; BALLADE: l'île de Marine, côté détente :
; - sa piscine (1:6c ; le bassin : tools/make_piscine.py, story/salles/ile_marine.txt). Link y nage comme il veut. Quand il
;   entre dans l'eau, Marine propose de venir : Oui, et si Zelda est venue sur l'île (GLOBALFLAG_BALLADE_ZELDA), « ON
;   ARRIVE ! », un éclair, et les voilà toutes les deux dans leurs bouées ; sans Zelda, à deux, c'est triste : il faut
;   l'appeler. A près d'elles : une anecdote ; B : il plonge, et se fait gronder ; il sort de l'eau : un éclair, « ON SORT ! »,
;   chacune rentre, ou suit Link de nouveau ;
; - le hamac de Zelda, à côté du terrain de volley (1:5c).
; $3b les bouées sur le sable, et la scène ; $3c Marine dans l'eau, $46 Zelda ; $3d une bouée portée ; $3e Zelda dans son
; hamac.
;
; wBalladeVolleyState pendant la baignade : PISCINE_IN (0 : les filles et leurs bouées disparaissent)
.define PISCINE_IN	$20
; où Link les attend ; Marine à droite, sous l'échelle ; Zelda au milieu, assez bas pour qu'une ligne de l'écran n'ait
; jamais plus de dix sprites. Elles dérivent de trois pixels
.define PISCINE_LINK_Y	$54
.define PISCINE_LINK_X	$3c
.define PISCINE_MARINE_Y	$54
.define PISCINE_MARINE_X	$71
.define PISCINE_ZELDA_Y	$65
.define PISCINE_ZELDA_X	$58
.define PISCINE_MARINE_TALES	12	; ses anecdotes : TX_5c17-5c1e, puis TX_5313-5316
.define PISCINE_ZELDA_TALES	6	; TX_5317-531c
; Zelda, au milieu de ses deux palmiers (story/salles/objets.txt)
.define HAMAC_X		$40
; ==================================================================================================

;;
; Les bouées ($3b), posées sur le sable. var30 : Marine suivait Link ; var32 : des images à attendre ; var33 : la question
; est posée (jusqu'à ce qu'il sorte de l'eau)
pool:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @answer
	.dw @arrive
	.dw @white
	.dw @splash
	.dw @ready
	.dw @bath
	.dw @flash
	.dw @back
	.dw @free

@init:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	call interactionIncState
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$18
	call objectSetVisible82
	xor a
	jp showLayout

@idle:
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wPaletteThread_mode)
	or b
	ret nz
	call objectPreventLinkFromPassing
	ld a,(wLinkSwimmingState)
	ld b,a
	or a
	jr nz,+
	; sur la terre : elle redemandera
	ld e,Interaction.var33
	ld (de),a
	ret
+
	; Link nage avec Marine et plonge : elle le rappelle à l'ordre, et il remonte
	rlca
	jr nc,+
	ld a,(wBalladeMarineFollow)
	or a
	ret z
	ld bc,TX_5310
	jp scold
+
	; il est dans l'eau (pas dans le Songe) : elle propose de venir, une fois
	ld a,b
	and $0f
	cp $03
	ret nz
	ld a,(wActiveGroup)
	dec a
	ret nz
	ld a,(wDisabledObjects)
	or a
	ret nz
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	or a
	ret nz
	inc (hl)
	call interactionIncState
	ld bc,TX_5c15
	jp showText

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	inc a
	ld (de),a
	ld a,(wSelectedTextOption)
	or a
	ret nz
	; à deux, c'est triste : il faut appeler Zelda
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	ld bc,TX_5312
	jp z,showText
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	call @hold
	ld bc,TX_5311
	jp showText

@hold:
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ret

; « ON ARRIVE ! » : l'écran blanc
@arrive:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	push de
	ld a,PALH_ZELDA
	call loadPaletteHeader
	pop de
	ld a,SND_JUMP
	call playSound
	jp fastFadeoutToWhite

; Tout blanc : elles prennent leurs bouées
@white:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld h,d
	ld l,Interaction.var32
	ld a,(hl)
	or a
	jr nz,+
	ld (hl),12
	ld a,PISCINE_IN
	ld (wBalladeVolleyState),a
	; (celle qui suivait Link)
	ld hl,wBalladeMarineFollow
	ld a,(hl)
	ld (hl),$00
	ld e,Interaction.var30
	ld (de),a
	call removeFollower
	call objectSetInvisible
	ld bc,$3c01
	call create
	ld bc,$4602
	call create
	ld bc,$3d01
	call create
	ld bc,$3d02
	call create
	ld hl,w1Link.yh
	ld (hl),PISCINE_LINK_Y
	ld l,<w1Link.xh
	ld (hl),PISCINE_LINK_X
	ld l,<w1Link.direction
	ld (hl),DIR_RIGHT
	ret
+
	; (le temps de charger leurs images)
	dec (hl)
	ret nz
	call interactionIncState
	jp fastFadeinFromWhite

@splash:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call interactionIncState
	ld a,SND_SPLASH
	call playSound
	ld a,TREASURE_HEART_REFILL
	ld c,$40
	call giveTreasure
	ld bc,TX_5c16
	jp showText

; Link nage (Start et Select : non)
@ready:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld (wDisabledObjects),a
	jp interactionIncState

@bath:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wLinkSwimmingState)
	rlca
	ld bc,TX_530f
	jp c,scold
	or a
	ret nz
	ld a,(wLinkInAir)
	or a
	ret nz
	; sorti de l'eau : un éclair
	call @hold
	call interactionIncState
	ld a,SND_LIGHTNING
	call playSound
	jp fastFadeoutToWhite

@flash:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call interactionIncState
	xor a
	ld (wBalladeVolleyState),a
	call objectSetVisible82
	; elle suivait Link : ils repartent ensemble
	ld e,Interaction.var30
	ld a,(de)
	ld (wBalladeMarineFollow),a
	or a
	jr z,+
	ld bc,$1900
	call create
	jr nz,+
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
+
	jp fastFadeinFromWhite

@back:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call interactionIncState
	ld e,Interaction.var30
	ld a,(de)
	or a
	ld bc,TX_5c1f
	jr z,+
	ld c,<TX_5c20
+
	jp showText

@free:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret

;;
; Link a plongé : on le gronde, et il remonte
; @param	bc	Le texte
scold:
	ld a,$01
	ld (w1Link.counter2),a
	ld a,SND_ERROR
	call playSound
	jp showText

;;
; Où elles flottent : un pixel de haut en bas, trois de gauche à droite, chacune à son rythme
; @param	c	1 Marine, 2 Zelda
; @param[out]	bc	y, x
floatPlace:
	ld a,(wFrameCounter)
	dec c
	ld bc,(PISCINE_MARINE_Y<<8)|PISCINE_MARINE_X
	jr z,+
	add $4c
	ld bc,(PISCINE_ZELDA_Y<<8)|PISCINE_ZELDA_X
+
	ld l,a
	swap a
	and $01
	add b
	ld b,a
	ld a,l
	swap a
	rrca
	and $07
	ld hl,@drift
	rst_addAToHl
	ld a,(hl)
	add c
	ld c,a
	ret

@drift:
	.db $00 $01 $02 $03 $03 $02 $01 $00

;;
; Un objet de la scène
; @param	b	Son sous-type
; @param	c	var03
; @param[out]	hl	Son var03
; @param[out]	zflag	nz : pas de place
create:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),b
	inc l
	ld (hl),c
	xor a
	ret

;;
; Marine qui suit ($19) : effacée, sans son nuage
removeFollower:
	ld h,FIRST_INTERACTION_INDEX
@next:
	ld l,Interaction.id
	ldi a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,+
	ld a,(hl)
	cp $19
	jr nz,+
	ld l,Interaction.start
	ld b,$40
	push hl
	call clearMemory
	pop hl
+
	inc h
	ld a,h
	cp $e0
	jr c,@next
	ret

;;
; Marine ($3c, var03 = 1) et Zelda ($46, var03 = 2), dans leurs bouées : elles regardent Link ; A : une anecdote.
; var35 : la prochaine
girl:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	call interactionInitGraphics
	call interactionIncState
	call interactionSetAlwaysUpdateBit
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$0a
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	call getRandomNumber
	and $03
	ld e,Interaction.var35
	ld (de),a
	call objectSetVisible82
@run:
	; (on est sorti de l'eau)
	ld a,(wBalladeVolleyState)
	or a
	jr nz,+
	ld e,Interaction.pressedAButton
	call objectRemoveFromAButtonSensitiveObjectList
	jp interactionDelete
+
	ld e,Interaction.var03
	ld a,(de)
	ld c,a
	call floatPlace
	call place
	call objectPreventLinkFromPassing
	call @look
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	; l'anecdote, et la suivante pour la prochaine fois
	ld h,d
	ld l,Interaction.var35
	ld c,(hl)
	inc (hl)
	ld e,Interaction.var03
	ld a,(de)
	dec a
	ld a,(hl)
	jr nz,@zelda
	cp PISCINE_MARINE_TALES
	jr c,+
	ld (hl),$00
+
	ld a,c
	ld b,>TX_5c17
	add <TX_5c17
	cp <TX_5c17+8
	jr c,+
	ld b,>TX_5313
	add <TX_5313-(<TX_5c17+8)
+
	ld c,a
	jp showText
@zelda:
	cp PISCINE_ZELDA_TALES
	jr c,+
	ld (hl),$00
+
	ld a,c
	ld b,>TX_5317
	add <TX_5317
	ld c,a
	jp showText

; De profil vers Link ; de face quand il est juste au-dessus ou en dessous
@look:
	ld h,d
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	sub (hl)
	ld bc,$0102
	jr nc,+
	dec b
	cpl
	inc a
+
	cp $0a
	jr nc,+
	ld bc,$0000
+
	callab balladeFin.humanShowC
	ret

;;
; Une bouée portée ($3d ; var03 : 1 celle de Marine, 2 celle de Zelda) : devant celle qui est dedans
ring:
	ld a,(wBalladeVolleyState)
	or a
	jp z,interactionDelete
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call interactionInitGraphics
	call interactionIncState
	call interactionSetAlwaysUpdateBit
	call objectSetVisible80
	ld e,Interaction.var03
	ld a,(de)
	call showLayout
+
	ld e,Interaction.var03
	ld a,(de)
	ld c,a
	call floatPlace
	ld a,b
	add $05
	ld b,a

; L'objet se met en b (y), c (x)
place:
	ld h,d
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	ret

;;
; Montre l'image a (elles sont dans ages.s : interactionOamDataBalladeBouees et la suite)
; @param	a	0 les deux bouées, 1 celle de Marine, 2 celle de Zelda
showLayout:
	ld hl,@layouts
	rst_addDoubleIndex
	ld e,Interaction.oamDataAddress
	ldi a,(hl)
	ld (de),a
	inc e
	ld a,(hl)
	ld (de),a
	ret

; Interaction.oamDataAddress (bits 14-15 : la banque, 0 pour $13)
@layouts:
	.dw interactionOamDataBalladeBouees+$4000
	.dw interactionOamDataBalladeBoueeMarine+$4000
	.dw interactionOamDataBalladeBoueeZelda+$4000

;;
; Zelda dans son hamac ($3e), entre les deux petits palmiers (GLOBALFLAG_BALLADE_ZELDA : elle est venue ; le jour
; même, elle est encore devant la maison, 1:5b). Ce qu'elle propose : balladeFin.zeldaMenu.
; Seule, elle se balance et remplit son carnet de picross : elle tourne une page, écrit, réfléchit, trouve, et
; recommence (@story). Quand on lui parle, le hamac s'arrête, elle pose son carnet et salue (@greeting) ; tant que ça
; dure (un texte, un écran), elle attend et cligne des yeux ; puis elle reprend son carnet.
; var3a : on lui parle ; var3b : où elle en est de @greeting (0 : elle lit), var3c : le temps qui reste ;
; var3d : où elle en est de @story, var3e : le temps qui reste ; var3f : le balancement
.define HAMAC_GREETING_LAST	8
.define HAMAC_ALONE		5	; la première image de @story dans hamacLayouts (avant : celles de @greeting)
.define HAMAC_LAYOUT_SIZE	1+12*4

hammock:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	jp z,interactionDelete
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$08
	inc l
	ld (hl),$10
	ld l,Interaction.var3e
	ld (hl),$20
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	call objectSetVisible82
	call @show
@palette:
	push de
	ld a,PALH_ZELDA_HAMAC
	call loadPaletteHeader
	pop de
	ret

@run:
	; (le jeu recharge parfois les palettes des sprites)
	ld a,(wFrameCounter)
	and $3f
	jr nz,+
	ld a,(wPaletteThread_mode)
	or a
	call z,@palette
+
	call @spokenTo
	call @pose
	call @show

	; elle se balance ; au milieu, immobile, quand elle a posé son carnet
	ld h,d
	ld l,Interaction.var3b
	ld a,(hl)
	or a
	ld l,Interaction.var3f
	jr z,+
	ld (hl),$ff
+
	inc (hl)
	ld a,(hl)
	swap a
	and $07
	ld hl,@swing
	rst_addAToHl
	ld a,(hl)
	add HAMAC_X
	ld e,Interaction.xh
	ld (de),a
	call objectPreventLinkFromPassing
	jpab balladeFin.zeldaMenu

@swing:
	.db $00 $01 $01 $01 $00 $ff $ff $ff

;;
; var3a : lui parle-t-on ? Oui dès qu'on appuie, puis tant que son menu n'est pas revenu au repos ou que son dernier
; texte est à l'écran. Elle bouge aussi pendant ses textes (le bit 7 de Interaction.enabled), et seulement les siens
@spokenTo:
	ld h,d
	ld l,Interaction.pressedAButton
	ld a,(hl)
	or a
	jr nz,@yes
	ld l,Interaction.state
	ld a,(hl)
	dec a
	jr nz,@yes
	ld l,Interaction.var3a
	ld a,(hl)
	or a
	ret z
	ld a,(wTextIsActive)
	or a
	ret nz
	ld (hl),a
	ld l,Interaction.enabled
	res 7,(hl)
	ret
@yes:
	ld l,Interaction.var3a
	ld (hl),$01
	ld l,Interaction.enabled
	set 7,(hl)
	ret

;;
; Ce qu'elle fait à cette image
@pose:
	ld h,d
	ld l,Interaction.var3a
	ld a,(hl)
	inc l
	ld b,(hl)
	inc l
	or a
	jr z,@resume

	; on lui parle : l'image d'après, quand c'est l'heure ; à la fin, elle cligne des yeux
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret nz
+
	inc b
	ld a,b
	cp HAMAC_GREETING_LAST+1
	jr c,@setGreeting
	dec a
	dec a
	jr @setGreeting

@resume:
	; elle lit
	ld a,b
	or a
	jr z,@read
	; elle y revient : les deux premières images, à l'envers
	ld a,$02
	cp b
	jr c,@setGreeting
	dec (hl)
	ret nz
	ld a,b
	dec a
@setGreeting:
	ld l,Interaction.var3b
	ldi (hl),a
	add a
	ld bc,@greeting+1
	call addAToBc
	ld a,(bc)
	ld (hl),a
	ret

@read:
	ld l,Interaction.var3e
	dec (hl)
	ret nz
	dec l
	inc (hl)
	ld a,(hl)
	cp (@storyEnd-@story)/2
	jr c,+
	xor a
	ld (hl),a
+
	ld hl,@story+1
	rst_addDoubleIndex
	ld a,(hl)
	ld e,Interaction.var3e
	ld (de),a
	ret

;;
; Montre l'image du moment
@show:
	ld e,Interaction.var3b
	ld a,(de)
	ld hl,@greeting
	or a
	jr nz,+
	ld e,Interaction.var3d
	ld a,(de)
	ld hl,@story
+
	rst_addDoubleIndex
	ld a,(hl)
	ld hl,hamacLayouts+$8000	; (la quatrième banque d'images : @drawObject, bank0.s)
	ld bc,HAMAC_LAYOUT_SIZE
	or a
	jr z,+
-
	add hl,bc
	dec a
	jr nz,-
+
	ld e,Interaction.oamDataAddress
	ld a,l
	ld (de),a
	inc e
	ld a,h
	ld (de),a
	ret

; Quand on lui parle : l'image, combien de temps
@greeting:
	.db $00 $00
	.db $00 $06	; elle baisse son carnet
	.db $01 $08	; le pose sur elle
	.db $02 $09	; elle salue
	.db $03 $09
	.db $02 $09
	.db $03 $09
	.db $01 $6e	; elle écoute
	.db $04 $09	; et cligne des yeux (HAMAC_GREETING_LAST)

; Seule : l'image, combien de temps
@story:
	; elle lit
	.db HAMAC_ALONE+0, $34
	.db HAMAC_ALONE+1, $20
	.db HAMAC_ALONE+2, $05
	.db HAMAC_ALONE+0, $18
	; elle tourne la page
	.db HAMAC_ALONE+3, $0a
	.db HAMAC_ALONE+1, $18
	.db HAMAC_ALONE+0, $10
	; elle écrit
	.db HAMAC_ALONE+4, $09
	.db HAMAC_ALONE+5, $07
	.db HAMAC_ALONE+4, $09
	.db HAMAC_ALONE+5, $09
	.db HAMAC_ALONE+4, $07
	.db HAMAC_ALONE+5, $08
	.db HAMAC_ALONE+4, $09
	.db HAMAC_ALONE+5, $07
	; elle réfléchit
	.db HAMAC_ALONE+6, $20
	.db HAMAC_ALONE+7, $10
	.db HAMAC_ALONE+6, $10
	.db HAMAC_ALONE+7, $10
	.db HAMAC_ALONE+6, $1a
	; et reprend
	.db HAMAC_ALONE+4, $08
	.db HAMAC_ALONE+5, $08
	.db HAMAC_ALONE+4, $08
	.db HAMAC_ALONE+5, $08
	.db HAMAC_ALONE+4, $0a
	; trouvé
	.db HAMAC_ALONE+8, $0a
	.db HAMAC_ALONE+1, $08
	.db HAMAC_ALONE+8, $0a
	.db HAMAC_ALONE+1, $08
	.db HAMAC_ALONE+8, $0a
	.db HAMAC_ALONE+1, $20
@storyEnd:

; Les morceaux (art/hamac.txt) : leur première tuile, dans l'ordre de la planche ; dans les attributs, $04 : la palette
; rouge (2, au lieu de 6), $07 : la bleue (1)
.define HAMAC_CORDE	$00
.define HAMAC_TOILE	$02
.define HAMAC_ZELDA	$06
.define HAMAC_CARNET	$0c
.define HAMAC_ECRIT	$0e
.define HAMAC_ECRIT2	$10
.define HAMAC_PAGE	$12
.define HAMAC_POSE	$14
.define HAMAC_YEUX	$16
.define HAMAC_BULLE	$18
.define HAMAC_ECLAT	$1a
.define HAMAC_MAIN	$1c

; Un morceau : sa colonne et sa rangée (depuis le coin du hamac, 48 pixels de large), sa tuile, ses attributs
.macro m_HamacPiece
	.db (\2)&$ff, ($f0+(\1))&$ff, \3, \4
.endm
; La toile et ses deux cordes : devant tout le reste (6 sprites)
.macro m_HamacCloth
	m_HamacPiece 8, 10, HAMAC_TOILE, $04
	m_HamacPiece 16, 17, HAMAC_TOILE+2, $04
	m_HamacPiece 24, 17, HAMAC_TOILE+2, $24
	m_HamacPiece 32, 10, HAMAC_TOILE, $24
	m_HamacPiece 0, -6, HAMAC_CORDE, $00
	m_HamacPiece 40, -6, HAMAC_CORDE, $20
.endm
; Elle, derrière (3 sprites)
.macro m_HamacZelda
	m_HamacPiece 10, 1, HAMAC_ZELDA, $00
	m_HamacPiece 18, 1, HAMAC_ZELDA+2, $00
	m_HamacPiece 26, 8, HAMAC_ZELDA+4, $00
.endm

; Ses images, HAMAC_LAYOUT_SIZE octets chacune : le nombre de sprites (12 au plus), puis chacun ; les premiers sont
; devant. Peu de sprites sur une ligne : Link et Marine peuvent passer à côté (dix au plus).
hamacLayouts:
	; elle baisse son carnet
	.db 10
	m_HamacCloth
	m_HamacPiece 25, -6, HAMAC_CARNET, $07
	m_HamacZelda
	.dsb 8,0
	; il est posé sur elle
	.db 10
	m_HamacCloth
	m_HamacPiece 23, 8, HAMAC_POSE, $07
	m_HamacZelda
	.dsb 8,0
	; elle salue
	.db 11
	m_HamacCloth
	m_HamacPiece 23, 8, HAMAC_POSE, $07
	m_HamacPiece 24, -8, HAMAC_MAIN, $00
	m_HamacZelda
	.dsb 4,0
	.db 11
	m_HamacCloth
	m_HamacPiece 23, 8, HAMAC_POSE, $07
	m_HamacPiece 25, -8, HAMAC_MAIN, $00
	m_HamacZelda
	.dsb 4,0
	; elle cligne des yeux
	.db 11
	m_HamacCloth
	m_HamacPiece 23, 8, HAMAC_POSE, $07
	m_HamacPiece 18, -7, HAMAC_YEUX, $00
	m_HamacZelda
	.dsb 4,0
	; HAMAC_ALONE : elle lit
	.db 10
	m_HamacCloth
	m_HamacPiece 25, -9, HAMAC_CARNET, $07
	m_HamacZelda
	.dsb 8,0
	.db 10
	m_HamacCloth
	m_HamacPiece 25, -10, HAMAC_CARNET, $07
	m_HamacZelda
	.dsb 8,0
	; elle cligne des yeux
	.db 11
	m_HamacCloth
	m_HamacPiece 25, -9, HAMAC_CARNET, $07
	m_HamacPiece 18, -7, HAMAC_YEUX, $00
	m_HamacZelda
	.dsb 4,0
	; elle tourne la page
	.db 10
	m_HamacCloth
	m_HamacPiece 25, -9, HAMAC_PAGE, $07
	m_HamacZelda
	.dsb 8,0
	; elle écrit
	.db 10
	m_HamacCloth
	m_HamacPiece 25, -9, HAMAC_ECRIT, $07
	m_HamacZelda
	.dsb 8,0
	.db 10
	m_HamacCloth
	m_HamacPiece 25, -9, HAMAC_ECRIT2, $07
	m_HamacZelda
	.dsb 8,0
	; elle réfléchit
	.db 12
	m_HamacCloth
	m_HamacPiece 25, -9, HAMAC_CARNET, $07
	m_HamacPiece 10, -16, HAMAC_BULLE, $00
	m_HamacPiece 18, -16, HAMAC_BULLE, $20
	m_HamacZelda
	.db 12
	m_HamacCloth
	m_HamacPiece 25, -9, HAMAC_CARNET, $07
	m_HamacPiece 10, -15, HAMAC_BULLE, $00
	m_HamacPiece 18, -15, HAMAC_BULLE, $20
	m_HamacZelda
	; elle a trouvé
	.db 12
	m_HamacCloth
	m_HamacPiece 25, -11, HAMAC_CARNET, $07
	m_HamacPiece 22, -18, HAMAC_ECLAT, $00
	m_HamacPiece 30, -18, HAMAC_ECLAT, $20
	m_HamacZelda
hamacLayoutsEnd:
.if hamacLayoutsEnd-hamacLayouts != (HAMAC_ALONE+9)*HAMAC_LAYOUT_SIZE
	.fail
.endif
