; ==================================================================================================
; BALLADE: Marine suit Link et se bat (INTERAC_BALLADE_CREUSE $19, balladeFin.follower), avec la même épée que lui
; ($1b : spr_swords, le même arc, la même force).
;
; Un ennemi près d'elle, et pas trop loin de Link : elle court vers lui, se place en face et frappe jusqu'à ce qu'il tombe.
; Après EPEE_TRIES coups pour rien, ou coincée, elle le laisse un moment. Quand Link donne un coup d'épée, elle en
; donne un aussi. Sinon, elle marche dans le dos de Link. Elle saute et nage avec lui : balladeNage.s.
;
; Variables de $19 : var30 le temps jusqu'au prochain coup (au-dessus de EPEE_PAUSE : le coup est en cours), var31 sa
; direction (0 bas, 1 haut, 2 gauche, 3 droite), var3c depuis combien de temps elle est coincée loin de Link ;
; counter2 elle laisse les ennemis, speed l'ennemi visé, angle depuis combien de temps elle n'avance plus vers lui,
; direction ses coups de suite.
; ==================================================================================================
.define EPEE_TIME	17	; images d'un coup
.define EPEE_PAUSE	12	; images entre deux coups
.define EPEE_RANGE	110	; elle voit un ennemi à cette distance (sur chaque axe : elle court en biais ; 127 au plus)
.define EPEE_LEASH	84	; ... s'il n'est pas à plus de ça de Link (chaque axe)
	; (celui qu'elle poursuit déjà : un peu plus loin, elle finit ce qu'elle a commencé)
.define EPEE_LEASH2	108
.define EPEE_REACH	24	; la portée : devant elle
.define EPEE_SIDE	10	; ... et de côté
.define EPEE_TRIES	8
.define EPEE_NEAR	30	; coincée à moins de ça de Link (chaque axe) : elle est avec lui, elle attend

follow:
	call jumpAndSwim
	ret c
	call isSwimming
	jr z,+
	callab balladeChante.hop
+
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ld a,(hl)
	cp EPEE_PAUSE
	ret nc
+
	; Link est figé (un boss apparaît, une scène) : elle attend aussi. Un boss battu avant le début du combat ne
	; rendrait jamais la main à Link
	ld a,(wDisabledObjects)
	and DISABLE_LINK
	jp nz,walk
	; (dans l'eau, pas de coup d'épée)
	call isSwimming
	jr z,walk
	call hunt
	ret c
	; Link donne un coup d'épée (il ne la tient pas en charge) : elle aussi
	ld e,Interaction.var30
	ld a,(de)
	or a
	jr nz,walk
	ld a,(w1WeaponItem.enabled)
	or a
	jr z,walk
	ld a,(w1WeaponItem.id)
	cp ITEM_SWORD
	jr nz,walk
	ld a,(w1WeaponItem.state)
	dec a
	jp z,strike

;;
; Elle marche derrière Link, comme dans DX : elle vise la case dans le dos de Link, un pixel par image sur chaque axe,
; sans marcher sur un trou ou un mur, ni dans l'eau si Link ne nage pas ; coincée loin de lui 1,5 s (dans l'eau quand il
; est à terre : où qu'il soit) : un nuage, elle réapparaît derrière lui.
walk:
	; une porte vient de se fermer sur elle : elle en sort, vers Link
	call isWalking
	jr nz,+
	call feet
	call getTileCollisionsAtPosition
	cp $0f
	jr nz,+
	ld a,(w1Link.yh)
	ld b,a
	ld a,(w1Link.xh)
	ld c,a
	call deltaTo
	ld h,d
	ld l,Interaction.yh
	ld a,b
	call @toward
	ld l,Interaction.xh
	ld a,c
	call @toward
	jp drawWalk
+
	call goal
	call deltaTo
	; b, c = l'écart jusqu'à sa place
	call isClose
	jr nc,+
	; (elle sort de l'eau : jusqu'au bout)
	call isSwimming
	jr nz,@arrived
	call linkSwims
	jr c,@arrived
	ld a,b
	or c
	jr nz,+
@arrived:
	call isSwimming
	jr nz,@rest
	; (elle chante en nageant)
	ld e,Interaction.var36
	ld a,(de)
	ld hl,wBalladeChanteVoice
	or (hl)
	jp z,swimPose
