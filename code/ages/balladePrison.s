; ==================================================================================================
; BALLADE: la Tour Sans-Nuit, Link prisonnier.
;
; Link passe l'arche de la tour : Marine vole devant, une cage lui tombe dessus et l'emporte ; il court,
; le sol s'écroule. Il se réveille au cachot (5:a0, le sous-sol), sans rien : ses objets sont confisqués
; (PRISON_BACKUP). Il remonte la tour en récupérant ses affaires dans des coffres, d'étage en étage :
; le bouclier, puis les graines, ... et l'épée en dernier. Des gardes de partout (les Veilleurs,
; ENEMY_AMBI_GUARD, en fantômes de cauchemar) : vu, Link retourne au cachot ; un passage dans sa
; cellule le ramène à l'arrivée de l'étage où il a été pris. Au 5F, Marine, en mouette, est en cage
; dans la salle de Dark Link : elle l'encourage ; Dark Link battu, la cage s'ouvre, la 8e essence.
; Puis le combat en rythme (l'Insomnis, 6F), et Ganon : sans la Master Sword, Marine casse le
; quatrième mur (« Sauvegarder et Quitter » : on revient au début de la tour) et l'envoie chez le
; Zora (la Fosse de Bulle). Au retour, elle l'emporte tout droit au 6F ; l'escalier de l'entrée, lui, redescend au
; cachot, pour refaire les étages.
;
; GLOBALFLAG_BALLADE_ASSOMME : la chute a eu lieu (une seule fois).
; GLOBALFLAG_BALLADE_PRISON : Link prisonnier (objets confisqués, Marine en cage, gardes partout).
; ==================================================================================================

; Les objets confisqués : wInventoryB, wInventoryA et wInventoryStorage, dans les drapeaux des salles
; 5:d7-e8 (jamais visitées), donc dans la sauvegarde
.define PRISON_BACKUP		wGroup5RoomFlags+$d7
.define PRISON_SLOTS		2+INVENTORY_CAPACITY
; L'étage où Link a été pris (1-4 ; 0 : le sous-sol) : le passage du cachot l'y ramène (salle 5:a9,
; jamais visitée)
.define PRISON_CHECKPOINT	wGroup5RoomFlags+$a9

.define PRISON_CELL_ROOM	$a0
.define PRISON_CELL_POS		$22	; (2,2) : dans la cellule
.define PRISON_PASSAGE_Y	$18	; (1,1) : le téléporteur, au fond de la cellule
.define PRISON_PASSAGE_X	$18
.define PRISON_BAR_POS		$97	; (9,7) : sous l'arche de l'entrée, la herse
.define CAGE_POS		$27	; (2,7) : la cage de Marine, chez Dark Link

;;
; @param[out]	zflag	nz : Link est prisonnier
isPrisoner:
	ld a,GLOBALFLAG_BALLADE_PRISON
	jp checkGlobalFlag

;;
; Attendre la fin de l'arrivée dans la salle (une boîte de texte ouverte avant serait refusée)
; @param[out]	zflag	nz tant que la salle n'est pas prête
waitRoomReady:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	cpl
	and $01
	ret

;;
; Tous les objets de Link (B, A, la réserve) passent dans PRISON_BACKUP ; il n'a plus rien
confiscate:
	push de
	ld hl,wInventoryB
	ld de,PRISON_BACKUP
	ld b,PRISON_SLOTS
-
	ld a,(hl)
	ld (de),a
	xor a
	ldi (hl),a
	inc de
	dec b
	jr nz,-
	pop de
	ld a,$ff
	ld (wStatusBarNeedsRefresh),a
	ret

;;
; Rend les objets confisqués d'un groupe (itemGroup) : chacun à sa place d'avant (B, A ou sa case de
; la réserve), sinon dans la première case libre.
; @param	c	le groupe (1-6 ; 6 : tout ce qui reste)
restoreGroup:
	ld b,$00
@next:
	ld hl,PRISON_BACKUP
	ld a,b
	rst_addAToHl
	ld a,(hl)
	or a
	jr z,@skip
	ld a,c
	cp $06
	jr z,@give
	ld a,(hl)
	call itemGroup
	ld a,c
	cp e
	jr nz,@skip
@give:
	ld e,(hl)
	ld (hl),$00
	ld hl,wInventoryB
	ld a,b
	rst_addAToHl
	ld a,(hl)
	or a
	jr z,@put
	ld hl,wInventoryStorage
-
	ld a,(hl)
	or a
	jr z,@put
	inc l
	ld a,l
	cp <(wInventoryStorage+INVENTORY_CAPACITY)
	jr c,-
	jr @skip
@put:
	ld (hl),e
@skip:
	inc b
	ld a,b
	cp PRISON_SLOTS
	jr c,@next
	ld a,$ff
	ld (wStatusBarNeedsRefresh),a
	ret

;;
; @param	a	un objet (ITEM_*)
; @param[out]	e	son groupe : le coffre qui le rend (5 : tout le reste, sauf les épées)
itemGroup:
	push hl
	ld hl,@groups
	ld e,a
-
	ldi a,(hl)
	or a
	jr z,@default
	cp e
	ldi a,(hl)
	jr nz,-
	ld e,a
	pop hl
	ret
@default:
	ld e,$05
	pop hl
	ret

@groups:
	.db ITEM_SHIELD,		$01
	.db ITEM_SEED_SATCHEL,		$02
	.db ITEM_SHOOTER,		$02
	.db ITEM_BOOMERANG,		$03
	.db ITEM_BOMB,			$03
	.db ITEM_FEATHER,		$03	; (la lave du 2F se saute : 5:c3)
	.db ITEM_CANE_OF_SOMARIA,	$04
	.db ITEM_SWITCH_HOOK,		$04
	.db ITEM_BRACELET,		$04
	.db ITEM_SHOVEL,		$04
	.db ITEM_HARP,			$04
	.db ITEM_SWORD,			$06
	.db ITEM_BIGGORON_SWORD,	$06
	.db $00

;;
; Le point de retour (mort, Sauvegarder et Quitter) : hl = groupe, salle, direction, y, x
setRespawn:
	ld de,wDeathRespawnBuffer
	ldi a,(hl)
	ld (de),a
	inc de
	ldi a,(hl)
	ld (de),a
	inc de
	xor a
	ld (de),a		; stateModifier
	inc de
	ldi a,(hl)
	ld (de),a
	inc de
	ldi a,(hl)
	ld (de),a
	inc de
	ld a,(hl)
	ld (de),a
	ret

; Au cachot
respawnCell:
	.db $05, PRISON_CELL_ROOM, DIR_DOWN, $28, $28
; L'entrée de la tour, sous l'arche
respawnEntrance:
	.db $05, $c0, DIR_UP, $98, $78

setRespawnCell:
	push de
	ld hl,respawnCell
	call setRespawn
	pop de
	ret

setRespawnEntrance:
	push de
	ld hl,respawnEntrance
	call setRespawn
	pop de
	ret

;;
; Link (LINK_STATE_08) tombe à terre : son animation, une seule fois, quand il est bien dans cet
; état (linkState08 l'applique puis efface wcc50)
setCollapsed:
	ld e,Interaction.var3f
	ld a,(de)
	or a
	ret nz
	ld a,(w1Link.state)
	cp LINK_STATE_08
	ret nz
	ld a,(w1Link.substate)
	dec a
	ret nz
	inc a
	ld (de),a
	ld a,LINK_ANIM_MODE_COLLAPSED
	ld (wcc50),a
	ret

;;
; Fondu vers une salle de la tour
; @param	b	la salle
; @param	c	la position
; @param	a	wWarpTransition2 ($01 d'un coup, $03 en fondu)
warpInTower:
	ld (wWarpTransition2),a
	ld a,$85
	ld (wWarpDestGroup),a
	ld a,b
	ld (wWarpDestRoom),a
	ld a,c
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ret


; ==================================================================================================
; L'entrée de la tour (INTERAC_BALLADE_OBJECT $62, 5:c0), la première fois, quelques pas après l'arche :
; Marine sort de la tunique et vole voir là-haut ; une cage lui tombe dessus, puis l'emporte ; Link court, le sol
; se fissure et s'écroule sous lui ; écran blanc, ses objets confisqués ; il se réveille au cachot, juste en
; dessous (prisonCell).
; Ensuite (entranceTiles, au chargement de la salle) : le trou reste ; prisonnier, la herse est baissée sous l'arche ;
; Marine libre, un escalier au milieu (5,7) redescend au cachot : refaire les étages. L'Insomnis battu (drapeau $80 de
; 5:cc) et la Master Sword en main, Marine emporte Link au 6F (lift).
; var30, var31 : Marine (takenMarine) et la cage (cage), l'octet fort de leur adresse
; ==================================================================================================
.define KIDNAP_CAGE_Y	$20	; la cage, au-dessus du trou
.define KIDNAP_X	$78
.define KIDNAP_STOP_Y	$48	; Link s'arrête : la dernière ligne du trou
.define KIDNAP_ROW_Y	$58	; la rangée sans statue, sous le trou
.define KIDNAP_LEFT_X	$68	; les trois colonnes du trou
.define KIDNAP_RIGHT_X	$88

kidnap:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @walkIn
	.dw @out
	.dw @leaves
	.dw @flies
	.dw @cageFalls
	.dw @caged
	.dw @cries
	.dw @surprise
	.dw @runs
	.dw @cracks
	.dw @falls
	.dw @gone

@init:
	call waitRoomReady
	ret nz
	ld a,GLOBALFLAG_BALLADE_ASSOMME
	call checkGlobalFlag
	jr nz,@team
	; (la première fois : Link arrive par l'arche)
	ld a,(w1Link.yh)
	cp $80
	jp c,interactionDelete
	jp interactionIncState

; Link a bien fait « Sauvegarder et Quitter » devant Ganon (balladeObjects.ganonEscape) : Marine le félicite, une fois
; avec la Master Sword, elle l'emporte en haut (lift)
@team:
	call interactionDelete
	ld a,(wSwordLevel)
	cp $03
	jr nc,@lift
	ld a,(wGroup5RoomFlags+$c7)
	and $20
	ret z
	ld hl,wBalladeTreeArrival
	ld bc,TX_5cf2		; (Ganon l'a battu, et il a choisi « Continuer »)
	bit 6,(hl)
	res 6,(hl)
	jr nz,+
	ld bc,TX_5cdd
	bit 7,(hl)
	ret nz
+
	push bc
	ld a,GLOBALFLAG_BALLADE_EQUIPE
	call checkGlobalFlag
	pop bc
	ret nz
	push bc
	ld a,GLOBALFLAG_BALLADE_EQUIPE
	call setGlobalFlag
	ld a,SND_BALLADE_GULL
	call playSound
	pop bc
	jp showText

; (l'Insomnis battu, pas encore Ganon, Marine libre ; Link arrive par l'arche)
@lift:
	call isPrisoner
	ret nz
	ld a,(wGroup5RoomFlags+$cc)
	and $80
	ret z
	ld a,(wGroup5RoomFlags+$c7)
	and $80
	ret nz
	ld a,(w1Link.yh)
	cp $80
	ret c
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_MARINE
	inc l
	ld (hl),$0d
	ret

; Quelques pas dans la tour (et Marine a fini de parler) : elle sort de la tunique
@walkIn:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(w1Link.yh)
	cp $70
	ret nc
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,DIR_UP
	ld (w1Link.direction),a
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_MARINE
	inc l
	ld (hl),$0b
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	sub $0c
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ld e,Interaction.var30
	ld a,h
	ld (de),a
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),40
	ret

@out:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_5cdb
	jp showText

@leaves:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	call getMarine
	ld l,Interaction.speed
	ld (hl),SPEED_180
	ld a,SND_BALLADE_GULL
	jp playSound

; Elle monte (la caméra la suit) ; la cage lui tombe dessus
@flies:
	call getMarine
	ld l,Interaction.xh
	ld a,(hl)
	cp KIDNAP_X
	jr z,++
	jr c,+
	dec (hl)
	dec (hl)
+
	inc (hl)
++
	ld l,Interaction.yh
	ld a,(hl)
	cp KIDNAP_CAGE_Y+1
	ret nc
	ld (hl),KIDNAP_CAGE_Y
	ld l,Interaction.speed
	ld (hl),$00
	ld l,Interaction.xh
	ld (hl),KIDNAP_X
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$09
	ld l,Interaction.yh
	ld (hl),KIDNAP_CAGE_Y
	ld l,Interaction.xh
	ld (hl),KIDNAP_X
	ld l,Interaction.zh
	ld (hl),-$50
	ld e,Interaction.var31
	ld a,h
	ld (de),a
	ld a,SND_FALLINHOLE
	call playSound
	jp interactionIncState

@cageFalls:
	call getCage
	ld l,Interaction.state
	ld a,(hl)
	cp $02
	ret c
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),45
	ld a,SND_BALLADE_GULL
	jp playSound

@caged:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld a,SND_BALLADE_GULL
	call playSound
	ld bc,TX_5c35
	jp showText

; La cage remonte avec elle ; « ! » au-dessus de Link
@cries:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),40
	call getCage
	ld l,Interaction.state
	ld (hl),$03
	call setCameraFocusedObjectToLink
	call copyLinkPosition
	ld a,40
	ld bc,$f000
	jp objectCreateExclamationMark

@surprise:
	call liftMarine
	call interactionDecCounter1
	ret nz
	call interactionIncState
	; Link court vers elle
	ld a,DISABLE_ENEMIES|DISABLE_ITEMS|DISABLE_COMPANION
	ld (wDisabledObjects),a
	ld a,LINK_STATE_FORCE_MOVEMENT
	ld (wLinkForceState),a
	ld a,$60
	ld (wLinkStateParameter),a
	ld hl,w1Link.direction
	ld (hl),DIR_UP
	inc l
	ld (hl),ANGLE_UP
	ret

; (un pixel de plus par image : il court). S'il n'est pas en face du trou : d'abord la rangée sans statue, puis de
; côté jusqu'au trou, puis tout droit
@runs:
	call liftMarine
	ld hl,w1Link.xh
	ld a,(hl)
	sub KIDNAP_LEFT_X
	cp KIDNAP_RIGHT_X-KIDNAP_LEFT_X+1
	jr c,@runUp
	ld l,<w1Link.yh
	ld a,(hl)
	cp KIDNAP_ROW_Y+1
	jr nc,@runUp
	ld l,<w1Link.xh
	ld a,(hl)
	cp KIDNAP_X
	ld bc,(DIR_RIGHT<<8)|ANGLE_RIGHT
	ld a,$01
	jr c,+
	ld bc,(DIR_LEFT<<8)|ANGLE_LEFT
	ld a,-1
+
	jr @run

@runUp:
	ld bc,(DIR_UP<<8)|ANGLE_UP
	ld l,<w1Link.yh
	ld a,(hl)
	cp KIDNAP_STOP_Y+2
	jr c,@overPit
	ld a,-1

; @param	a	Le pixel de plus
; @param	b,c	La direction, l'angle
; @param	hl	w1Link.yh ou w1Link.xh
@run:
	ld e,a
	ld a,(wFrameCounter)
	and $01
	jr nz,+
	ld a,(hl)
	add e
	ld (hl),a
+
	ld l,<w1Link.direction
	ld (hl),b
	inc l
	ld (hl),c ; [angle]
	; (sa course dure tant qu'il n'y est pas)
	ld l,<w1Link.counter1
	ld (hl),$10
	ret

@overPit:
	ld (hl),KIDNAP_STOP_Y
	; (LINK_STATE_FORCE_MOVEMENT ne regarde pas wLinkForceState)
	ld l,<w1Link.state
	ld (hl),LINK_STATE_08
	inc l
	xor a
	ld (hl),a ; [substate]
	ld (wcc50),a
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),50
	; Le sol se fissure
	ld a,50
	call setScreenShakeCounter
	ld a,SND_RUMBLE2
	call playSound
	ld hl,pitTiles
