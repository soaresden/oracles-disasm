; ==================================================================================================
; BALLADE: le tuto du contre parfait (balladeParry.s), avec Bulle.
;
; Au club (3:24, balladeObjects.surfInstructor), quand Link remonte de la 3e profondeur de la Fosse, ou en
; répondant « Tuto » une fois le contre appris : un fondu, et la petite salle d'entraînement (3:2e, fermée), Link
; et un Lynel face à face, Bulle qui regarde.
; - la démonstration : Link joue tout seul. Il frappe trop tôt : un coup d'épée ordinaire. Puis, au bon moment,
;   l'image se fige (« MAINTENANT ! », le bouton A au-dessus de Link), et l'épée sort : BOUM ;
; - à toi : Link reste en place, le Lynel charge ; trop tôt, trop tard ou BOUM. Aucun cœur perdu. Au bout de
;   ISSEN_MISSES essais ratés, l'image se fige encore une fois au bon moment et attend A ;
; - réussi, ou B, Select ou Start pour arrêter : retour au club, le contre est appris (GLOBALFLAG_BALLADE_CONTRE).
;
; L'épée est sur A dans la salle, quoi que Link porte (balladeCreuse.setSwordLoadout ; ses objets reviennent en
; changeant de salle), son anneau ne sert pas (il revient en partant), et les menus sont fermés (wMenuDisabled ; sauf
; pendant la charge : il empêche aussi les ennemis de toucher Link).
; Les coups, les touches et le contre sont ceux du jeu : le Lynel est un vrai (ENEMY_LYNEL), que la salle fait
; avancer (son état $01 ne fait rien), sans dégâts.
; ==================================================================================================

.define ISSEN_ROOM	$2e	; la salle (groupe 3)
.define ISSEN_Y		$38	; la rangée du duel
.define ISSEN_LINK_X	$28
.define ISSEN_LYNEL_X	$88
.define ISSEN_NOW	$10	; Link à cette distance du Lynel : le bon moment
.define ISSEN_EARLY	$1c	; ... trop tôt
.define ISSEN_FREEZE	90	; la démonstration : l'image figée (images)
.define ISSEN_MISSES	3
.define ISSEN_BACK	$a5	; on revient du premier tuto (noté dans issenReturn, le temps de changer de salle)
.define issenReturn	w5BalladeLecon+$ff	; (le bout de la grille des autres tutos : elle ne sert que pendant eux)

; Interaction.state de la salle
.define ISSEN_ST_TEXT	$02
.define ISSEN_ST_PLACE	$03
.define ISSEN_ST_WAIT	$04
.define ISSEN_ST_CHARGE	$05
.define ISSEN_ST_FREEZE	$06
.define ISSEN_ST_AFTER	$07
.define ISSEN_ST_LEFT	$08

; var30 : la manche
.define ISSEN_DEMO_EARLY	$00
.define ISSEN_DEMO		$01
.define ISSEN_TRY		$02
.define ISSEN_GUIDED		$03	; le jeu montre le moment, et attend A