@rest:
	jpab balladeFin.followRest
+
	call step
	; loin derrière Link qui nage : deux fois plus vite
	push de
	call isSwimming
	pop de
	jr nz,+
	call isFar
	jr c,+
	push de
	call step
	ld a,e
	pop de
	or e
	ld e,a
+
	ld h,d
	ld l,Interaction.var3c
	ld a,e
	or a
	jr z,+
	ld (hl),$00
	jr drawWalk
+
	call isSwimming
	jr nz,+
	call linkSwims
	jr nc,@stuck
+
	push bc
	ld c,EPEE_NEAR
	call objectCheckLinkWithinDistance
	pop bc
	; (près de lui, mais un mur ou l'eau l'arrête : elle attend)
	jr c,@arrived
@stuck:
	ld h,d
	ld l,Interaction.var3c
	inc (hl)
	ld a,(hl)
	cp 90
	jr c,drawWalk
	; (pas sur Link qui tombe dans un trou)
	dec (hl)
	push hl
	call linkIsBack
	pop hl
	jr nc,drawWalk
	ld (hl),$00
	jpab balladeFin.followTeleport

; Un pixel, sans regarder où
; @param	a	L'écart
; @param	hl	Sa position sur cet axe
@toward:
	or a
	ret z
	inc (hl)
	bit 7,a
	ret z
	dec (hl)
	dec (hl)
	ret

;;
; Elle marche dans la direction de l'écart ; un pas toutes les 8 images, comme dans DX : de face et de dos, l'image
; retournée ; de profil, l'image du pas (vers la droite : retournée)
; @param	bc	L'écart (y, x)
drawWalk:
	call isSwimming
	jp z,swimToward
	call turnTo
	ld c,a
	ld a,(wFrameCounter)
	and $08
	rrca
	rrca
	rrca
	ld b,a			; b = le pas (0 ou 1)
	ld a,c
	cp $02
	jr c,show		; 0 de face, 1 de dos ; b : retournée au pas
	sub $02
	ld l,a			; 1 vers la droite
	ld a,b
	add $02
	ld c,a
	ld b,l
; Montre l'image c, retournée si b = 1
show:
	callab balladeFin.humanShowC
	ret

;;
; Elle se tourne du côté du plus grand des deux écarts
; @param	bc	L'écart (y, x)
; @param[out]	a	Sa direction (var31)
turnTo:
	ld a,b
	call abs
	ld e,a
	ld a,c
	call abs
	cp e
	jr nc,@sideways
	bit 7,b
	ld a,$00		; vers le bas : de face
	jr z,@set
	inc a			; vers le haut : de dos
	jr @set
@sideways:
	bit 7,c
	ld a,$03		; vers la droite
	jr z,@set
	dec a			; vers la gauche
@set:
	ld e,Interaction.var31
	ld (de),a
	ret

;;
; @param	bc	Un point (y, x)
; @param[out]	bc	L'écart jusqu'à lui (127 au plus, dans chaque sens : les grandes salles font 240 pixels)
deltaTo:
	ld h,d
	ld l,Interaction.yh
	ld a,b
	call @delta
	ld b,a
	ld l,Interaction.xh
	ld a,c
	call @delta
	ld c,a
	ret
@delta:
	sub (hl)
	jr c,+
	bit 7,a
	ret z
	ld a,$7f
	ret
+
	bit 7,a
	ret nz
	ld a,$81
	ret

abs:
	bit 7,a
	ret z
	cpl
	inc a
	ret

;;
; Un pixel sur chaque axe
; @param	bc	L'écart (y, x) ; gardé
; @param[out]	e	Les axes où elle a pu avancer
step:
	push bc
	ld e,$00
	; en y
	ld a,b
	or a
	jr z,+
	ld b,$01
	bit 7,a
	jr z,++
	ld b,$ff
++
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	add b
	add $04			; (ses pieds)
	ld b,a
	ld l,Interaction.xh
	ld c,(hl)
	call walkable
	jr c,+
	ld h,d
	ld l,Interaction.yh
	ld a,b
	sub $04
	ld (hl),a
	inc e
+
	pop bc
	push bc
	; en x
	ld a,c
	or a
	jr z,+
	ld c,$01
	bit 7,a
	jr z,++
	ld c,$ff
