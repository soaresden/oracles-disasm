; ==================================================================================================
; BALLADE: l'étage dans le noir, le 4F de la Tour Sans-Nuit (5:c8, 5:c9, 5:ca ; idée de Denis, à la
; place de l'infiltration : « un étage complet qui est dans le noir et on a juste une petite lumière qui
; n'éclaire que 2 cases autour de nous »).
;
; - On ne voit que deux cases autour de Link. Le reste est peint en noir, sans toucher aux cases
;   (wRoomLayout, wRoomCollisions) : la tuile $02 (toute en couleur 3, presque noire dans la palette 5),
;   prioritaire sur les objets : tout ce qui est dans le noir est caché, au pixel près.
; - Dans le noir, les ennemis se voient à leurs yeux (EYES_TILE), qui clignotent.
; - Une torche allumée éclaire deux cases autour d'elle. 5:c8 : les trois torches ouvrent la porte
;   de l'est, pour de bon (drapeau $80 ; singleTileChanges.s les garde allumées).
; - L'épée reprise (ROOMFLAG_ITEM de 5:ca) : la lumière grandit autour de Link, les ennemis de la salle
;   se dissipent ; tout l'étage est éclairé pour de bon.
;
; roomDrawn : la salle est dessinée en noir (roomGfxChanges.s). controller : INTERAC_BALLADE_CREUSE $29.
; ==================================================================================================
.define DARK_RADIUS		$02
.define DARK_RADIUS_MAX		$11	; toute la salle, d'où qu'on soit
.define DARK_BUDGET		$04	; cases redessinées par image, au plus
.define DARK_EYES_SHUT		$0a	; les yeux clignotent : fermés 10 images...
.define DARK_EYES_TIME		$78	; ... sur 120
.define DARK_SWORD_FLAGS	$caca	; wGroup5RoomFlags + $ca (le coffre de l'épée)

.enum Interaction.var30
	darkTorches	dsb 4	; les torches allumées (0 : aucune)
	darkEyes	dsb 6	; les cases des ennemis ($ff : aucun)
	darkRadius	db
	darkCenter	db	; la case de Link
	darkScan	db	; la prochaine case à vérifier
	darkBlink	db
	darkBudget	db
	darkPhase	db
.ende

;;
; @param[out]	zflag	nz si la salle est dans le noir
isDark:
	ld a,(wActiveGroup)
	cp $05
	jr nz,@no
	ld a,(wActiveRoom)
	sub $c8
	cp $03
	jr nc,@no
	ld a,(DARK_SWORD_FLAGS)
	cpl
	and ROOMFLAG_ITEM
	ret
@no:
	xor a
	ret

;;
; La salle vient d'être dessinée dans w3VramTiles (pas encore à l'écran) : tout en noir, sauf autour de
; la case où Link arrive.
roomDrawn:
	call isDark
	ret z
	call arrivalCell
	ld a,:w3VramTiles
	ld ($ff00+R_SVBK),a
	ld c,$00
@next:
	ld a,DARK_RADIUS
	call inDisc
	jr c,@skip
	call cellAddress
	ld a,$02
	ldi (hl),a
	ld (hl),a
	ld de,$001f
	add hl,de
	ldi (hl),a
	ld (hl),a
	ld de,$03df
	add hl,de
	ld a,$85
	ldi (hl),a
	ld (hl),a
	ld de,$001f
	add hl,de
	ldi (hl),a
	ld (hl),a
@skip:
	inc c
	ld a,c
	cp LARGE_ROOM_HEIGHT<<4
	jr c,@next
	ret

;;
; @param[out]	b	La case où Link arrive : la sienne, ou le bord d'en face s'il change de salle à pied
arrivalCell:
	call linkCell
	ld a,(wScrollMode)
	cp $08
	ret nz
	ld a,(wScreenTransitionDirection)
	and $03
	jr z,@up
	dec a
	jr z,@right
	dec a
	jr z,@down
	ld a,b
	and $f0
	or LARGE_ROOM_WIDTH-1
	ld b,a
	ret