-
	ldi a,(hl)
	or a
	ret z
	ld c,a
	inc hl
	push hl
	ld a,TILEINDEX_CRACKED_FLOOR
	call setTile
	pop hl
	jr -

; Le sol s'écroule, Link tombe
@cracks:
	call liftMarine
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld hl,pitTiles
-
	ldi a,(hl)
	or a
	jr z,+
	ld c,a
	ldi a,(hl)
	push hl
	call breakCrackedFloor
	pop hl
	jr -
+
	ld hl,w1Link.xh
	ld a,(hl)
	and $f0
	add $08
	ld (hl),a
	ld a,LINK_ANIM_MODE_FALLINHOLE
	ld (wcc50),a
	ld a,SND_LINK_FALL
	jp playSound

; (LINK_STATE_08 ne fait pas avancer l'animation de Link)
@falls:
	call liftMarine
	ld a,(wcc50)
	or a
	ret nz
	push de
	ld d,>w1Link
	call specialObjectAnimate
	pop de
	ld a,(w1Link.animParameter)
	rlca
	ret nc
	ld hl,w1Link.visible
	res 7,(hl)
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),30
	ld a,SND_BALLADE_GULL
	jp playSound

@gone:
	call liftMarine
	call interactionDecCounter1
	ret nz
	; Le choc : l'écran devient blanc, puis le cachot
	call confiscate
	ld a,GLOBALFLAG_BALLADE_ASSOMME
	call setGlobalFlag
	ld a,GLOBALFLAG_BALLADE_PRISON
	call setGlobalFlag
	xor a
	ld (PRISON_CHECKPOINT),a
	call setRespawnCell
	ld a,SND_STRIKE
	call playSound
	ldbc PRISON_CELL_ROOM, PRISON_CELL_POS
	ld a,$03
	call warpInTower
	jp interactionDelete

