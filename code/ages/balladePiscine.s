; ==================================================================================================
; BALLADE: l'île de Marine, côté détente :
; - sa piscine (1:6c ; le bassin : tools/make_piscine.py, story/salles/ile_marine.txt). Link y nage comme il
;   veut ; et avec Marine, chacun sur sa bouée : « Piscine » dans son menu (1:5c, balladeFin.islandMarine), ou A devant
;   les deux bouées posées sur le sable, même quand elle suit Link ;
; - le hamac de Zelda, à côté du terrain de volley (1:5c).
; $3b les bouées, puis la scène ; $3c Marine dans l'eau ; $3d une bouée portée ; $3e Zelda dans son hamac.
;
; wBalladeVolleyState (0 : rien ; 1 à 8 : le volley) dit aussi où en est la baignade, pendant les fondus :
.define PISCINE_IN	$20	; on se baigne ; + 1 : Marine suivait Link, elle le suivra encore après
.define PISCINE_BACK	$22	; on revient au bord
.define PISCINE_ROOM	$6c
.define PISCINE_EDGE	$44	; la case où l'on revient, sur la margelle (Marine derrière Link, à gauche des bouées)
; dans l'eau : Link à gauche, Marine à droite, sous l'échelle ; ils dérivent de trois pixels
.define PISCINE_LINK_Y	$56
.define PISCINE_LINK_X	$47
.define PISCINE_MARINE_Y	$5c
.define PISCINE_MARINE_X	$71
; Zelda, au milieu de ses deux palmiers (story/salles/objets.txt)
.define HAMAC_X		$40
; ==================================================================================================

;;
; On va à la piscine : fondu, puis les bouées (pool) font la suite
go:
	ld a,(wBalladeMarineFollow)
	or a
	ld a,PISCINE_IN
	jr z,+
	inc a
+
; @param	a	wBalladeVolleyState
warp:
	ld (wBalladeVolleyState),a
	ld a,$81
	ld (wWarpDestGroup),a
	ld a,PISCINE_ROOM
	ld (wWarpDestRoom),a
	ld a,PISCINE_EDGE
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld a,$03
	ld (wWarpTransition2),a
	ret