@right:
	ld a,b
	and $f0
	ld b,a
	ret
@down:
	ld a,b
	and $0f
	ld b,a
	ret
@up:
	ld a,b
	and $0f
	or (LARGE_ROOM_HEIGHT-1)<<4
	ld b,a
	ret

;;
; @param[out]	b	La case de Link
linkCell:
	ld a,(w1Link.xh)
	swap a
	and $0f
	ld b,a
	ld a,(w1Link.yh)
	and $f0
	or b
	ld b,a
	ret

;;
; @param	c	Une case
; @param[out]	hl	Son adresse dans w3VramTiles
cellAddress:
	ld a,c
	and $f0
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	ld a,c
	and $0f
	add a
	ld e,a
	ld d,$00
	add hl,de
	ld de,w3VramTiles
	add hl,de
	ret

;;
; @param	a	Rayon
; @param	b	Le centre
; @param	c	Une case
; @param[out]	cflag	c si la case est dans le rond (un carré sans ses coins)
inDisc:
	ldh (<hFF8B),a
	ld a,b
	and $f0
	ld h,a
	ld a,c
	and $f0
	sub h
	jr nc,+
	cpl
	inc a
+
	swap a
	ld h,a
	ld a,b
	and $0f
	ld l,a
	ld a,c
	and $0f
	sub l
	jr nc,+
	cpl
	inc a
+
	ld l,a
	ldh a,(<hFF8B)
	cp h
	jr c,@no
	cp l
	jr c,@no
	ld a,h
	add l
	ld l,a
	ldh a,(<hFF8B)
	ld h,a
	srl a
	add h
	cp l
	jr c,@no
	scf
	ret
@no:
	or a
	ret


;;
; Le contrôleur (d = lui)
controller:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @dark
	.dw @dawn
	.dw @lit

@init:
	call interactionIncState
	ld l,darkRadius
	ld (hl),DARK_RADIUS
	ld l,Interaction.counter2
	ld (hl),70		; (les torches déjà allumées)
	ld l,darkEyes
	ld a,$ff
	ld b,$06
-
	ldi (hl),a
	dec b
	jr nz,-
	call isDark
	ret nz
	; l'épée est reprise : il ne reste que la porte
	ld e,Interaction.state
	ld a,$03
	ld (de),a
@lit:
	jp torchDoor

@dark:
	call torchDoor
	call canDraw
	ret nz
	call isDark
	jr z,@sword
	; (peu de cases par image : tout vérifier sans arrêt ralentissait le jeu)
	call linkCell
	ld h,d
	ld l,darkCenter
	ld a,(hl)
	cp b
	jr z,+
	ld (hl),b
	ld l,darkPhase
	ld (hl),$08
+
	call updateEyes
	ld h,d
	ld l,darkPhase
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	call scanWindow
+
	; une torche de plus : on refait vite toute la salle
	ld a,(wNumTorchesLit)
	ld b,a
	ld h,d
	ld l,Interaction.var03
	ld a,(hl)
	cp b
	jr z,+
	ld (hl),b
	ld l,Interaction.counter2
	ld (hl),70
+
	ld l,Interaction.counter2
	ld a,(hl)
	or a
	ld b,$02
	jp z,scanRoom
	dec (hl)
	ld b,$08
	jp scanRoom

; L'épée est là : les ennemis se dissipent, la lumière grandit
@sword:
	ld a,(wDisabledObjects)
	or a
	ret nz
	call interactionIncState
	call dispelEnemies
	ld a,SND_LIGHTTORCH
	call playSound
	ld h,d
	ld l,Interaction.counter1
	ld (hl),60
	ret

@dawn:
	call canDraw
	ret nz
	call updateEyes
	ld h,d
	ld l,darkRadius
	ld a,(hl)
	cp DARK_RADIUS_MAX
	jr nc,@full
	ld a,(wFrameCounter)
	and $03
	jr nz,+
	inc (hl)