; Le trou de l'entrée : la case, sa brique (tools/make_gouffre.py)
pitTiles:
	.db $36 $f5
	.db $37 $f5
	.db $38 $f5
	.db $46 $f6
	.db $47 $f4
	.db $48 $f7
	.db $00

;;
; @param[out]	h	Marine
getMarine:
	ld e,Interaction.var30
	ld a,(de)
	ld h,a
	ret

;;
; @param[out]	h	la cage
getCage:
	ld e,Interaction.var31
	ld a,(de)
	ld h,a
	ret

;;
; Marine monte avec la cage (tant qu'elle est là)
liftMarine:
	call getCage
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	ld l,Interaction.zh
	ld b,(hl)
	call getMarine
	jr z,+
	ld l,Interaction.zh
	ld (hl),b
	ret
+
	ld l,Interaction.visible
	res 7,(hl)
	ret

copyLinkPosition:
	ld h,d
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ret

;;
; INTERAC_MARINE $0b : Marine en mouette, menée par kidnap (sa vitesse, sa hauteur) ; la caméra la suit
takenMarine:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call interactionIncState
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	ld a,$03		; en vol
	call interactionSetAnimation
	call setCameraFocusedObject
	ld a,SND_BALLADE_GULL
	call playSound
	call cagedMarine@puff
	jp objectSetVisible82
+
	call interactionAnimate
	jp objectApplySpeed

;;
; INTERAC_MARINE $0d : au retour avec la Master Sword, Marine sort de la tunique et emporte Link au 6F, à côté de
; Ganon. La première fois, d'office ; ensuite, elle demande.
; var30 = 1 : elle a demandé
.define LIFT_POS	$52	; 5:cc, devant la porte de l'ouest

lift:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @out
	.dw @answer
	.dw @grab
	.dw @rise

@init:
	call interactionIncState
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	call copyLinkPosition
	ld l,Interaction.zh
	ld (hl),-$18
	ld l,Interaction.counter1
	ld (hl),40
	ld a,$03		; en vol
	call interactionSetAnimation
	call cagedMarine@puff
	ld a,SND_BALLADE_GULL
	call playSound
	jp objectSetVisible80

@out:
	call interactionAnimate
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld a,GLOBALFLAG_BALLADE_ENVOL
	call checkGlobalFlag
	ld bc,TX_5ce9
	jr z,+
	ld e,Interaction.var30
	ld a,$01
	ld (de),a
	jp showText
+
	ld a,GLOBALFLAG_BALLADE_ENVOL
	call setGlobalFlag
	ld bc,TX_5ce8
	jp showText

@answer:
	call interactionAnimate
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var30
	ld a,(de)
	or a
	jr z,+
	ld a,(wSelectedTextOption)
	or a
	jr z,+
	; Non : elle retourne dans la tunique
	xor a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	call cagedMarine@puff
	jp interactionDelete
+
	; Link lève les bras (LINK_STATE_08)
	ld a,DISABLE_ENEMIES|DISABLE_ITEMS|DISABLE_COMPANION
	ld (wDisabledObjects),a
	xor a
	ld (wcc50),a
	ld a,LINK_STATE_08
	ld (wLinkForceState),a
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),30
	ret