; Interaction (la salle) : var30 la manche ; var31 le Lynel (l'octet haut de son adresse ; 0 : aucun) ; var32 les
; essais ratés de suite ; var33 = 1 : l'épée est sortie (démonstration) ; var34 les cœurs de Link ; var35 = 1 : le
; contre n'était pas encore appris ; var36 ce qui arrive (1 trop tôt, 2 trop tard, 3 BOUM) ; var37 ce qui suit le texte
; (0 : une autre charge, 1 : on rentre) ; var38 son anneau ; var3e l'image du bouton


; ==================================================================================================
; Au club
; ==================================================================================================

;;
; Bulle (d ; état 6) : le texte fini, un fondu vers la salle
main:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,$05
	ld (de),a
	ld b,ISSEN_ROOM
	ld c,(ISSEN_Y&$f0)|(ISSEN_LINK_X>>4)

;;
; Un fondu vers la salle 3:b, à la case c
issenWarp:
	ld a,$83
	ld (wWarpDestGroup),a
	ld a,b
	ld (wWarpDestRoom),a
	ld a,c
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld (wDisabledObjects),a
	ld a,$03
	ld (wWarpTransition2),a
	ret

;;
; Bulle (d), en arrivant dans la salle : si on revient du premier tuto, elle va le dire (état 8)
arrive:
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld hl,issenReturn
	ld b,(hl)
	ld (hl),$00
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,b
	cp ISSEN_BACK
	ret nz
	ld a,(wActiveRoom)
	cp ISSEN_ROOM
	ret z
	ld e,Interaction.state
	ld a,$08
	ld (de),a
	ret

;;
; Bulle (d ; état 8) : « Tu as appris le contre parfait ! »
learned:
	ld a,(wScrollMode)
	and $01
	ret z
	ld a,$91
	ld (wDisabledObjects),a
	; (le fondu fini ; Marine attend aussi que Link soit libre : balladeBubulle.s)
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld e,Interaction.state
	ld a,$02		; (attendre la fin du texte, puis Link est libre)
	ld (de),a
	ld a,SND_GETITEM
	call playSound
	ld bc,TX_5b4a
	jp showText


; ==================================================================================================
; La salle (INTERAC_BALLADE_CREUSE $3a) ; l'objet est aussi le bouton A au-dessus de Link
; ==================================================================================================
issen:
	ld e,Interaction.state
	ld a,(de)
	cp ISSEN_ST_LEFT
	ret z
	or a
	call nz,issenKeep
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw issenInit
	.dw issenFade
	.dw issenText
	.dw issenPlace
	.dw issenWait
	.dw issenCharge
	.dw issenFreeze
	.dw issenAfter

issenInit:
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	call interactionIncState
	ld l,Interaction.var34
	ld a,(wLinkHealth)
	ld (hl),a
	ld l,Interaction.var38
	ld a,(wActiveRing)
	ld (hl),a
	; (il faut le contre pour s'entraîner)
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call checkGlobalFlag
	jr nz,+
	ld e,Interaction.var35
	ld a,$01
	ld (de),a
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call setGlobalFlag
+
	call issenKeep
	; Link ne bouge pas, tourné vers le Lynel
	xor a
	call issenHold
	ld a,DIR_RIGHT
	ld (w1Link.direction),a
	jp issenSpawn

;;
; À chaque image : l'épée sur A, pas d'anneau, pas de menu, les cœurs comme en arrivant
issenKeep:
	callab balladeCreuse.setSwordLoadout
	ld a,$ff
	ld (wActiveRing),a
	ld e,Interaction.state
	ld a,(de)
	sub ISSEN_ST_CHARGE	; (0 : le Lynel peut toucher Link)
	ld (wMenuDisabled),a
	ld e,Interaction.var34
	ld a,(de)
	ld (wLinkHealth),a
	ret

;;
; Link appuie sur a (les boutons ; 0 : rien), et sur rien d'autre
issenHold:
	ld (wSimulatedInputValue),a
	ld a,$ff
	ld (wUseSimulatedInput),a
	ret

; La salle apparaît ; Bulle présente le Lynel
issenFade:
	call issenLynel
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	and $01
	ret z
	; (l'épée sur A, dans la barre d'état)
	ld a,$ff
	ld (wStatusBarNeedsRefresh),a
	ld bc,TX_5cf9

;;
; Un texte, puis une autre charge
issenSay:
	ld h,d
	ld l,Interaction.state
	ld (hl),ISSEN_ST_TEXT
	jp showText

issenText:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var37
	ld a,(de)
	or a
	jp nz,issenLeave
	ld h,d
	ld l,Interaction.state
	ld (hl),ISSEN_ST_PLACE
	ret

; Link et le Lynel reprennent leur place
issenPlace:
	call issenQuit
	ld c,$00		; (c : ce qui n'est pas encore en place)
	ld a,(w1Link.knockbackCounter)
	or a
	jr z,+
	inc c
	xor a
	jr @link
+
	ld a,(w1Link.xh)
	sub ISSEN_LINK_X
	jr z,@linkThere
	inc a
	cp $03
	jr c,@linkThere		; (à un pixel près)
	dec a
	inc c
	rlca
	ld a,BTN_LEFT
	jr nc,@link
	ld a,BTN_RIGHT
	jr @link
@linkThere:
	ld a,ISSEN_LINK_X
	ld (w1Link.xh),a
	ld a,ISSEN_Y
	ld (w1Link.yh),a
	ld a,DIR_RIGHT
	ld (w1Link.direction),a
	xor a
@link:
	push bc
	call issenHold
	call issenLynel
	pop bc
	jr nz,@lynel
	; plus de Lynel : un autre, une fois Link à sa place
	ld a,c
	or a
	ret nz
	jp issenSpawn
@lynel:
	ld l,Enemy.knockbackCounter
	ld a,(hl)
	or a
	ret nz
	ld l,Enemy.xh
	ld a,(hl)
	cp ISSEN_LYNEL_X
	jr nc,@lynelThere
	inc (hl)
	ld a,DIR_RIGHT
	jp issenLynelWalk
@lynelThere:
	ld a,c
	or a
	ret nz
	; (Link et le Lynel ne clignotent plus : ils peuvent se toucher)
	ld a,(w1Link.invincibilityCounter)
	ld l,Enemy.invincibilityCounter
	or (hl)
	ret nz
	ld a,DIR_LEFT
	call issenLynelWalk
	; À toi : le joueur a l'épée
	ld e,Interaction.var30
	ld a,(de)
	cp ISSEN_TRY
	jr nz,+
	xor a
	ld (wUseSimulatedInput),a
+
	call getRandomNumber
	and $1f
	add 30
	ld h,d
	ld l,Interaction.counter1
	ld (hl),a
	ld l,Interaction.var33
	ld (hl),$00
	ld l,Interaction.var36
	ld (hl),$00
	ld l,Interaction.state
	ld (hl),ISSEN_ST_WAIT
	ret

; Le Lynel regarde Link, puis il charge
issenWait:
	call issenQuit
	call issenStand
	ld a,DIR_LEFT
	call issenLynelWalk
	call issenEvent
	jr nz,issenHappened
	call interactionDecCounter1
	ret nz
	ld l,Interaction.state
	ld (hl),ISSEN_ST_CHARGE
	; (l'épée sortie avant ne compte plus)
	xor a
	ld (wcde3+1),a
	ret

issenCharge:
	call issenQuit
	call issenStand
	call issenEvent
	jr nz,issenHappened
	; un pixel par image, comme les vrais
	ld l,Enemy.xh
	dec (hl)
	ld a,(w1Link.xh)
	ld b,a
	ld a,(hl)
	sub b
	push af
	ld a,DIR_LEFT|$04
	call issenLynelWalk
	pop af
	ld b,a
	; La démonstration : Link sort l'épée trop tôt, ou au bon moment
	ld e,Interaction.var33
	ld a,(de)
	or a
	jr nz,@pressed
	ld e,Interaction.var30
	ld a,(de)
	cp ISSEN_TRY
	ret z
	or a
	ld a,b
	jr z,@early
	cp ISSEN_NOW
	ret nz
	; l'image se fige
	ld h,d
	ld l,Interaction.state
	ld (hl),ISSEN_ST_FREEZE
	ld l,Interaction.counter1
	ld (hl),ISSEN_FREEZE
	ld bc,TX_5cfb
	jp showTextNonExitable
@early:
	cp ISSEN_EARLY
	ret nz
	jp issenPress
@pressed:
	xor a
	jp issenHold

;;
; Quelque chose est arrivé (a : var36) : un moment, puis Bulle le dit
issenHappened:
	ld h,d
	ld l,Interaction.var36
	ld (hl),a
	ld l,Interaction.state
	ld (hl),ISSEN_ST_AFTER
	ld l,Interaction.counter1
	ld (hl),40
	cp $03
	jr nz,+
	ld (hl),70
	call issenNoDrop
+
	xor a
	jp issenHold

; « MAINTENANT ! » : le bouton A au-dessus de Link. La démonstration : un moment, puis l'épée sort ; après trois
; essais ratés, on attend que le joueur appuie sur A
issenFreeze:
	ld a,(wTextIsActive)
	cp $80
	ret nz			; (le texte s'écrit)
	call issenButton
	ld a,(wKeysJustPressed)
	ld b,a
	and BTN_B | BTN_SELECT | BTN_START
	jr nz,issenFreezeQuit
	ld e,Interaction.var30
	ld a,(de)
	cp ISSEN_GUIDED
	jr z,@guided
	call interactionDecCounter1
	ret nz
	jr @now
@guided:
	ld a,b
	and BTN_A
	ret z
@now:
	call issenClose
	ld h,d
	ld l,Interaction.state
	ld (hl),ISSEN_ST_CHARGE

;;
; Link sort l'épée
issenPress:
	ld e,Interaction.var33
	ld a,$01
	ld (de),a
	ld a,BTN_A
	jp issenHold

issenFreezeQuit:
	call issenClose
	jp issenLeave

; La bulle se ferme, le bouton disparaît
issenClose:
	xor a
	ld (wTextIsActive),a
	jp objectSetInvisible

;;
; Le bouton A, au-dessus de Link : levé, enfoncé, tour à tour
issenButton:
	ld h,d
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	sub $18
	ldi (hl),a
	inc l
	ld a,(w1Link.xh)
	ld (hl),a
	ld a,(wFrameCounter)
	and $10
	rrca
	rrca			; (0 ou 4 : l'image, en tuiles)
	ld l,Interaction.var3e
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	jp objectSetVisible80

; Après le coup : ce que Bulle en dit, et la suite
issenAfter:
	call issenLynel
	call interactionDecCounter1
	ret nz
	ld l,Interaction.var30
	ld b,(hl)
	ld l,Interaction.var36
	ld a,(hl)
	cp $03
	jr z,@counter
	; raté
	ld l,Interaction.var30
	ld a,b
	or a
	jr z,@demoNext
	cp ISSEN_TRY
	jr nz,@say
	ld l,Interaction.var32
	inc (hl)
	ld a,(hl)
	cp ISSEN_MISSES
	jr c,@say
	ld (hl),$00
	ld l,Interaction.var30
	ld (hl),ISSEN_GUIDED
	jr @say
@demoNext:
	inc (hl)		; (ISSEN_DEMO)
@say:
	ld l,Interaction.var36
	ld a,(hl)
	dec a
	ld bc,TX_5cfa
	jp z,issenSay
	ld bc,TX_5cfd
	jp issenSay

@counter:
	; BOUM : la démonstration finie, à toi ; ou bravo
	ld a,b
	ld l,Interaction.var30
	ld (hl),ISSEN_TRY
	ld bc,TX_5cfc
	cp ISSEN_TRY
	jp nz,issenSay
	ld l,Interaction.var37
	ld (hl),$01
	ld bc,TX_5cfe
	jp issenSay

;;
; B, Select ou Start : on rentre (l'appelant n'est pas repris)
issenQuit:
	ld a,(wKeysJustPressed)
	and BTN_B | BTN_SELECT | BTN_START
	ret z
	pop hl

;;
; On rentre au club, devant Bulle ; le contre est appris
issenLeave:
	ld h,d
	ld l,Interaction.state
	ld (hl),ISSEN_ST_LEFT
	xor a
	ld (wUseSimulatedInput),a
	ld (wSimulatedInputValue),a
	ld (wMenuDisabled),a
	ld (wcde3+1),a
	ld (w1Link.direction),a	; (DIR_UP)
	dec a
	ld (wBalladeSelectTimer),a	; (cet appui sur Select n'ouvre pas la carte)
	ld e,Interaction.var38
	ld a,(de)
	ld (wActiveRing),a
	callab balladeCreuse.restoreLoadout
	; (la première fois, Bulle le dit : arrive)
	ld e,Interaction.var35
	ld a,(de)
	or a
	jr z,+
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld a,ISSEN_BACK
	ld (issenReturn),a
	ld a,$01
	ld ($ff00+R_SVBK),a
+
	ld b,$24
	ld c,$53
	jp issenWarp

;;
; Link ne marche pas ; il regarde le Lynel tant que son épée n'est pas sortie
issenStand:
	ld hl,wLinkImmobilized
	set 5,(hl)
	ld a,(w1WeaponItem.enabled)
	or a
	ret nz
	ld a,DIR_RIGHT
	ld (w1Link.direction),a
	ret

;;
; Ce qui vient d'arriver (h = le Lynel, ou nz/z de issenLynel)
; @param[out]	a	0 rien, 1 trop tôt (l'épée l'a touché, ou elle est sortie avant), 2 trop tard, 3 BOUM
; @param[out]	zflag	z si rien
; @param[out]	h	le Lynel
issenEvent:
	call issenLynel
	ld a,$03
	jr z,@ret
	ld l,Enemy.health
	ld a,(hl)
	ld (hl),$7f
	cp $7f
	ld a,$01
	jr nz,@ret
	ld a,(w1Link.invincibilityCounter)
	or a
	ret z
	; (touché : l'épée était-elle sortie depuis longtemps ? Sortie à l'instant, c'était trop tard)
	ld a,(wcde3+1)
	or a
	ld b,$02
	jr z,@touched
	ld a,(wcde3)
	ld c,a
	ld a,(wFrameCounter)
	sub c
	cp BALLADE_PARRY_WINDOW
	jr c,@touched
	dec b
@touched:
	ld a,b
	push af
	push hl
	ld a,SND_DAMAGE_LINK
	call playSound
	pop hl
	pop af
@ret:
	or a
	ret

;;
; Le Lynel obéit à la salle : pas de dégâts, il ne meurt que du contre
; @param[out]	h	le Lynel
; @param[out]	zflag	z s'il n'est plus là
issenLynel:
	ld e,Interaction.var31
	ld a,(de)
	or a
	ret z
	ld h,a
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@gone
	inc l
	ld a,(hl)
	cp ENEMY_LYNEL
	jr nz,@gone
	ld l,Enemy.state
	ld a,(hl)
	or a
	jr z,@ok		; (il n'est pas encore prêt)
	dec a
	jr z,@ok
	; sa première image : il ne fera rien tout seul
	ld (hl),$01
	ld l,Enemy.damage
	ld (hl),$00
	ld l,Enemy.health
	ld (hl),$7f
	push hl
	ld a,DIR_LEFT
	call issenLynelWalk
	pop hl
@ok:
	or h
	ret
@gone:
	xor a
	ld (de),a
	ret

;;
; Un Lynel, à sa place, dans un nuage
issenSpawn:
	call getFreeEnemySlot
	ret nz
	ld (hl),ENEMY_LYNEL
	ld e,Interaction.var31
	ld a,h
	ld (de),a
	ld l,Enemy.yh
	ld (hl),ISSEN_Y
	ld l,Enemy.xh
	ld (hl),ISSEN_LYNEL_X
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_PUFF
	ld l,Interaction.yh
	ld (hl),ISSEN_Y
	ld l,Interaction.xh
	ld (hl),ISSEN_LYNEL_X
	ret

;;
; Le Lynel (var31) bouge les pattes
; @param	a	sa direction (+ 4 : il court)
issenLynelWalk:
	ld b,a
	ld e,Interaction.var31
	ld a,(de)
	or a
	ret z
	push de
	ld d,a
	ld e,Enemy.direction
	ld a,(de)
	cp b
	ld a,b
	jr z,+
	ld (de),a
	call enemySetAnimation
+
	call enemyAnimate
	pop de
	ret

;;
; Le Lynel battu ne laisse pas de cœur ni de rubis
issenNoDrop:
	ldhl FIRST_PART_INDEX, Part.enabled
-
	ld l,Part.enabled
	ldi a,(hl)
	or a
	jr z,+
	ld a,(hl)
	cp PART_ENEMY_DESTROYED
	jr nz,+
	ld l,Part.counter2
	set 7,(hl)
+
	inc h
	ld a,h
	cp LAST_PART_INDEX+1
	jr c,-
	ret
