; ==================================================================================================
; BALLADE: Marine qui suit Link (balladeEpee.s, même section) saute avec lui et nage.
;
; Le saut : quand Link quitte le sol en sautant (la Plume, la Cape, un rebord), elle part juste après lui, à la même
; hauteur ; la Cape la fait planer aussi. En l'air, les trous et l'eau ne l'arrêtent pas, et elle ne se pose que sur une
; case où elle peut se tenir ; si elle n'en trouve pas, un nuage, et elle est près de Link. Face à un ennemi, elle saute
; sur place. Pas de saut en vue de côté, pendant un coup d'épée, un fondu, une scène, ou dans l'eau.
;
; La nage : elle entre dans l'eau quand Link nage, elle en sort dès que la terre est là. Dans l'eau, son sous-type est
; NAGE_SUBID : une autre feuille d'images (spr_marine_nage, tools/make_marine_dx.py), qui prend la place de la première en
; mémoire vidéo (setSheet). Sous l'eau et en vue de côté, elle marche comme sur la terre.
;
; Variables : relatedObj2 le saut (0 : au sol ; bit 7 : en l'air, bit 6 : elle plane, bit 5 : rien ne l'arrête, un rebord,
; bit 4 : sur place ; sinon les images avant de sauter) ; relatedObj2+1 depuis combien de temps elle cherche où se poser ;
; speedZ, z sa hauteur.
; ==================================================================================================
.define NAGE_SUBID	$3f
.define NAGE_AIR	Interaction.relatedObj2
.define NAGE_TIME	Interaction.relatedObj2+1
.define NAGE_DELAY	4	; images entre le saut de Link et le sien
.define NAGE_HOVER	$fa	; la hauteur où elle attend un endroit où se poser
.define NAGE_LOST	60	; images avant de réapparaître près de Link
.define NAGE_FIGHT	32	; un ennemi à moins de ça (sur chaque axe) : elle saute sur place
.define NAGE_FAR	24	; plus loin que ça (sur un axe), elle vole ou nage plus vite

;;
; À chaque image, avant le reste
; @param[out]	cflag	c : elle est en l'air (l'épée et la marche attendent)
jumpAndSwim:
	ld e,NAGE_AIR
	ld a,(de)
	or a
	jr nz,+
	call updateSheet
	call isSwimming
	jr z,@no
	call linkJumped
	ret nc
	ld a,NAGE_DELAY
	ld (de),a
@no:
	or a
	ret
+
	rlca
	jr c,fly
	ld a,(de)
	dec a
	ld (de),a
	jr nz,@no

	; elle saute
	call canJump
	jr nc,@no
	ld b,$80
	ld a,(w1Link.state)
	cp LINK_STATE_JUMPING_DOWN_LEDGE
	jr nz,+
	set 5,b
+
	push bc
	call isFighting
	pop bc
	jr nc,+
	set 4,b
+
	ld h,d
	ld l,NAGE_AIR
	ld (hl),b
	inc l
	ld (hl),$00
	ld l,Interaction.speedZ
	ld (hl),<(-$1e0)	; (la Plume de Link)
	inc l
	ld (hl),>(-$1e0)

; En l'air
fly:
	; Link plane avec la Cape : elle aussi, une fois redescendue à sa hauteur
	ld h,d
	ld l,NAGE_AIR
	bit 6,(hl)
	jr nz,+
	ld a,(wLinkInAir)
	bit 5,a
	jr z,+
	ld a,(w1Link.zh)
	ld b,a
	ld l,Interaction.zh
	ld a,(hl)
	cp b
	jr c,+
	ld l,NAGE_AIR
	set 6,(hl)
	ld l,Interaction.speedZ
	ld (hl),<(-$80)
	inc l
	ld (hl),>(-$80)
+
	; Vers sa place ; sur place face à un ennemi, si le sol est bon
	ld l,NAGE_AIR
	bit 4,(hl)
	jr z,+
	call canLand
	jr c,@pose
+
	call goal
	call deltaTo
	call step
	call isFar
	call nc,step		; (loin : deux fois plus vite)
	; Tournée vers là où elle va ; à sa place, comme Link
	call isClose
	jr c,+
	call turnTo
	jr @pose
+
	ld a,(w1Link.direction)
	and $03
	ld hl,@likeLink
	rst_addAToHl
	ld a,(hl)
	ld e,Interaction.var31
	ld (de),a