@grab:
	call interactionAnimate
	call interactionDecCounter1
	jr z,+
	ld a,(hl)
	cp 20
	ret nz
	ld a,LINK_ANIM_MODE_GETITEM2HAND
	ld (wcc50),a
	ld l,Interaction.zh
	ld (hl),-$12
	ret
+
	call interactionIncState
	ld a,SND_BALLADE_GULL
	jp playSound

; Ils s'envolent, de plus en plus vite
@rise:
	call interactionAnimate
	ld h,d
	ld l,Interaction.counter1
	ld a,(hl)
	inc (hl)
	swap a
	and $03
	inc a
	ld b,a
	ld hl,w1Link.zh
	ld a,(hl)
	sub b
	ld (hl),a
	ld c,a
	ld h,d
	ld l,Interaction.zh
	sub $12
	ld (hl),a
	ld a,c
	cp -$68
	ret nc
	ldbc $cc, LIFT_POS
	ld a,$03
	call warpInTower
	; (le menu, avant de disparaître : sans lui, rien ne blesse Link non plus, et Ganon ne meurt pas)
	xor a
	ld (wMenuDisabled),a
	jp interactionDelete

;;
; INTERAC_MARINE $0e (5:cc) : Link revient avec la Master Sword ; que faisait Ganon, pendant ce temps ? Quatre réponses,
; la dernière est la bonne : il est couvert de boue (ganonMud)
ganonTalk:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@answer
	call waitRoomReady
	ret nz
	ld a,(wSwordLevel)
	cp $03
	jp c,interactionDelete
	ld a,(wGroup5RoomFlags+$cc)
	and $80
	jp z,interactionDelete
	ld a,(wGroup5RoomFlags+$c7)
	and $a0
	cp $20
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_ATTENTE
	call checkGlobalFlag
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_ATTENTE
	call setGlobalFlag
	ld a,GLOBALFLAG_BALLADE_BOUE
	call setGlobalFlag
	call interactionIncState
	ld a,SND_BALLADE_GULL
	call playSound
	ld bc,TX_5cea
	jp showText

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	cp $03
	ld a,GLOBALFLAG_BALLADE_PORC
	call z,setGlobalFlag
	ld bc,TX_5cee
	call showText
	jp interactionDelete