++
	ld h,d
	ld l,Interaction.xh
	ld a,(hl)
	add c
	ld c,a
	ld l,Interaction.yh
	ld a,(hl)
	add $04
	ld b,a
	call walkable
	jr c,+
	ld h,d
	ld l,Interaction.xh
	ld (hl),c
	inc e
+
	pop bc
	ret

;;
; Elle s'occupe d'un ennemi
; @param[out]	cflag	c : oui (elle ne suit pas Link)
hunt:
	ld e,Interaction.counter2
	ld a,(de)
	or a
	jr z,+
	dec a
	ld (de),a
	ret
+
	; Link dans un wagon ou sur un compagnon : elle reste avec lui
	ld a,(wLinkObjectIndex)
	rrca
	ccf
	ret nc
	call target
	jr c,+
	xor a
	ld e,Interaction.angle
	ld (de),a
	ld e,Interaction.speed
	ld (de),a
	ret
+
	; un autre que tout à l'heure : ses coups comptent à partir de zéro
	ld e,Interaction.speed
	ld a,(de)
	cp h
	jr z,+
	ld a,h
	ld (de),a
	xor a
	ld e,Interaction.direction
	ld (de),a
+
	ld l,Enemy.yh
	ld b,(hl)
	ld l,Enemy.xh
	ld c,(hl)
	call deltaTo
	; l = le plus grand des deux écarts, h = l'autre
	ld a,b
	call abs
	ld h,a
	ld a,c
	call abs
	ld l,a
	cp h
	jr nc,+
	ld l,h
	ld h,a
+
	ld a,l
	cp EPEE_REACH+1
	jr nc,@approach
	ld a,h
	cp EPEE_SIDE+1
	jr nc,@approach

	; À portée : elle lui fait face, et frappe dès qu'elle peut
	call turnTo
	ld c,$00
	call pose
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	or a
	jr nz,@busy
	ld l,Interaction.angle
	ld (hl),a
	ld l,Interaction.direction
	inc (hl)
	ld a,(hl)
	cp EPEE_TRIES+1
	jr c,+
	ld (hl),$00
	ld l,Interaction.counter2
	ld (hl),240
+
	call strike
@busy:
	scf
	ret

@approach:
	; vue de côté : elle ne court pas dans les airs
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	ret nz
	; elle court : trois pixels en deux images
	call step
	ld a,(wFrameCounter)
	rrca
	jr nc,+
	push de
	call step
	ld a,e
	pop de
	or e
	ld e,a
+
	ld h,d
	ld l,Interaction.angle
	ld a,e
	or a
	jr z,+
	ld (hl),$ff
+
	inc (hl)
	ld a,(hl)
	cp 20
	jr c,+
	ld (hl),$00
	ld l,Interaction.counter2
	ld (hl),120
+
	call drawWalk
	scf
	ret

;;
; Son ennemi : elle regarde autour d'elle une image sur quatre ; entre-temps, le même (Interaction.speed)
; @param[out]	h	Lui
; @param[out]	cflag	c s'il y en a un
target:
	ld a,(wFrameCounter)
	and $03
	jr z,nearestEnemy
	ld e,Interaction.speed
	ld a,(de)
	or a
	ret z
	ld h,a
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	ret z
	ld l,Enemy.collisionType
	bit 7,(hl)
	ret z
	ld l,Enemy.health
	ld a,(hl)
	or a
	ret z
	scf
	ret

;;
; L'ennemi le plus près d'elle. Les pièges qu'une épée ne tue pas et les cocottes ne l'intéressent pas.
; @param[out]	h	Lui
; @param[out]	cflag	c s'il y en a un
nearestEnemy:
	ld a,EPEE_RANGE+1
	ldh (<hFF8B),a
	xor a
	ldh (<hFF8C),a
	ld h,FIRST_ENEMY_INDEX
@loop:
	ld l,Enemy.enabled
	ldi a,(hl)
	or a
	jr z,@next
	ld b,(hl)
	push hl
	ld hl,@ignored
-
	ldi a,(hl)
	cp b
	jr z,+
	inc a
	jr nz,-
	inc a			; (nz : pas dans la liste)