@pose:
	ld e,Interaction.var31
	ld a,(de)
	ld hl,@poses
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	call show

	; Elle redescend : pas dans un trou, ni dans l'eau si Link n'y est pas
	ld h,d
	ld l,Interaction.speedZ+1
	bit 7,(hl)
	jr nz,@fall
	ld l,Interaction.zh
	ld a,(hl)
	or a
	jr z,+
	cp NAGE_HOVER
	jr c,@fall
+
	call canLand
	jr c,@fall
	ld h,d
	ld l,Interaction.speedZ
	xor a
	ldi (hl),a
	ld (hl),a
	ld l,NAGE_TIME
	inc (hl)
	ld a,(hl)
	cp NAGE_LOST
	ret c
	; (Link est tombé dans le trou : elle aussi ; elle réapparaît quand il est de retour)
	dec (hl)
	call linkIsBack
	jr nc,@hidden
	call land
	callab balladeFin.followTeleport
	scf
	ret
@hidden:
	ld h,d
	ld l,Interaction.visible
	res 7,(hl)
	scf
	ret
@fall:
	ld h,d
	ld l,Interaction.visible
	set 7,(hl)
	ld l,NAGE_AIR
	bit 6,(hl)
	ld c,$20
	jr z,+
	ld c,$0a
+
	call objectUpdateSpeedZ_paramC
	jr z,@landed
	ld l,Interaction.speedZ+1
	ld a,(hl)
	bit 7,a
	jr nz,+
	cp $03
	jr c,+
	ld (hl),$03
	dec l
	ld (hl),$00
+
	scf
	ret
@landed:
	call land
	call updateSheet
	scf
	ret

; var31, pour chaque direction de Link (haut, droite, bas, gauche)
@likeLink:
	.db $01 $03 $00 $02
; Sa pose en l'air (l'image, retournée) : bas, haut, gauche, droite
@poses:
	.db $00 $00, $01 $00, $03 $00, $03 $01

;;
; @param[out]	cflag	c : Link est debout, et il a la main (il ne tombe pas, il ne se noie pas)
linkIsBack:
	ld a,(w1Link.state)
	cp LINK_STATE_NORMAL
	jr nz,+
	ld a,(wLinkInAir)
	or a
	jr nz,+
	scf
	ret
+
	or a
	ret

;;
; Elle est au sol
land:
	ld h,d
	ld l,Interaction.visible
	set 7,(hl)
	xor a
	ld l,NAGE_AIR
	ldi (hl),a
	ld (hl),a
	ld l,Interaction.z
	ldi (hl),a
	ld (hl),a
	ld l,Interaction.speedZ
	ldi (hl),a
	ld (hl),a
	ld l,Interaction.var3c
	ld (hl),a
	ret