;;
; Ganon apparaît (ganon.s, état 6), couvert de boue : il se secoue, Marine rigole, il se secoue encore : le voilà propre.
; var3c : l'étape ; var3d : le temps qui reste
; @param	d	Ganon
; @param[out]	b	0 : la scène est finie (ou il n'y en a pas)
ganonMud:
	ld e,Enemy.var3c
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @shake
	.dw @shakeAgain
	.dw @done

@init:
	ld a,GLOBALFLAG_BALLADE_BOUE
	call checkGlobalFlag
	ld h,d
	ld l,Enemy.var3c
	jr z,@over
	inc (hl)
	inc l
	ld (hl),130
	ld b,$01
	ret

; @param	a	sa palette
@setPalette:
	ld l,Enemy.oamFlagsBackup
	ldi (hl),a
	ld (hl),a
	ld b,$01
	ret

@over:
	ld (hl),$03
@done:
	ld b,$00
	ret

@shake:
	call @wiggle
	ret nz
	; « Perdu ! » ou « Comment tu savais ?! »
	ld l,Enemy.var3c
	inc (hl)
	inc l
	ld (hl),70
	ld a,SND_BALLADE_GULL
	call playSound
	ld a,GLOBALFLAG_BALLADE_PORC
	call checkGlobalFlag
	ld bc,TX_5ceb
	jr z,+
	ld c,<TX_5cec
+
	call showText
	ld b,$01
	ret

@shakeAgain:
	ld a,(wTextIsActive)
	or a
	ld b,$01
	ret nz
	call @wiggle
	ret nz
	ld l,Enemy.var3c
	inc (hl)
	ld a,$01
	call @setPalette
	ld a,PALH_8b
	call loadPaletteHeader
	ld a,120
	ld (wScreenShakeCounterY),a
	ld a,SND_BOSS_DEAD
	call playSound
	jr @done

; Il se secoue : la boue vole
; @param[out]	b	$01
; @param[out]	zflag	z : c'est fini
@wiggle:
	call enemyAnimate
	ld h,d
	ld l,Enemy.var3d
	dec (hl)
	jr nz,+
	ld l,Enemy.xh
	ld (hl),$78
	ld b,$01
	xor a
	ret
+
	ld a,(hl)
	ld b,a
	and $02
	add $77
	ld l,Enemy.xh
	ld (hl),a
	ld a,b
	and $0f
	ld a,SND_DIG
	call z,playSound
	ld a,b
	and $03
	jr nz,++
	call getFreeInteractionSlot
	jr nz,++
	ld (hl),INTERAC_SHOVELDEBRIS
	push hl
	call getRandomNumber
	pop hl
	ld c,a
	and $1f
	ld l,Interaction.angle
	ld (hl),a
	add a
	sub $20
	ld l,Interaction.xh
	add $78
	ld (hl),a
	ld a,c
	swap a
	and $1f
	add $38
	ld l,Interaction.yh
	ld (hl),a
++
	ld b,$01
	ld a,b
	or a
	ret

;;
; Ganon sort du feu (ganon.s, état 4), couvert de boue ou non
ganonDirty:
	ld a,GLOBALFLAG_BALLADE_BOUE
	call checkGlobalFlag
	ret z
	ld h,d
	ld a,$06		; (sa palette : PALH_BALLADE_BOUE)
	jp ganonMud@setPalette

;;
; Son texte lu (ganon.s, état 7) : « ALLEZ, GO! »
; @param[out]	b	0 : le combat commence
ganonGo:
	ld b,$00
	ld a,GLOBALFLAG_BALLADE_BOUE
	call checkGlobalFlag
	ret z
	ld a,GLOBALFLAG_BALLADE_BOUE
	call unsetGlobalFlag
	ld a,SND_BALLADE_GULL
	call playSound
	ld bc,TX_5ced
	call showText
	ld b,$01
	ret

;;
; INTERAC_BALLADE_CREUSE $09 : la cage (art/cage.txt).
; État 1 : elle tombe ; 2 : posée ; 3 : elle remonte jusqu'au plafond et disparaît
; var03 = 1 : déjà posée, et on ne la traverse pas (la salle de Dark Link)
cage:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @fall
	.dw @still
	.dw @rise

@init:
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	call interactionIncState
	ld e,Interaction.var03
	ld a,(de)
	or a
	jr z,+
	ld (hl),$02
	ld a,$0f
	call setCageCollisions
+
	jp objectSetVisible80

@fall:
	ld c,$30
	call objectUpdateSpeedZ_paramC
	ret nz
	call interactionIncState
	ld a,SND_DOORCLOSE
	call playSound
	ld a,20
	jp setScreenShakeCounter

@still:
	ret

@rise:
	ld h,d
	ld l,Interaction.zh
	dec (hl)
	ld a,(hl)
	and $0f
	ld a,SND_CLINK
	call z,playSound
	ld h,d
	ld l,Interaction.zh
	ld a,(hl)
	cp -$48
	ret nc
	jp interactionDelete

;;
; Les cases sous la cage de la salle de Dark Link : 32 x 32, son milieu au milieu d'une case (wRoomCollisions, un bit
; par quart de case)
; @param	a	$0f : pleines ; $00 : libres
setCageCollisions:
	ld b,a
	ld hl,@cells