+
	pop hl
	jr z,@next
	ld l,Enemy.collisionType
	bit 7,(hl)
	jr z,@next
	ld l,Enemy.health
	ld a,(hl)
	or a
	jr z,@next
	ld l,Enemy.yh
	ld b,(hl)
	ld l,Enemy.xh
	ld c,(hl)
	ld e,Interaction.speed
	ld a,(de)
	cp h
	ld e,EPEE_LEASH
	jr nz,+
	ld e,EPEE_LEASH2
+
	ld a,(w1Link.yh)
	sub b
	call @distance
	cp e
	jr nc,@next
	ld a,(w1Link.xh)
	sub c
	call @distance
	cp e
	jr nc,@next
	ld e,Interaction.yh
	ld a,(de)
	sub b
	call @distance
	ld b,a
	ld e,Interaction.xh
	ld a,(de)
	sub c
	call @distance
	cp b
	jr c,+
	ld b,a
+
	ldh a,(<hFF8B)
	cp b
	jr c,@next
	jr z,@next
	ld a,b
	ldh (<hFF8B),a
	ld a,h
	ldh (<hFF8C),a
@next:
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,@loop
	ldh a,(<hFF8C)
	or a
	ret z
	ld h,a
	scf
	ret

; Juste après « sub » : l'écart sans son signe (les grandes salles dépassent 127 pixels)
@distance:
	ret nc
	cpl
	inc a
	ret

@ignored:
	.db ENEMY_BLADE_TRAP, ENEMY_SPARK, ENEMY_PODOBOO, ENEMY_PODOBOO_TOWER, ENEMY_THWIMP, ENEMY_THWOMP
	.db ENEMY_CUCCO, ENEMY_BUTTERFLY, ENEMY_GIANT_CUCCO, ENEMY_HARDHAT_BEETLE
	; (un garde touché court plus vite et voit Link : on passe dans son dos)
	.db ENEMY_AMBI_GUARD
	.db $ff

;;
; Elle donne un coup d'épée dans sa direction (var31)
strike:
	ld h,d
	ld l,Interaction.var30
	ld (hl),EPEE_TIME+EPEE_PAUSE
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$1b
	ld l,Interaction.yh
	ld e,l
	ld a,(de)
	ld (hl),a
	ld l,Interaction.xh
	ld e,l
	ld a,(de)
	ld (hl),a
	ld l,Interaction.relatedObj1
	ld (hl),Interaction.start
	inc l
	ld (hl),d
	ld l,Interaction.var30
	ld e,Interaction.var31
	ld a,(de)
	ld (hl),a
	ld a,SND_SWORDSLASH
	jp playSound

;;
; Sa pose, dans la direction var31
; @param	c	1 : le bras tendu avec l'épée ; 0 : debout
pose:
	ld e,Interaction.var31
	ld a,(de)
	add a
	add c
	ld hl,@poses
	rst_addAToHl
	ld a,(hl)
	ld b,$00
	bit 7,a
	jr z,+
	inc b
+
	and $7f
	ld c,a
	cp $08
	jp c,show
	; de face ou de dos, une moitié change (animations $0a et $0b)
	push af
	ld c,$00
	call show
	pop af
	ld e,Interaction.var3f
	push af
	ld a,$ff
	ld (de),a
	pop af
	add $0a-$08
	jp interactionSetAnimation

; L'image (spr_marine_human ; bit 7 : retournée ; 8 et 9 : le bras tendu de face, de dos) : debout, le bras tendu
@poses:
	.db $00 $08	; bas
	.db $01 $09	; haut
	.db $02 $07	; gauche
	.db $82 $87	; droite

;;
; Le coup d'épée ($1b) : l'épée de Link fait son arc, de côté, en biais, devant, puis revient. var30 la direction, var31 le
; moment de l'arc, var32-var33 où est Marine, var34 la première tuile, relatedObj1 Marine (0 : le tuto du Zora,
; balladeLecon ; juste le dessin).
sword:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	inc a
	ld (de),a
	call interactionInitGraphics
	ld h,d
	ld l,Interaction.oamTileIndexBase
	ld a,(hl)
	ld l,Interaction.var34
	ld (hl),a
	ld l,Interaction.yh
	ld a,(hl)
	ld l,Interaction.var32
	ld (hl),a
	ld l,Interaction.xh
	ld a,(hl)
	ld l,Interaction.var33
	ld (hl),a
	ld l,Interaction.var31
	ld (hl),$ff
	ld l,Interaction.counter1
	ld (hl),EPEE_TIME+1
	call objectSetVisible81