;;
; Les bouées ($3b). var30 le temps qui reste avant la prochaine phrase (deux images à la fois), var31 la phrase suivante
; ($ff : la première, en entrant dans l'eau), var32 les images écoulées depuis le dernier texte
pool:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @answer
	.dw @enter
	.dw @float
	.dw @bye
	.dw @leave
	.dw placeLink

@init:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	ld a,(wBalladeVolleyState)
	cp PISCINE_IN
	jr c,@onSand		; (0, ou un reste du volley)
	cp PISCINE_BACK
	jr nz,@begin
	; revenus au bord : Link est libre
	xor a
	ld (wBalladeVolleyState),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
@onSand:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$18
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	call objectSetVisible82
	xor a
	jp showLayout

@idle:
	call objectPreventLinkFromPassing
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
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
	jp go

; Derrière le fondu : chacun dans sa bouée
@begin:
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	call interactionSetAlwaysUpdateBit
	ld l,Interaction.var30
	ld (hl),40
	inc l
	ld (hl),$ff
	; celle qui suit Link ($19) vient d'arriver avec lui : elle est déjà dans l'eau
	xor a
	ld (wBalladeMarineFollow),a
	call removeFollower
	ld a,DISABLE_ENEMIES|DISABLE_ITEMS|DISABLE_COMPANION
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld bc,$3c00
	call create
	ld bc,$3d00
	call create
	ld bc,$3d01
	call create
	ld a,DIR_DOWN
	ld (w1Link.direction),a
	jp placeLink

; L'écran est là : un plouf, et sa vie se remplit
@enter:
	call placeLink
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call interactionIncState
	ld a,SND_SPLASH
	call playSound
	ld a,TREASURE_HEART_REFILL
	ld c,$40
	jp giveTreasure

; Ils flottent ; de temps en temps, Marine dit quelque chose ; A ou B : on sort
@float:
	call placeLink
	ld h,d
	ld l,Interaction.var32
	ld a,(wTextIsActive)
	or a
	jr z,+
	ld (hl),$00
	ret
+
	inc (hl)
	jr nz,+
	dec (hl)
+
	ld a,(hl)
	cp 10
	jr c,+
	ld a,(wKeysJustPressed)
	and BTN_A|BTN_B
	jr nz,@out
+
	ld a,(wFrameCounter)
	rrca
	ret c
	ld l,Interaction.var30
	dec (hl)
	ld a,(hl)
	; juste avant de parler, ils se tournent l'un vers l'autre ; un peu après, de nouveau de face
	cp 4
	ld b,DIR_RIGHT
	jp z,turnLink
	cp 210
	ld b,DIR_DOWN
	jp z,turnLink
	or a
	ret nz
	ld (hl),240
	inc l
	ld a,(hl)
	inc a
	ld bc,TX_5c16
	jr nz,+
	; (après la première : une au hasard, puis les suivantes, dans l'ordre)
	call getRandomNumber
	and $07
	ld (hl),a
	jp showText
+
	and $07
	ld (hl),a
	add <TX_5c17
	ld c,a
	jp showText

@out:
	call interactionIncState
	ld l,Interaction.var30
	ld (hl),6
	ld b,DIR_RIGHT
	jp turnLink

@bye:
	call placeLink
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	ret nz
	call interactionIncState
	; elle suivait Link : ils repartent ensemble ; sinon, elle rentre au terrain
	ld a,(wBalladeVolleyState)
	rrca
	ld bc,TX_5c1f
	jr nc,+
	ld c,<TX_5c20
+
	jp showText

@leave:
	call placeLink
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld a,(wBalladeVolleyState)
	and $01
	ld (wBalladeMarineFollow),a
	ld a,PISCINE_BACK
	jp warp

;;
; Link, dans sa bouée : il ne fait rien d'autre que flotter
placeLink:
	ld hl,w1Link.state
	ld a,(hl)
	cp LINK_STATE_08
	jr z,+
	xor a
	ld (wcc50),a
	ld a,LINK_STATE_08
	ld (wLinkForceState),a
+
	ld c,$00
	call floatPlace
	ld hl,w1Link.yh
	ld (hl),b
	ld l,<w1Link.xh
	ld (hl),c
	ret

;;
; @param	b	Sa direction
turnLink:
	ld hl,w1Link.direction
	ld (hl),b
	ld a,LINK_ANIM_MODE_WALK
	ld (wcc50),a
	ret

;;
; Où l'on flotte : un pixel de haut en bas, trois de gauche à droite, chacun à son rythme
; @param	c	0 Link, 1 Marine
; @param[out]	bc	y, x
floatPlace:
	ld a,c
	or a
	ld a,(wFrameCounter)
	ld bc,(PISCINE_LINK_Y<<8)|PISCINE_LINK_X
	jr z,+
	add $58
	ld bc,(PISCINE_MARINE_Y<<8)|PISCINE_MARINE_X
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
create:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),b
	inc l
	ld (hl),c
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
; Marine dans sa bouée ($3c) : de face ; de profil quand elle parle (Link la regarde)
marine:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call interactionInitGraphics
	call interactionIncState
	call interactionSetAlwaysUpdateBit
	call objectSetVisible82
+
	ld c,$01
	call floatPlace
	call place
	ld a,(w1Link.direction)
	cp DIR_RIGHT
	ld bc,$0002
	jr z,+
	ld c,b
+
	callab balladeFin.humanShowC
	ret

;;
; Une bouée portée ($3d ; var03 : 0 celle de Link, 1 celle de Marine) : devant celui qui est dedans
ring:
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
	inc a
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
; @param	a	0 les deux bouées, 1 celle de Link, 2 celle de Marine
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
	.dw interactionOamDataBalladeBoueeLink+$4000
	.dw interactionOamDataBalladeBoueeMarine+$4000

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