-
	ldi a,(hl)
	or a
	ret z
	ld c,a
	ldi a,(hl)
	and b
	push hl
	ld h,>wRoomCollisions
	ld l,c
	ld (hl),a
	pop hl
	jr -

@cells:
	.db CAGE_POS-$11 $01
	.db CAGE_POS-$10 $03
	.db CAGE_POS-$0f $02
	.db CAGE_POS-$01 $05
	.db CAGE_POS     $0f
	.db CAGE_POS+$01 $0a
	.db CAGE_POS+$0f $04
	.db CAGE_POS+$10 $0c
	.db CAGE_POS+$11 $08
	.db $00

;;
; La salle se charge (roomSpecificTileChanges.s) : le trou de l'entrée, la herse, l'escalier du cachot
entranceTiles:
	ld a,GLOBALFLAG_BALLADE_ASSOMME
	call checkGlobalFlag
	ret z
	ld hl,pitTiles
	ld d,>wRoomLayout
-
	ldi a,(hl)
	or a
	jr z,+
	ld e,a
	ldi a,(hl)
	ld (de),a
	jr -
+
	call isPrisoner
	jr z,+
	ld a,$1d		; (un bloc fixe)
	ld (wRoomLayout+PRISON_BAR_POS),a
	ret
+
	ld a,$45
	ld (wRoomLayout+$57),a
	ret

;;
; Link est tombé dans un trou de la tour (balladeMarine.fellInHole) : du 4F, il se retrouve au 3F ; de l'entrée, au
; sous-sol. Rien à faire ailleurs (wWarpTransition2 reste à 0).
fallThrough:
	ld a,(wActiveGroup)
	cp $05
	ret nz
	ld a,(wActiveRoom)
	ld b,a
	ld hl,@rooms
-
	ldi a,(hl)
	or a
	ret z
	cp b
	jr z,+
	inc hl
	inc hl
	jr -
+
	ldi a,(hl)
	ld b,a
	ld c,(hl)
	ld a,$03
	call warpInTower
	ld a,TRANSITION_DEST_FALL
	ld (wWarpTransition),a
	ret

; la salle, celle du dessous, la case (au 3F : à l'abri des gardes, à côté de l'escalier qui remonte)
@rooms:
	.db $c0, $a1, $47
	.db $c8, $a5, $37
	.db $c9, $a5, $77
	.db $ca, $a5, $77
	.db $00


; ==================================================================================================
; Le cachot (INTERAC_BALLADE_OBJECT $63, 5:a0) : Link s'y réveille (au premier réveil, l'écran se
; rallume : il était noir) ; dans sa cellule, un bloc se pousse (la sortie). Le téléporteur du fond
; (INTERAC_MINIBOSS_PORTAL $02) le ramène à l'étage où il a été pris (PRISON_CHECKPOINT).
; ==================================================================================================
prisonCell:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @lie
	.dw @wake
	.dw @up

@init:
	call isPrisoner
	jp z,interactionDelete
	jp interactionIncState

; Link arrivé (son état normal : avant, il ne prendrait pas l'état forcé) ; dans sa cellule, il est
; couché un moment (caché jusque-là : on ne le voit pas debout)
@lie:
	ld b,$00
	ld a,(w1Link.yh)
	cp $40
	jr nc,+
	ld a,(w1Link.xh)
	cp $40
	jr nc,+
	inc b
	ld hl,w1Link.visible
	res 7,(hl)
+
	ld a,(w1Link.state)
	cp LINK_STATE_NORMAL
	ret nz
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),1
	bit 0,b
	ret z
	ld (hl),75
	ld a,DISABLE_ENEMIES|DISABLE_ITEMS|DISABLE_COMPANION	; (pas Link : il doit tomber, LINK_STATE_08)
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,LINK_STATE_08
	ld (wLinkForceState),a
	ret

@wake:
	ld e,Interaction.var3f
	ld a,(de)
	or a
	ld hl,w1Link.visible
	res 7,(hl)
	jr z,+
	set 7,(hl)
+
	call setCollapsed
	call interactionDecCounter1
	ret nz
	ld hl,w1Link.visible
	set 7,(hl)
	jp interactionIncState

; Debout (quand la salle est prête : sinon le texte serait refusé)
@up:
	call waitRoomReady
	ret nz
	call interactionDelete
	xor a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,LINK_STATE_NORMAL
	ld (wLinkForceState),a
	ld a,(PRISON_CHECKPOINT)
	or a
	jr z,+
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_MINIBOSS_PORTAL
	inc l
	ld (hl),$02
	ld l,Interaction.yh
	ld (hl),PRISON_PASSAGE_Y
	ld l,Interaction.xh
	ld (hl),PRISON_PASSAGE_X