@run:
	call interactionDecCounter1
	jp z,@end
	ld a,(hl)
	ld b,$00
	cp EPEE_TIME-2
	jr nc,+
	inc b
	cp EPEE_TIME-5
	jr nc,+
	inc b
	cp EPEE_TIME-13
	jr nc,+
	inc b
+
	ld l,Interaction.var31
	ld a,(hl)
	cp b
	ret z
	ld (hl),b
	dec l
	ld a,(hl)
	add a
	add a
	add b
	add a
	ld hl,@arc
	rst_addDoubleIndex
	push hl
	ldi a,(hl)
	call interactionSetAnimation
	pop hl
	inc hl
	; ses tuiles (bit 7 : la tête en bas)
	ld b,(hl)
	inc hl
	ld e,Interaction.var34
	ld a,(de)
	ld c,a
	ld a,b
	and $7f
	add c
	ld e,Interaction.oamTileIndexBase
	ld (de),a
	ld e,Interaction.oamFlagsBackup
	ld a,(de)
	bit 7,b
	jr z,+
	or $40
+
	inc e
	ld (de),a
	ld e,Interaction.var32
	ld a,(de)
	add (hl)
	inc hl
	ld e,Interaction.yh
	ld (de),a
	ld e,Interaction.var33
	ld a,(de)
	add (hl)
	ld e,Interaction.xh
	ld (de),a

	; Marine tend le bras ; l'épée touche dès qu'elle est en biais
	ld e,Interaction.var31
	ld a,(de)
	ld c,$00
	or a
	jr z,+
	cp $03
	jr z,+
	inc c
+
	push af
	call @marinePose
	pop af
	dec a
	ret nz
	; (Link vient d'être figé : le coup déjà parti ne touche rien)
	ld a,(wDisabledObjects)
	and DISABLE_LINK
	ret nz
	ld e,Interaction.relatedObj1+1
	ld a,(de)
	or a
	ret z
	call getFreeItemSlot
	ret nz
	inc (hl)
	inc l
	ld (hl),ITEM_28
	inc l
	ld (hl),$01
	ld e,Interaction.var30
	ld a,(de)
	ld bc,@hit
	call addDoubleIndexToBc
	ld l,Item.yh
	ld e,Interaction.var32
	call @coordinate
	ld l,Item.xh
	inc e
@coordinate:
	ld a,(bc)
	inc bc
	push bc
	ld b,a
	ld a,(de)
	add b
	pop bc
	ld (hl),a
	ret

@end:
	ld c,$00
	call @marinePose
	jp interactionDelete

; @param	c	Le bras tendu, ou non (pose)
@marinePose:
	ld h,d
	ld l,Interaction.relatedObj1+1
	ld a,(hl)
	or a
	ret z
	push de
	ld d,a
	ld e,Interaction.enabled
	ld a,(de)
	or a
	jr z,+
	ld e,Interaction.subid
	ld a,(de)
	cp $19
	call z,pose
+
	pop de
	ret

; Où l'épée touche, depuis Marine (y, x)
@hit:
	.db $0e $00, $f2 $00, $00 $f2, $00 $0e	; bas, haut, gauche, droite

; L'arc, pour chaque direction : l'animation (0 comme dessinée, 1 un seul sprite, 5 en miroir), la première tuile
; (0 l'épée couchée, pointe à gauche ; 4 debout ; 6 en biais, pointe en haut à gauche ; bit 7 : retournée de haut en
; bas), sa place depuis Marine (y, x) ; le poing de Marine est à la garde
@arc:
	; bas
	.db $05 $00 $02 $0e
	.db $05 $86 $0e $0d
	.db $01 $84 $10 $04
	.db $01 $84 $0b $04
	; haut
	.db $00 $00 $01 $f2
	.db $00 $06 $f2 $f3
	.db $01 $04 $f0 $fb
	.db $01 $04 $f5 $fb
	; gauche
	.db $01 $04 $f4 $fd
	.db $00 $06 $fb $f1
	.db $00 $00 $00 $f1
	.db $00 $00 $01 $f6
	; droite
	.db $01 $04 $f4 $03
	.db $05 $06 $fb $0f
	.db $05 $00 $00 $0f
	.db $05 $00 $01 $0a