+
	ld b,$30
	jp scanRoom
@full:
	ld b,$30
	call scanRoom
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_5b3c
	jp showText

;;
; @param[out]	zflag	z si on peut dessiner ; darkBudget est rempli
canDraw:
	ld a,(wScrollMode)
	and $0e
	ret nz
	ld a,(wTextIsActive)
	or a
	ret nz
	; (pas en même temps que des cases qui changent : trop pour une image)
	ld a,(wChangedTileQueueHead)
	ld b,a
	ld a,(wChangedTileQueueTail)
	cp b
	ret nz
	ld e,darkBudget
	ld a,DARK_BUDGET
	ld (de),a
	xor a
	ret

;;
; 5:c8 : les trois torches allumées ouvrent la porte de l'est, pour de bon
torchDoor:
	ld a,(wActiveRoom)
	cp $c8
	ret nz
	call getThisRoomFlags
	bit 7,a
	jr nz,@open
	ld a,(wNumTorchesLit)
	cp $03
	ret c
	set 7,(hl)
	ld a,SND_SOLVEPUZZLE
	call playSound
@open:
	ld hl,wActiveTriggers
	set 0,(hl)
	ret

;;
; Les ennemis de la salle disparaissent dans un nuage
dispelEnemies:
	ld h,FIRST_ENEMY_INDEX
@next:
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@skip
	ld l,Enemy.yh
	ld b,(hl)
	ld l,Enemy.xh
	ld c,(hl)
	push hl
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_PUFF
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
+
	pop hl
	push hl
	ld l,Enemy.start
	ld b,$40
	call clearMemory
	pop hl
@skip:
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,@next
	ret

;;
; Un menu se referme : le decor vient d'etre remis, il efface la tuile des yeux (bank2.s)
eyesOnExitMenu:
	call isDark
	ret z
loadEyesTile:
	ld hl,darkEyesGfx
	ld de,$9391
	ld bc,:darkEyesGfx
	jp queueDmaTransfer

;;
; Les yeux suivent les ennemis et clignotent
updateEyes:
	ld h,d
	ld l,darkBlink
	ld a,(hl)
	or a
	jr nz,+
	ld (hl),DARK_EYES_TIME
	push de
	call loadEyesTile
	pop de
	ld h,d
	ld l,darkBlink
+
	dec (hl)

	ld h,FIRST_ENEMY_INDEX
	ld e,darkEyes
@nextEnemy:
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@skip
	ld l,Enemy.xh
	ld a,(hl)
	swap a
	and $0f
	ld b,a
	ld l,Enemy.yh
	ld a,(hl)
	and $f0
	or b
	ld b,a
	call @store
	jr z,@redraw
@skip:
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,@nextEnemy
@rest:
	ld b,$ff
	call @store
	jr nz,@rest

@redraw:
	; ils s'ouvrent, ils se ferment (en deux images : darkBudget)
	ld e,darkBlink
	ld a,(de)
	cp DARK_EYES_TIME-2
	jr nc,+
	cp DARK_EYES_SHUT
	ret nc
	cp DARK_EYES_SHUT-2
	ret c
+
	ld e,darkEyes
-
	ld a,(de)
	ld c,a
	push de
	call checkCell
	pop de
	inc e
	ld a,e
	cp darkRadius
	jr nz,-
	ret

; La case d'un ennemi (b) dans la liste (de) ; l'ancienne redevient noire, la nouvelle a ses yeux
; @param[out]	zflag	z si la liste est pleine
@store:
	ld a,(de)
	cp b
	jr z,+
	ld c,a
	ld a,b
	ld (de),a
	push hl
	push de
	push bc
	call checkCell
	pop bc
	ld c,b
	call checkCell
	pop de
	pop hl
+
	inc e
	ld a,e
	cp darkRadius
	ret