+
	; Le premier réveil : Link comprend (une fois)
	ld hl,wGroup5RoomFlags+PRISON_CELL_ROOM
	bit 6,(hl)
	ret nz
	set 6,(hl)
	ld bc,TX_5c36
	jp showText

;;
; Le téléporteur de la cellule (minibossPortal.s) : l'arrivée de l'étage où Link a été pris
leaveCell:
	ld a,(PRISON_CHECKPOINT)
	dec a
	add a
	ld hl,@arrivals
	rst_addAToHl
	ldi a,(hl)
	ld b,a
	ld c,(hl)
	ld a,$03
	jp warpInTower

@arrivals:
	.db $c0, $27	; 1F : l'entrée, en haut (là où arrive l'escalier du sous-sol)
	.db $c2, $87	; 2F
	.db $c5, $87	; 3F
	.db $c8, $87	; 4F

;;
; Un garde a vu Link (ambiGuard.s, donjon 8 ; la téléportation est déjà prête) : prisonnier, il
; retourne au cachot ; l'étage est retenu pour le passage
caught:
	call isPrisoner
	ret z
	ld a,(wActiveRoom)
	ld b,a
	ld hl,@floors
-
	ldi a,(hl)
	or a
	jr z,+
	cp b
	ldi a,(hl)
	jr nz,-
	ld (PRISON_CHECKPOINT),a
+
	ldbc PRISON_CELL_ROOM, PRISON_CELL_POS
	ld a,$03
	call warpInTower
	jp setRespawnCell

@floors:
	.db $c0,1, $c1,1
	.db $c2,2, $c3,2, $a2,2
	.db $c5,3, $c6,3, $a5,3
	.db $c8,4, $c9,4, $ca,4
	.db $00


; ==================================================================================================
; Un coffre des objets confisqués (INTERAC_BALLADE_OBJECT $64, sur le coffre ; sa salle dit le groupe :
; @rooms). Le coffre est un vrai coffre vide (chestData.s : rien dedans) ; ouvert (ROOMFLAG_ITEM), il
; rend son groupe d'objets ; dans les salles du bout d'un étage, l'escalier apparaît alors.
; var30 : le groupe ; var31 : la position de l'escalier (0 : aucun)
; ==================================================================================================
prisonChest:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @watch
	.dw @text

@init:
	call waitRoomReady
	ret nz
	ld a,(wActiveRoom)
	ld b,a
	ld hl,@rooms
-
	ldi a,(hl)
	cp $ff
	jp z,interactionDelete
	cp b
	jr z,+
	inc hl
	inc hl
	jr -
+
	ld e,Interaction.var30
	ldi a,(hl)
	ld (de),a
	inc e
	ld a,(hl)
	ld (de),a
	call interactionIncState
	; Déjà ouvert : ses objets sont déjà rendus (sans rien dire), l'escalier est là
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	ret z
	call @restore
	jr @stairs

@watch:
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	ret z
	call interactionIncState
	call @restore
	ld a,SND_GETITEM
	call playSound
	ld e,Interaction.var30
	ld a,(de)
	dec a
	add <TX_5c38
	ld c,a
	ld b,>TX_5c38
	jp showText

@text:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var31
	ld a,(de)
	or a
	jp z,interactionDelete
	ld a,SND_SOLVEPUZZLE
	call playSound
@stairs:
	ld e,Interaction.var31
	ld a,(de)
	or a
	jp z,interactionDelete
	ld c,a
	ld a,$45
	call setTile
	jp interactionDelete

@restore:
	ld e,Interaction.var30
	ld a,(de)
	ld c,a
	jp restoreGroup