;;
; @param[out]	cflag	c : Link vient de sauter, et elle peut sauter aussi
; @param[out]	de	NAGE_AIR
linkJumped:
	ld e,NAGE_AIR
	ld a,(wLinkInAir)
	ld b,a
	and $0f
	ret z
	; (un saut : il monte ; pas une chute, ni la fin du saut d'avant)
	ld a,(w1Link.speedZ+1)
	bit 7,a
	ret z
	cp $ff
	ret nc
	; (sans pouvoir se diriger : un rebord seulement ; ni un lit, ni une graine de vent)
	bit 7,b
	jr z,canJump
	ld a,(w1Link.state)
	cp LINK_STATE_JUMPING_DOWN_LEDGE
	jr z,canJump
	or a
	ret

;;
; @param[out]	cflag	c : rien ne l'empêche de sauter
; @param[out]	de	NAGE_AIR
canJump:
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	ret nz
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wDisabledObjects)
	and DISABLE_LINK
	ret nz
	ld a,(wScrollMode)
	and $01
	ret z
	; (Link dans un wagon, ou sur un compagnon)
	ld a,(wLinkObjectIndex)
	rrca
	ccf
	ret nc
	; (un coup d'épée)
	ld e,Interaction.var30
	ld a,(de)
	ld e,NAGE_AIR
	cp EPEE_PAUSE
	ret

;;
; @param[out]	cflag	c : l'ennemi qu'elle vise est tout près
isFighting:
	ld e,Interaction.speed
	ld a,(de)
	or a
	ret z
	ld h,a
	ld l,Enemy.yh
	ld b,(hl)
	ld l,Enemy.xh
	ld c,(hl)
	call deltaTo
	ld l,NAGE_FIGHT
	jr isWithin

;;
; @param	bc	Un écart (y, x)
; @param[out]	cflag	nc si l'un des deux dépasse NAGE_FAR
isFar:
	ld l,NAGE_FAR
; @param	l	La limite
isWithin:
	ld a,b
	call abs
	cp l
	ret nc
	ld a,c
	call abs
	cp l
	ret

;;
; @param	bc	Un écart (y, x)
; @param[out]	cflag	c : moins de quatre pixels en tout
isClose:
	ld a,b
	call abs
	ld l,a
	ld a,c
	call abs
	add l
	cp 4
	ret

;;
; Où elle va : dans le dos de Link ; en l'air, dans l'eau, ou quand l'eau est dans son dos, si elle ne peut pas s'y tenir, à
; côté de lui, d'un côté ou de l'autre, sinon à sa place (à pied : dans son dos, elle attend au bord)
; @param[out]	bc	La place (y, x)
goal:
	ld a,(w1Link.direction)
	and $03
	ld e,a
	call @beside
	call isSwimming
	jr z,+
	ld l,<NAGE_AIR
	ld h,d
	bit 7,(hl)
	jr nz,+
	push bc
	ld a,b
	add $04			; (ses pieds)
	ld b,a
	call ground
	pop bc
	dec a
	ret nz
+
	ld a,(w1Link.direction)
	and $03
	ld e,a
	call @stand
	ret c
	inc e
	call @stand
	ret c
	inc e
	inc e
	call @stand
	ret c
	inc e			; (son dos)
	call isWalking
	jr z,@beside
	ld a,(w1Link.yh)
	ld b,a
	ld a,(w1Link.xh)
	ld c,a
	ret

; @param	e	Un côté de Link ; gardé
; @param[out]	bc	La case de ce côté
; @param[out]	cflag	c si elle peut s'y tenir
@stand:
	call @beside
	push bc
	ld a,b
	add $04			; (ses pieds)
	ld b,a
	call canStand
	pop bc
	ret

@beside:
	ld a,e
	and $03
	ld hl,@places
	rst_addDoubleIndex
	ld a,(w1Link.yh)
	add (hl)
	ld b,a
	inc hl
	ld a,(w1Link.xh)
	add (hl)
	ld c,a
	ret

@places:
	.db $10 $00, $00 $f0, $f0 $00, $00 $10	; le dos de Link quand il regarde en haut, à droite, en bas, à gauche

;;
; @param[out]	cflag	c si elle peut se poser là où elle est
canLand:
	call feet
;;
; @param	bc	Une position (ses pieds)
; @param[out]	cflag	c si elle peut s'y tenir : la terre, ou l'eau quand Link nage
canStand:
	call ground
	cp $01
	ret c
	jr z,linkSwims
	or a
	ret

;;
; @param[out]	cflag	c : Link nage (il ne se noie pas : elle ne va pas dans l'eau pour ça)
linkSwims:
	ld a,(w1Link.state)
	sub LINK_STATE_RESPAWNING
	ret z
	ld a,(wLinkSwimmingState)
	bit 6,a			; (la lave)
	ret nz
	and $0f
	ret z
	scf
	ret

;;
; @param[out]	zflag	z : elle est à pied, sur le sol ; e gardé
isWalking:
	ld h,d
	ld l,Interaction.subid
	ld a,(hl)
	cp $19
	ret nz
	ld l,<NAGE_AIR
	bit 7,(hl)
	ret

;;
; @param[out]	zflag	z : elle nage
; @param[out]	e	Interaction.subid
isSwimming:
	ld e,Interaction.subid
	ld a,(de)
	cp NAGE_SUBID
	ret

;;
; @param	bc	Une position (ses pieds) ; gardée
; @param[out]	a	0 : elle peut y marcher ; 1 : elle peut y nager ; 2 : ni l'un ni l'autre (un mur, un trou, la lave)
; @param[out]	e	gardé
ground:
	push de
	push bc
	; (sous l'eau et en vue de côté, on ne nage pas)
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL|TILESETFLAG_UNDERWATER
	jr nz,@dry
	call getTileAtPosition
	cp TILEINDEX_PUDDLE
	jr z,@solid
	ld hl,hazardCollisionTable
	call lookupCollisionTable
	pop bc
	push bc
	jr nc,@dry
	dec a
	jr nz,@no
	call checkTileCollisionAt_allowHoles
	ld a,$01
	jr nc,@end
	jr @no
@dry:
	call checkTileAtPositionIsWater
	jr c,@no
@solid:
	call checkTileCollisionAt_disallowHoles
	ld a,$00
	jr nc,@end
@no:
	ld a,$02
@end:
	pop bc
	pop de
	ret

;;
; Peut-elle avancer là ? (balladeEpee.step)
; @param	bc	La position à essayer (ses pieds) ; gardée, comme de
; @param[out]	cflag	c si elle ne peut pas y aller
walkable:
	push de
	ld e,NAGE_AIR
	ld a,(de)
	pop de
	bit 7,a
	jr nz,@air
	call ground
	cp $01
	ccf
	ret nc
	jr nz,@no
	; de l'eau : Link nage, ou elle y est déjà
	push de
	call isSwimming
	pop de
	ret z
	call linkSwims
	ccf
	ret
@no:
	scf
	ret
@air:
	and $20
	ret nz
	push bc
	push de
	call checkTileCollisionAt_allowHoles
	pop de
	pop bc
	ret

;;
; Peut-elle apparaître là ? (balladeFin.followPlace)
; @param	bc	Une place (y, x)
; @param[out]	b	$ff sinon
checkPlace:
	push bc
	ld a,b
	add $04
	ld b,a
	call canStand
	pop bc
	ret c
	ld b,$ff
	ret

;;
; Elle vient d'apparaître (balladeFin.followPlace). Sur Link, qui saute au-dessus d'un trou : elle est en l'air aussi
placed:
	ld a,(wLinkInAir)
	or a
	ret z
	call canLand
	ret c
	ld h,d
	ld l,NAGE_AIR
	ld (hl),$80
	inc l
	ld (hl),$00
	ld l,Interaction.zh
	ld (hl),NAGE_HOVER
	ret

;;
; Elle arrive dans une salle (balladeFin.follower), avant de charger ses images : dans l'eau, elle nage
startSheet:
	ld e,NAGE_AIR
	ld a,(de)
	or a
	ret nz
	call isInWater
	ret nz
	ld e,Interaction.subid
	ld a,NAGE_SUBID
	ld (de),a
	ret

; @param[out]	zflag	z : ses pieds sont dans l'eau
isInWater:
	call feet
	call ground
	dec a
	ret

; @param[out]	bc	Où sont ses pieds
feet:
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	add $04
	ld b,a
	ld l,Interaction.xh
	ld c,(hl)
	ret

;;
; Elle entre dans l'eau, ou elle en sort : l'autre feuille
updateSheet:
	call isInWater
	ld b,NAGE_SUBID
	jr z,+
	ld b,$19
+
	ld e,Interaction.subid
	ld a,(de)
	cp b
	ret z
	ld a,b
	ld (de),a

	; La place de l'ancienne en mémoire vidéo est libre, si personne d'autre ne s'en sert
	ld e,Interaction.oamTileIndexBase
	ld a,(de)
	and $e0
	ld b,a
	ld h,FIRST_DYNAMIC_INTERACTION_INDEX
@loop:
	ld a,h
	cp d
	jr z,@next
	ld l,Interaction.visible
	bit 7,(hl)
	jr z,@next
	ld l,Interaction.oamFlags
	bit 3,(hl)
	jr nz,@next
	inc l
	ld a,(hl)
	and $e0
	cp b
	jr z,@load
@next:
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,@loop
	ld a,b
	swap a
	ld hl,wLoadedObjectGfx+1
	rst_addAToHl
	ld (hl),$00
@load:
	call interactionInitGraphics
	ld h,d
	ld l,Interaction.var3e
	xor a
	ldi (hl),a
	ld (hl),a
	call isSwimming
	ret nz
	ld e,Interaction.zh
	xor a
	ld (de),a
	ld b,INTERAC_SPLASH
	call objectCreateInteractionWithSubid00
	jr swimPose

;;
; Elle nage vers sa place
; @param	bc	L'écart (y, x)
swimToward:
	call turnTo
	ld l,$10
	jr swimPose@phase

;;
; Elle nage sur place, tournée comme avant
swimPose:
	ld l,$20
@phase:
	ld a,(wFrameCounter)
	and l
	ld e,Interaction.var31
	ld a,(de)
	jr z,+
	add $04
+
	ld hl,@images
	rst_addAToHl
	ld c,(hl)
	; (vers la droite : l'image retournée)
	ld a,(de)
	ld b,$00
	cp $03
	jp nz,show
	inc b
	jp show

; bas, haut, gauche, droite ; puis la seconde image
@images:
	.db $00 $01 $02 $02
	.db $06 $07 $03 $03