;;
; Les 7 x 7 cases autour de Link, en deux images
scanWindow:
	ld e,darkCenter
	ld a,(de)
	sub $33
	ld c,a
	ld b,$04
	ld h,d
	ld l,darkPhase
	bit 0,(hl)
	jr z,+
	ld a,c
	add $40
	ld c,a
	dec b
+
@row:
	push bc
	ld b,$07
@column:
	push bc
	call checkCell
	pop bc
	inc c
	dec b
	jr nz,@column
	pop bc
	ld a,c
	add $10
	ld c,a
	dec b
	jr nz,@row
	ret

;;
; Quelques cases de toute la salle, à tour de rôle (les torches qui s'allument, et ce qui a pu être
; redessiné par le jeu : un coffre ouvert, une porte)
; @param	b	Combien
scanRoom:
	push bc
	ld e,darkScan
	ld a,(de)
	ld c,a
	; une torche allumée ?
	ld h,>wRoomLayout
	ld l,c
	ld a,(hl)
	cp TILEINDEX_LIT_TORCH
	call z,addTorch
	call checkCell
	pop bc
	ret z
	ld h,d
	ld l,darkScan
	inc (hl)
	ld a,(hl)
	cp LARGE_ROOM_HEIGHT<<4
	jr c,+
	ld (hl),$00
+
	dec b
	jr nz,scanRoom
	ret

;;
; @param	c	La case d'une torche allumée (retenue si elle est nouvelle)
addTorch:
	ld h,d
	ld l,darkTorches
-
	ld a,(hl)
	cp c
	ret z
	or a
	jr z,+
	inc l
	ld a,l
	cp darkEyes
	jr nz,-
	ret
+
	ld (hl),c
	ret

;;
; Redessine une case si elle n'est pas comme elle devrait
; @param	c	La case
; @param[out]	zflag	z si on a déjà assez dessiné pour cette image
checkCell:
	ld e,darkBudget
	ld a,(de)
	or a
	ret z
	ld a,c
	cp LARGE_ROOM_HEIGHT<<4
	jr nc,@done
	and $0f
	cp LARGE_ROOM_WIDTH
	jr nc,@done
	call wantedLook
	push de
	call shownLook
	pop de
	cp b
	jr z,@done
	ld h,d
	ld l,darkBudget
	dec (hl)
	push de
	callab tilesets.balladeDrawCell
	pop de
@done:
	or d
	ret

;;
; @param	c	Une case
; @param[out]	b	0 éclairée, 1 noire, 2 des yeux
wantedLook:
	ld e,darkCenter
	ld a,(de)
	ld b,a
	dec e
	ld a,(de)
	call inDisc
	jr c,@lit
	ld e,darkTorches
-
	ld a,(de)
	or a
	jr z,+
	ld b,a
	ld a,DARK_RADIUS
	call inDisc
	jr c,@lit
+
	inc e
	ld a,e
	cp darkEyes
	jr nz,-
	ld a,(de)
	; les yeux
	ld b,$01
	push de
	ld e,darkBlink
	ld a,(de)
	pop de
	cp DARK_EYES_SHUT
	ret c
-
	ld a,(de)
	cp c
	jr z,@eyes
	inc e
	ld a,e
	cp darkRadius
	jr nz,-
	ret
@eyes:
	inc b
	ret
@lit:
	ld b,$00
	ret

;;
; @param	c	Une case
; @param[out]	a	Ce que l'écran montre : 0 éclairée, 1 noire, 2 des yeux
shownLook:
	ld a,($ff00+R_SVBK)
	push af
	ld a,:w3VramTiles
	ld ($ff00+R_SVBK),a
	call cellAddress
	ld e,(hl)
	set 2,h
	ld d,(hl)
	pop af
	ld ($ff00+R_SVBK),a
	ld a,d
	cp $85
	jr z,@dark
	cp $8d
	jr nz,@lit
	ld a,$02
	ret
@dark:
	ld a,e
	cp $02
	jr nz,@lit
	ld a,$01
	ret
@lit:
	xor a
	ret