; salle, groupe, l'escalier qui apparaît (0 : aucun)
@rooms:
	.db $a1, $01, $8b	; B1 : le bouclier
	.db $c0, $02, $00	; 1F : les graines (la Lune qui tombe, à côté, a l'escalier)
	.db $c2, $03, $00	; 2F : le Boomerang-Toupie, les bombes, la Cape de Roc
	.db $a2, $04, $8b	; 2F : la Canne, le Grappin, le Bracelet, la Pelle, la Lanterne
	.db $a5, $05, $83	; 3F : la Clochette d'Aube, le reste
	.db $ca, $06, $87	; 4F : l'épée
	.db $ff


; ==================================================================================================
; Marine en cage (INTERAC_MARINE $0a, 5:c4, la salle de Dark Link au 5F) : en mouette, dans la cage
; qui l'a emportée (cage) ; elle explique à Link comment le battre (TX_5c3e, TX_5c41, puis TX_5c42), crie de temps en temps
; pendant le combat.
; Dark Link battu (drapeau $80 de la salle) : la cage remonte, Marine est libre (TX_5c3f), le point
; de retour redevient l'entrée de la tour ; elle vole jusqu'à lui et rentre dans sa tunique (un nuage, son
; cri) ; puis la 8e essence apparaît (INTERAC_ESSENCE ; essence.s ne
; fait pas sortir de la tour : essenceDone).
; ==================================================================================================
.define CAGED_HINT	9	; cris (3 secondes chacun)

cagedMarine:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @hello
	.dw @fight
	.dw @beaten
	.dw @free
	.dw @fly
	.dw @inTunic
	.dw @essence

@init:
	call getThisRoomFlags
	and $80
	jr z,+
	; libre depuis longtemps : plus de cage ; l'essence attend encore si Link est monté sans la prendre
	call spawnEssence
	jp interactionDelete
+
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	call objectSetVisible82
	call interactionIncState
	; sa cage
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld (hl),$09
	inc l
	inc (hl)
	ld e,Interaction.relatedObj2+1
	ld a,h
	ld (de),a
	jp objectCopyPosition

@hello:
	call interactionAnimate
	call waitRoomReady
	ret nz
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),180
	ld a,SND_BALLADE_GULL
	call playSound
	; Seul le contre parfait blesse Dark Link : elle le dit (autrement, si Bulle ne l'a pas encore appris à Link)
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call checkGlobalFlag
	ld bc,TX_5c3e
	jp nz,showText
	ld bc,TX_5c41
	jp showText

@fight:
	call interactionAnimate
	; (une boîte de texte change la palette de Dark Link)
	ld a,(wTextIsActive)
	or a
	ld a,PALH_DARK_LINK
	call nz,loadPaletteHeader
	call getThisRoomFlags
	and $80
	jr nz,@won
	; un cri d'encouragement toutes les 3 secondes
	call interactionDecCounter1
	ret nz
	ld (hl),180
	; au bout de CAGED_HINT cris, si Dark Link n'a encore rien senti, elle le redit
	ld l,Interaction.var30
	inc (hl)
	ld a,(hl)
	cp CAGED_HINT
	jr nz,+
	ld hl,FIRST_ENEMY_INDEX<<8|Enemy.id
-
	ld a,(hl)
	cp ENEMY_LINK_MIMIC
	jr z,@@found
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	jr +
@@found:
	ld l,Enemy.health
	ld a,(hl)
	cp DARKLINK_HEALTH
	ld bc,TX_5c42
	jp z,showText
+
	ld a,SND_BALLADE_GULL
	jp playSound
@won:
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),60
	ret

@beaten:
	call interactionAnimate
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionDecCounter1
	ret nz
	call interactionIncState
	; la cage remonte
	ld e,Interaction.relatedObj2+1
	ld a,(de)
	or a
	jr z,+
	ld h,a
	ld l,Interaction.state
	ld (hl),$03
	xor a
	call setCageCollisions
+
	ld a,SND_DOORCLOSE
	call playSound
	ld a,GLOBALFLAG_BALLADE_PRISON
	call unsetGlobalFlag
	call setRespawnEntrance
	ld bc,TX_5c3f
	jp showText

; Marine sort de la cage et rejoint Link (elle retourne dans sa tunique)
@free:
	call interactionAnimate
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld l,Interaction.speed
	ld (hl),SPEED_100
	call objectSetVisible80
	ld a,SND_BALLADE_GULL
	call playSound
	ld a,$03		; en vol
	jp interactionSetAnimation

@fly:
	call interactionAnimate
	call objectGetAngleTowardLink
	ld e,Interaction.angle
	ld (de),a
	call objectApplySpeed
	ld c,$0c
	call objectCheckLinkWithinDistance
	ret nc
	; Dans la tunique : un nuage sur Link, son cri, et elle n'est plus là
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),40
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	call objectSetInvisible
	call @puff
	ld a,SND_BALLADE_GULL
	jp playSound

; Un moment après, elle remercie Link ; puis la 8e essence apparaît, dans un nuage
@inTunic:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_5cdc
	jp showText

@essence:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld h,d
	ld l,Interaction.yh
	ld (hl),$78
	ld l,Interaction.xh
	ld (hl),$78
	call @puff
	call spawnEssence
	jp interactionDelete

@puff:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_PUFF
	jp objectCopyPosition

;;
; La 8e essence (si elle n'est pas déjà prise), sous l'escalier du milieu (5,7)
spawnEssence:
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	ret nz
	; (les images du combat ont pris toutes les places : celles qui ne servent plus s'en vont)
	push de
	call refreshObjectGfx
	pop de
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_ESSENCE
	ld l,Interaction.var03
	ld (hl),$07
	ld l,Interaction.yh
	ld (hl),$78
	ld l,Interaction.xh
	ld (hl),$78
	ret

;;
; La 8e essence est prise (essence.s, état 7, donjon 8) : Link reste dans la tour, la salle se
; rallume (l'essence l'avait assombrie), la musique reprend
essenceDone:
	xor a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld (wDisableLinkCollisionsAndMenu),a
	call brightenRoom
	ld a,LINK_STATE_NORMAL
	ld (wLinkForceState),a
	ld a,(wActiveMusic)
	jp playSound


; ==================================================================================================
; Le 6F (INTERAC_BALLADE_OBJECT $65, 5:cc, l'Insomnis) : la porte de l'ouest (vers Ganon, 5:c7)
; reste murée tant que l'Insomnis n'est pas battu ; battu une fois, c'est pour de bon (drapeau $80 de
; la salle : le combat ne recommence pas, balladeRhythm.s, balladeObjects.insomnis).
; ==================================================================================================
.define TOP_DOOR_POS	$50

towerTop:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@watch
	call interactionIncState
	call getThisRoomFlags
	and $80
	jr nz,@open
	ld c,TOP_DOOR_POS
	ld a,$b3
	jp setTile

@watch:
	ld a,(wBalladeRhythmStage)
	cp $03
	ret c
	call getThisRoomFlags
	set 7,(hl)
	ld a,SND_SOLVEPUZZLE
	call playSound
@open:
	ld c,TOP_DOOR_POS
	ld a,$a0
	call setTile
	jp interactionDelete
