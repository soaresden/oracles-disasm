; ==================================================================================================
; BALLADE: la fin du jeu et l'après-jeu (INTERAC_BALLADE_CREUSE $10-$18).
;
; 1. En haut de la Tour Sans-Nuit (5:c7), Ganon battu après l'Insomnis ($10) : Zelda apparaît, en
;    rêve ($11).
;    Depuis que Link a disparu en mer, elle ne dort plus ; l'Insomnis se nourrissait de son
;    inquiétude. Marine comprend, et lui chante sa chanson complète (le huitième couplet), comme une
;    berceuse ; Zelda lui répond avec la sienne, elles chantent ensemble, et leur chant rend Marine
;    humaine. Zelda s'endort. Fondu : la plage du réveil (1:aa).
; 2. L'épilogue ($12, sur la plage du réveil, wBalladeEpilogue = 1) : cette nuit-là, tout
;    l'archipel s'est endormi ; au matin, Marine est encore humaine, en plein jour ($13). Elle reste : elle a
;    son île, le Nid de la Mouette, près de son père. Le générique qui défile
;    (CUTSCENE_BALLADE_GENERIQUE), puis le jeu continue (GLOBALFLAG_BALLADE_FIN).
; 3. L'après-jeu, sur l'île de Marine (1:5b-6c) : Marine ($14 : le volley, parler), le coquillage
;    qui appelle Zelda ($15), le volley contre Marine ($16 le terrain, $17 le ballon, $18 Marine).
; ==================================================================================================


;;
; Link au milieu de la salle de Ganon (5:c7), tourné vers le haut ; l'écran avec lui
centerLink:
	push de
	ld hl,w1Link.yh
	ld (hl),$58
	ld l,<w1Link.xh
	ld (hl),$78
	ld l,<w1Link.direction
	ld (hl),DIR_UP
	call resetCamera
	pop de
	ret

;;
; La fin, en haut de la tour ($10). Zelda apparaît sur sa berceuse (MUS_BALLADE_BERCEUSE) ; puis le
; duo (MUS_BALLADE_DUO, music/duo.txt) :
; la scène suit la musique à l'image près (@duoMoments).
; wBalladeEpilogue pendant le duo : 5 la mouette chante, 6 Zelda chante avec elle, 7 la mouette
; redevient Marine (balladeMarine.finale), 4 Marine humaine chante (marine) avec Zelda.
; Variables : var30-var31 les images depuis le début du duo, var32 le prochain moment
towerEnding:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @waitBoss
	.dw @zeldaAppears
	.dw @zeldaTalks
	.dw @next		; Marine : « C'est elle, hein ? »
	.dw @next		; « Dors, princesse. Je connais une chanson »
	.dw @duo
	.dw @duoPlaying
	.dw @complete		; la chanson est complète : le huitième couplet
	.dw @zeldaSleeps
	.dw @fadeOut
	.dw @done
	.dw @toCenter
	.dw @centered

; Ganon battu (drapeau $80 de 5:c7 : le rythme, puis Ganon, le boss final), un
; moment (une seule fois : après la fin, quand on refait la tour, rien)
@waitBoss:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp nz,interactionDelete
	ld a,(wGroup5RoomFlags+$c7)
	rlca
	ret nc
	; Ganon finit de mourir (son explosion, le fondu blanc) : la scène fige les ennemis ; trop tôt,
	; l'explosion resterait à l'écran, et ses images occuperaient toute la place (huit planches au plus)
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp ENEMY_GANON
	ret z
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	; ses images sont rendues
	call refreshObjectGfx
	ldh a,(<hActiveObject)
	ld d,a
	; La scène au milieu de l'écran : Ganon mort, Link est remis
	; au milieu pendant le fondu blanc (ganon.s) ; revenu plus tard par la porte, un fondu ici. Loin
	; des bords, l'écran suit Link : il est déjà au milieu
	ld a,(w1Link.yh)
	sub $40
	cp $31
	jr nc,@offCenter
	ld a,(w1Link.xh)
	sub $50
	cp $51
	jr c,@begin
@offCenter:
	ld e,Interaction.state
	ld a,$0b
	ld (de),a
	ld (wMenuDisabled),a
	jp fastFadeoutToWhite

@toCenter:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call interactionIncState
	call centerLink
	jp fadeinFromWhite

@centered:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
@begin:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	; (Link ne bouge plus)
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; Marine sort de la tunique et se pose à côté de Link (balladeMarine.finale, var03 = 1)
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_MARINE
	inc l
	ld (hl),$09
	inc l
	ld (hl),$01
+
	ld e,Interaction.counter1
	ld a,100
	ld (de),a
	ret

@zeldaAppears:
	call interactionDecCounter1
	ret nz
	ld (hl),60
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; Zelda, devant Link (la salle défile : on la met là où il regarde)
	; Link en bas de l'écran : les textes sont en haut (textbox.s, $48) et la cacheraient ; elle est
	; alors à côté de lui, de l'autre côté de Marine (à sa droite ; au bord droit, à sa gauche)
	ldh a,(<hCameraY)
	ld b,a
	ld a,(w1Link.yh)
	ld h,a
	sub b
	cp $48
	jr c,@inFront
	ld a,h
	sub $10
	ld h,a
	ld a,(w1Link.xh)
	cp $cc
	jr c,+
	sub $14 ; (Marine est à sa gauche : encore plus à gauche)
+
	sub $14
	cp $18
	jr nc,@place
	add $38 ; (au bord gauche : à droite de Marine)
	jr @place

@inFront:
	; (Link tout en haut : elle serait dans le mur ; plus bas que lui, alors)
	ld a,h
	cp $40
	jr nc,+
	add $50
+
	sub $28
	ld h,a
	ld a,(w1Link.xh)
@place:
	ld l,a
	ld b,$11
	call createFinObjectAt
	ld a,SND_FAIRYCUTSCENE
	call playSound
	; sa berceuse (music/berceuse.txt)
	ld a,MUS_BALLADE_BERCEUSE
	ld (wActiveMusic),a
	jp playSound

@zeldaTalks:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_5b00
	jp showText

; Les textes l'un après l'autre : l'état n (3-4) montre TX_5b01 + (n-3)
@next:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,(de)
	sub $03
	add <TX_5b01
	ld c,a
	ld b,>TX_5b01
	push bc
	call interactionIncState
	pop bc
	jp showText

; Le duo commence
@duo:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	; l'horloge du duo tourne aussi pendant les textes (sinon elle prendrait du retard sur la musique)
	call interactionSetAlwaysUpdateBit
	ld h,d
	ld l,Interaction.var30
	xor a
	ldi (hl),a
	ldi (hl),a
	ld (hl),a
	ld a,MUS_BALLADE_DUO
	ld (wActiveMusic),a
	jp playSound

; Une image de plus ; le prochain moment (@duoMoments) est-il arrivé ?
@duoPlaying:
	ld h,d
	ld l,Interaction.var30
	inc (hl)
	jr nz,+
	inc l
	inc (hl)
+
	ld l,Interaction.var32
	ld a,(hl)
	ld c,a
	add a
	add a
	add c
	ld hl,@duoMoments
	rst_addAToHl
	ld e,Interaction.var30
	ld a,(de)
	sub (hl)
	inc hl
	inc e
	ld a,(de)
	sbc (hl)
	ret c
	inc hl
	ldi a,(hl)
	cp $fe
	jr z,@harp
	ld b,a
	ldi a,(hl)
	ld c,a
	ld e,(hl)
	; un texte : on attend que le précédent se soit fermé
	ld a,e
	or a
	jr z,+
	ld a,(wTextIsActive)
	or a
	ret nz
+
	ld a,b
	cp $ff
	jr z,++
	ld (wBalladeEpilogue),a
	; elle redevient humaine : la magie
	cp $07
	jr nz,++
	push bc
	push de
	ld a,SND_FAIRYCUTSCENE
	call playSound
	pop de
	pop bc
++
	ld b,e
	ld h,d
	ld l,Interaction.var32
	inc (hl)
	ld a,b
	or a
	ret z
	jp showText

; Le duo est fini : la harpe seule, tant que le jeu parle
@harp:
	ld a,MUS_BALLADE_HARPE
	call playSound
	jp interactionIncState

; Les moments du duo (music/duo.txt, tempo 20 : MARINE 0, PONT 1280, ZELDA 1520, HUMAINE 2480,
; ENSEMBLE 3440, la fin 5000) : l'image, ce que devient wBalladeEpilogue ($ff rien, $fe la fin),
; le texte (0 aucun ; ils se ferment seuls, \wait)
@duoMoments:
	.dw    0
	.db $05
	.dw 0			; la mouette chante sa Ballade
	.dw   60
	.db $ff
	.dw TX_5b03		; « Dors, petite lumière.
	.dw  420
	.db $ff
	.dw TX_5c28		; Ce qu'on rêve fort...
	.dw  760
	.db $ff
	.dw TX_5c29		; ... ne se perd jamais. »
	.dw 1300
	.db $ff
	.dw TX_5c2a		; Zelda : « Et moi, j'ai la mienne. »
	.dw 1520
	.db $06
	.dw 0			; Zelda chante sa berceuse, la mouette avec elle
	.dw 1900
	.db $ff
	.dw TX_5c2b		; « Leurs deux airs se mêlèrent... »
	.dw 2480
	.db $07
	.dw 0			; Marine redevient humaine
	.dw 2540
	.db $ff
	.dw TX_5c2c		; « Ma voix ! Mes bras ! »
	.dw 2900
	.db $ff
	.dw TX_5c2d		; « Je chante avec ma vraie voix ! »
	.dw 3500
	.db $ff
	.dw TX_5c2e		; « Et leurs deux voix s'unirent. »
	.dw 5000
	.db $fe
	.dw 0

; « La Ballade de la Mouette est complète ! » : le huitième couplet, dans l'inventaire
; (la 8e essence d'Ages)
@complete:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	xor a
	ld (wBalladeEpilogue),a
	ld hl,wEssencesObtained
	set 7,(hl)
	ld a,SND_GETITEM
	call playSound
	ld bc,TX_5b04
	jp showText

; Zelda remercie, et s'endort (elle s'efface)
@zeldaSleeps:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld e,Interaction.counter1
	ld a,180
	ld (de),a
	ld a,$02
	ld (wBalladeEpilogue),a
	ld bc,TX_5b05
	jp showText

; Fondu : la plage du réveil, le matin
@fadeOut:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld a,$01
	ld (wBalladeEpilogue),a
	ld a,$81
	ld (wWarpDestGroup),a
	ld a,$aa
	ld (wWarpDestRoom),a
	ld a,$42
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ret

@done:
	ret


;;
; Zelda, en rêve ($11) : elle flotte doucement ; elle chante pendant le duo ; quand elle s'endort (wBalladeEpilogue = 2), elle
; s'efface peu à peu
zelda:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	ld a,PALH_ZELDA
	call loadPaletteHeader
	; elle chante aussi pendant les textes du duo
	call interactionSetAlwaysUpdateBit
+
	call finObjectInit
	ld a,(wFrameCounter)
	and $1f
	jr nz,+
	ld h,d
	ld l,Interaction.zh
	ld a,(hl)
	xor $ff
	ld (hl),a
+
	; pendant le duo, elle chante (une note qui s'envole, de temps en temps)
	ld a,(wBalladeEpilogue)
	cp $06
	jr z,+
	cp $04
	jr nz,++
+
	ld a,(wFrameCounter)
	and $3f
	ret nz
	call getRandomNumber
	and $01
	ld bc,$f800
	jp objectCreateFloatingMusicNote
++
	cp $02
	ret nz
	ld h,d
	ld l,Interaction.counter1
	inc (hl)
	ld a,(hl)
	cp 160
	jp nc,interactionDelete
	; de plus en plus effacée
	ld b,$07
	cp 60
	jr c,+
	ld b,$03
	cp 110
	jr c,+
	ld b,$01
+
	ld l,Interaction.visible
	set 7,(hl)
	ld a,(wFrameCounter)
	and b
	ret nz
	res 7,(hl)
	ret


;;
; L'épilogue ($12), sur la plage du réveil (1:aa) : Marine humaine, le générique
epilogue:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @narrator
	.dw @marine1
	.dw @marine2
	.dw @credits

@init:
	ld a,(wBalladeEpilogue)
	cp $01
	jp nz,interactionDelete
	; la salle prête
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	cpl
	and $01
	ret nz
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; Marine, humaine, à côté de Link
	ld a,(w1Link.yh)
	ld h,a
	ld a,(w1Link.xh)
	add $14
	ld l,a
	ld b,$13
	call createFinObjectAt
	; le matin : la Ballade, tout en douceur, avec les mouettes (le générique la suit)
	ld a,MUS_TITLESCREEN
	call playSound
	ld e,Interaction.counter1
	ld a,90
	ld (de),a
	ret

@narrator:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld bc,TX_5b06
	jp showText

@marine1:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld bc,TX_5b07
	jp showText

@marine2:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld bc,TX_5b08
	jp showText

; Le générique :
; CUTSCENE_BALLADE_GENERIQUE (code/ages/cutscenes/generique.s),
; les crédits qui montent sur un écran noir ; il ramène Link ici, sur la plage, et le jeu continue
; (Marine est partie vers son île). Le jeu est fini dès maintenant (GLOBALFLAG_BALLADE_FIN).
@credits:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,GLOBALFLAG_BALLADE_FIN
	call setGlobalFlag
	xor a
	ld (wBalladeEpilogue),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	; (la case de Link, pour y revenir après le générique)
	ld a,(w1Link.yh)
	and $f0
	ld b,a
	ld a,(w1Link.xh)
	swap a
	and $0f
	or b
	ld (wTmpcbbf),a
	ld a,CUTSCENE_BALLADE_GENERIQUE
	ld (wCutsceneTrigger),a
	jp interactionDelete


;;
; Marine humaine : à la tour, quand le chant la rend humaine ; le matin de l'épilogue ($13)
marine:
	; (elle chante aussi pendant les textes : le duo, le générique)
	ld e,Interaction.state
	ld a,(de)
	or a
	call z,interactionSetAlwaysUpdateBit
	call finObjectInit
	ld a,(wBalladeEpilogue)
	; pendant le duo, elle chante en se balançant (sans changer la musique)
	cp $04
	ret nz
	ld e,Interaction.var36
	ld a,$01
	ld (de),a
	jp singNotes


;;
; Marine sur son île ($14) : A devant elle, « On fait quoi ? » : le volley, parler, viens, la piscine
; (balladePiscine.s), rien
islandMarine:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @menu
	.dw @talk
	.dw @comes

@init:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	; (elle est avec Link : c'est elle qui le suit, $19)
	ld a,(wBalladeMarineFollow)
	or a
	jp nz,interactionDelete
	call npcLikeInit
	; elle chantera dans une vingtaine de secondes
	ld h,d
	ld l,Interaction.var34
	ld (hl),$05
	ret

@idle:
	; (on part jouer au volley)
	ld a,(wBalladeVolleyState)
	or a
	ret nz
	; solide : Link ne lui passe pas à travers (1:5c)
	call objectPreventLinkFromPassing
	; de temps en temps, elle chante la Ballade du Poisson-Rêve
	call islandSinging
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	call stopSinging
	; tout fini (les quatre anneaux des jeux) : sa bague
	call @allRings
	jr nz,+
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	ld bc,TX_5b72
	call showText
	ld a,BALLADE_EASTER_RING
	ld bc,TREASURE_OBJECT_RING_2d
	jp balladeRingReward
+
	call interactionIncState
	ld bc,TX_5b10
	jp showText

; z : les quatre anneaux des jeux sont là, pas encore la bague
@allRings:
	ld hl,@rings
	ld b,$04
-
	ld a,(hl)
	push hl
	ld hl,wRingsObtained
	call checkFlag
	pop hl
	jr z,@missing
	inc hl
	dec b
	jr nz,-
	ld a,BALLADE_EASTER_RING
	ld hl,wRingsObtained
	jp checkFlag
@missing:
	or $ff
	ret

@rings:
	.db POWER_RING_L1, ARMOR_RING_L1, CHARGE_RING, BALLADE_CAMELEON_RING

@menu:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	jr nz,+
	; le volley : il faut un arbitre. Zelda pas encore appelée : « Va l'appeler ! »
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	ld bc,TX_5c50
	jp z,showText
	; la partie commence (le terrain, $16) : les règles
	ld a,$01
	ld (wBalladeVolleyState),a
	ld bc,TX_5b11
	jp showText
+
	dec a
	jr z,@chat
	dec a
	jr z,@come
	jr @back
@come:
	; « Viens ! » : elle prend son épée et suit Link
	ld e,Interaction.state
	ld a,$04
	ld (de),a
	ld bc,TX_5b24
	jp showText
@chat:
	; parler : le reflet du développeur, d'abord (TX_5c4f : la salle secrète, tant qu'on ne l'a pas
	; trouvée ; une fois par visite), puis une de ses phrases, au hasard
	call interactionIncState
	ld a,(wGroup5RoomFlags+$ef)
	and ROOMFLAG_VISITED
	jr nz,+
	ld h,d
	ld l,Interaction.var3b
	bit 7,(hl)
	ld bc,TX_5c4f
	set 7,(hl)
	jp z,showText
+
	call getRandomNumber
	and $03
	add <TX_5b19
	ld c,a
	ld b,>TX_5b19
	jp showText
@talk:
	ld a,(wTextIsActive)
	or a
	ret nz
@back:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

; Elle vient : celle qui suit Link ($19) prend sa place
@comes:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,$01
	ld (wBalladeMarineFollow),a
	call objectUnmarkSolidPosition
	ld e,Interaction.start
	call objectRemoveFromAButtonSensitiveObjectList
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	ld l,Interaction.xh
	ld l,(hl)
	ld h,a
	ld b,$19
	call createFinObjectAt
	jp interactionDelete


;;
; Le téléphone qui appelle Zelda ($15), devant la maison de Marine :
; art/braise.txt image 7. « Appeler Zelda ? » ; ça sonne ; une de
; ses six répliques au hasard (TX_5c01-06) ; puis, tant qu'elle n'est pas venue, « je peux venir
; vous voir ? » : Oui -> GLOBALFLAG_BALLADE_ZELDA, elle arrive en bateau (zeldaBoat, zeldaLanding) ;
; venue : « Je suis dans le hamac ! » ; le jour même (var30), elle est encore là : « Retourne-toi ! »
shell:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @ask
	.dw @ring
	.dw @invite
	.dw @answer
	.dw @boat
	.dw @landing

@init:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	jp npcLikeInit

@idle:
	call objectPreventLinkFromPassing
	; l'appel fini (plus de texte) : la musique de l'île revient (ou celle qu'on a choisie)
	ld a,(wTextIsActive)
	or a
	jr nz,+
	ld a,(wActiveMusic2)
	ld b,a
	ld a,(wActiveMusic)
	cp b
	jr z,+
	ld a,b
	ld (wActiveMusic),a
	call playSound
+
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	call interactionIncState
	ld bc,TX_5c00
	jp showText

@ask:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	jp nz,@back
	call interactionIncState
	ld e,Interaction.counter1
	ld a,50
	ld (de),a
	; ça sonne
	ld a,SND_TEXT_2
	jp playSound

@ring:
	call interactionDecCounter1
	jr z,+
	ld a,(hl)
	and $0f
	ret nz
	ld a,SND_TEXT_2
	jp playSound
+
	call interactionIncState
	; elle décroche : sa berceuse (MUS_BALLADE_BERCEUSE ; la musique de l'île revient après l'appel)
	ld a,MUS_BALLADE_BERCEUSE
	ld (wActiveMusic),a
	call playSound
	; venue sur l'île : à côté du volley, ou juste derrière Link
	ld e,Interaction.var30
	ld a,(de)
	or a
	ld bc,TX_5c0a
	jp nz,showText
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	ld bc,TX_5c14
	jp nz,showText
	call getRandomNumber
	and $07
	cp $06
	jr c,+
	sub $04
+
	add <TX_5c01
	ld c,a
	ld b,>TX_5c01
	jp showText

@invite:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	jr nz,@back
	ld bc,TX_5c07
	jp showText

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	ld bc,TX_5c09
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call setGlobalFlag
	call interactionIncState
	ld bc,TX_5c08
	jp showText
+
	call showText
	jr @back

; Le voilà, son bateau : Link ne bouge plus, il regarde
@boat:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld e,Interaction.var30
	ld a,$01
	ld (de),a
	ld a,DISABLE_ENEMIES|DISABLE_ITEMS|DISABLE_COMPANION
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	xor a
	ld (wcc50),a
	ld a,LINK_STATE_08
	ld (wLinkForceState),a
	ld b,$39
	ld hl,(ZELDA_BOAT_Y<<8)|((ZELDA_BOAT_X-ZELDA_BOAT_SAIL)&$ff)
	call createFinObjectAt
	ld l,Interaction.var03
	inc (hl)
	ld b,$24
	ld hl,(ZELDA_BOAT_DECK_Y<<8)|((ZELDA_BOAT_X+ZELDA_BOAT_DECK-ZELDA_BOAT_SAIL)&$ff)
	call createFinObjectAt
	ld l,Interaction.var03
	inc (hl)
	ret

; Elle est à sa place : la musique de l'île revient (@idle)
@landing:
	ld a,(wDisabledObjects)
	or a
	ret nz
@back:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

.define ZELDA_BOAT_Y	$70
.define ZELDA_BOAT_X	$10	; amarré
.define ZELDA_BOAT_SAIL	$30	; d'où il vient : autant de pixels plus à gauche (hors de l'écran)
.define ZELDA_BOAT_DECK	$01	; Zelda, entre le mât et la crinière, debout dans la coque
.define ZELDA_BOAT_DECK_Y	$6c

;;
; Le bateau de Zelda ($39, 1:5b ; une barque rouge à tête de lion, art/voilier.txt) : il arrive par la gauche (var03 = 1),
; puis reste amarré (GLOBALFLAG_BALLADE_ZELDA). Il cligne de l'œil ; il ouvre la gueule en touchant la plage, et chaque
; fois que Link s'approche.
; Variables : var38 combien d'images il garde la gueule ouverte, var39 Link est tout près
zeldaBoat:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	jp z,interactionDelete
	call finObjectInit
	call objectSetVisible81
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$08
	inc l
	ld (hl),$11
	jr @palette
@run:
	; (le jeu recharge parfois les palettes des sprites)
	ld a,(wFrameCounter)
	and $3f
	jr nz,+
	ld a,(wPaletteThread_mode)
	or a
	jr nz,+
@palette:
	push de
	ld a,PALH_ZELDA
	call loadPaletteHeader
	pop de
+
	call boatBob
	call @look
	ld e,Interaction.var03
	ld a,(de)
	or a
	jr z,@moored
	call boatSail
	cp ZELDA_BOAT_X
	ret nz
	xor a
	ld e,Interaction.var03
	ld (de),a
	call @roar
	ld a,SND_SPLASH
	jp playSound

@moored:
	; Link s'approche : une fois à chaque fois
	ld c,$24
	call objectCheckLinkWithinDistance
	ld a,$00
	rla
	ld h,d
	ld l,Interaction.var39
	cp (hl)
	ld (hl),a
	jr z,+
	or a
	call nz,@roar
+
	jp objectPreventLinkFromPassing

@roar:
	ld e,Interaction.var38
	ld a,40
	ld (de),a
	ret

; Son image : la gueule ouverte, sinon l'œil (fermé huit images sur 128) ; la voile suit la houle avec un temps de retard
@look:
	ld h,d
	ld l,Interaction.var38
	ld a,(hl)
	or a
	ld b,$04
	jr z,+
	dec (hl)
	jr ++
+
	ld a,(wFrameCounter)
	and $7f
	cp $08
	ld b,$02
	jr c,++
	ld b,$00
++
	ld a,(wFrameCounter)
	add $10
	and $20
	jr z,+
	inc b
+
	ld a,b
	ld hl,@layouts
	rst_addDoubleIndex
	ld e,Interaction.oamDataAddress
	ldi a,(hl)
	ld (de),a
	inc e
	ld a,(hl)
	ld (de),a
	ret

; (une image : 53 octets ; bits 14-15 : la banque, 0 pour $13)
@layouts:
	.dw interactionOamDataBalladeBateau+$4000
	.dw interactionOamDataBalladeBateau+$4000+53
	.dw interactionOamDataBalladeBateau+$4000+53*2
	.dw interactionOamDataBalladeBateau+$4000+53*3
	.dw interactionOamDataBalladeBateau+$4000+53*4
	.dw interactionOamDataBalladeBateau+$4000+53*5

; Un demi-pixel par image vers la droite ; rend a = son x
boatSail:
	ld h,d
	ld l,Interaction.x
	ld a,(hl)
	add $80
	ldi (hl),a
	jr nc,+
	inc (hl)
+
	ld a,(hl)
	ret

; Il se balance
boatBob:
	ld a,(wFrameCounter)
	swap a
	rrca
	and $01
	cpl
	inc a
	ld e,Interaction.zh
	ld (de),a
	ret

;;
; Zelda débarque (zeldaVisit, var03 = l'étape) : sur le pont, un saut sur la plage, elle passe par le bas de
; l'écran (Link est au téléphone) et va à sa place ; un mot, et Link est libre
zeldaLanding:
	; il la suit des yeux (hors de l'écran, elle est à gauche)
	ld e,Interaction.xh
	ld a,(de)
	cp $c0
	ld a,DIR_LEFT
	jr nc,+
	call objectGetAngleTowardLink
	xor $10
	add $04
	and $18
	rrca
	rrca
	rrca
+
	ld hl,w1Link.direction
	cp (hl)
	jr z,+
	ld (hl),a
	ld a,LINK_ANIM_MODE_WALK
	ld (wcc50),a
+
	ld e,Interaction.var03
	ld a,(de)
	dec a
	rst_jumpTable
	.dw @aboard
	.dw @hop
	.dw @walk
	.dw @up
	.dw @right
	.dw @hello

@next:
	ld h,d
	ld l,Interaction.var03
	inc (hl)
	ret

@aboard:
	; (sans ombre : elle est dans la coque)
	call objectSetVisible82
	call boatBob
	call boatSail
	cp ZELDA_BOAT_X+ZELDA_BOAT_DECK
	ld a,$02
	jr nz,@faceRight
	ld bc,-$1c0
	call objectSetSpeedZ
	ld l,Interaction.speed
	ld (hl),SPEED_100
	ld l,Interaction.angle
	ld (hl),$0a
	call objectSetVisiblec0
	ld a,SND_JUMP
	call playSound
	jr @next

@hop:
	call objectApplySpeed
	ld c,$20
	call objectUpdateSpeedZ_paramC
	ld a,$02
	jr nz,@faceRight
	call objectSetVisiblec2
	jr @next

@walk:
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	cp $78
	jr nc,+
	inc (hl)
+
	ld a,$68
	call volleyWalk
	jr z,@next
@stepRight:
	call volleyWalkPose
@faceRight:
	ld b,$01
	jp humanShow

@up:
	ld h,d
	ld l,Interaction.yh
	dec (hl)
	ld a,(hl)
	cp $58
	jr z,@next
	ld a,(wFrameCounter)
	swap a
	rlca
	and $01
	ld b,a
	ld a,$01
	jp humanShow

@right:
	ld a,$78
	call volleyWalk
	jr nz,@stepRight
	xor a
	ld b,a
	call humanShow
	ld bc,TX_5cef
	call showText
	jr @next

@hello:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var03
	ld (de),a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	jp objectMarkSolidPosition

;;
; Zelda arrive sur l'île de Marine ($24, 1:5b ; créée par le téléphone) : elle débarque, puis reste là, immobile,
; solide, jusqu'à ce qu'on change d'écran ; ensuite, elle est dans son hamac, à côté du volley (1:5c, balladePiscine.s)
zeldaVisit:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	ld a,PALH_ZELDA
	call loadPaletteHeader
	jp npcLikeInit
+
	ld e,Interaction.var03
	ld a,(de)
	or a
	jp nz,zeldaLanding
	call objectPreventLinkFromPassing

;;
; Ce que Zelda propose (devant la maison le jour où elle arrive, puis dans son hamac) ; A : « On fait quoi ? ».
; Musique : la liste (balladeMusiques.s) ; Picross : le carnet de ses grilles (balladePicross.s), en plein
; écran, et la toute première fois sa leçon ; Leçon : la leçon, autant de fois qu'on veut ;
; au retour, tant que la salle secrète (5:ef) n'est pas trouvée, elle en parle (TX_5c4d).
; Non : une de ses répliques (TX_5c0b-0e ; dans son hamac, aussi TX_5c21-24), ou la salle cachée.
; Ses 20 picross finis : elle offre son ocarina (TX_5c99),
; tout de suite, ou la prochaine fois qu'on lui parle.
; var38 : l'écran choisi (0 à 2, dans l'ordre des choix) ; var39 : les picross finis en y entrant
zeldaMenu:
	ld e,Interaction.state
	ld a,(de)
	dec a
	jr z,@idle
	dec a
	jr z,@answer
	dec a
	jp z,@open
	dec a
	jp nz,@gift

	; l'écran est refermé
	ld a,(wOpenedMenuType)
	or a
	ret nz
	ld (wDisabledObjects),a
	call @backToIdle
	; la 20e grille, pour la première fois
	ld e,Interaction.var39
	ld a,(de)
	cp $14
	jr nc,+
	ld a,(wBalladePicross)
	cp $14
	jr c,+
	ld a,$05
	ld e,Interaction.state
	ld (de),a
	ld bc,TX_5c5a
	jp showText
+
	call @secretFound
	ret nz
	ld bc,TX_5c4d
	jp showText

@idle:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	; (toutes ses grilles finies avant que l'ocarina existe)
	call @owesOcarina
	jr nz,+
	ld a,$05
	ld e,Interaction.state
	ld (de),a
	jr @gift
+
	call interactionIncState
	; tant qu'aucune grille n'est finie, elle présente son carnet de picross
	ld bc,TX_5c4c
	ld a,(wBalladePicross)
	or a
	jp nz,showText
	ld c,<TX_5c5f
	jp showText

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	; la musique (0), les picross (1), la leçon (2), ou rien
	ld a,(wSelectedTextOption)
	cp $03
	jp nc,@chat
	ld b,a
	dec a
	jr nz,+
	; pas encore de grille finie, et jamais de leçon : la leçon d'abord
	ld a,(wBalladePicross)
	or a
	jr nz,+
	push bc
	ld a,GLOBALFLAG_BALLADE_LECON
	call checkGlobalFlag
	pop bc
	jr nz,+
	inc b
+
	ld h,d
	ld l,Interaction.var38
	ld (hl),b
	inc l
	ld a,(wBalladePicross)
	ld (hl),a
	ld a,b
	cp $02
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_LECON
	call setGlobalFlag
+
	jp interactionIncState

@open:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld a,d
	ld (wcbaa+1),a
	ld a,MENU_BALLADE_VOYAGE
	jp openMenu

;;
; Les 20 grilles : elle offre son ocarina (5 : elle le dit, 6 : le voilà)
@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,(de)
	cp $05
	jr nz,+
	call @owesOcarina
	jr nz,@backToIdle
	call interactionIncState
	ld bc,TX_5c99
	jp showText
+
	ld a,GLOBALFLAG_BALLADE_OCARINA
	call setGlobalFlag
	call @backToIdle
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_TREASURE
	inc l
	ld (hl),TREASURE_12
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ldi (hl),a
	inc l
	ld a,(w1Link.xh)
	ld (hl),a
	ret

;;
; @param[out]	zflag	z : ses 20 grilles sont finies, et on n'a pas encore l'ocarina
@owesOcarina:
	ld a,(wBalladePicross)
	cp $14
	jr c,+
	ld a,GLOBALFLAG_BALLADE_OCARINA
	jp checkGlobalFlag
+
	or $01
	ret

@chat:
	call @backToIdle
	call getRandomNumber
	and $07
	ld c,a
	; la salle cachée : une fois sur deux tant qu'elle ne l'est plus, sinon une sur huit
	call @secretFound
	ld a,c
	jr nz,+
	cp $04
	ld bc,TX_5c4d
	jp nc,showText
+
	cp $04
	ld bc,TX_5c4e
	jp z,showText
	and $03
	ld c,a
	ld b,<TX_5c0b
	ld e,Interaction.subid
	ld a,(de)
	cp $3e
	jr nz,+
	call getRandomNumber
	rrca
	jr c,+
	ld b,<TX_5c21
+
	ld a,b
	add c
	ld c,a
	ld b,>TX_5c0b
	jp showText

@backToIdle:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

; @param[out]	zflag	nz : Link est déjà passé derrière le miroir de Marine (5:ef)
@secretFound:
	ld a,(wGroup5RoomFlags+$ef)
	and ROOMFLAG_VISITED
	ret

;;
; Un anneau gagné ($26, créé par balladeRingReward ; var30-31 : l'objet du trésor) : il attend que
; la voie soit libre (plus de texte, plus d'autre trésor en train d'être ramassé, 30 images de
; calme ; 10 secondes au plus), puis l'anneau apparaît sur Link, qui le brandit (son texte)
ringGiver:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	inc a
	ld (de),a
	call interactionSetAlwaysUpdateBit
	ld h,d
	ld l,Interaction.counter1
	ld (hl),30
	inc l
	ld (hl),$02		; counter2 : la limite (x 256 images)
+
	; la limite
	ld h,d
	ld l,Interaction.var32
	inc (hl)
	jr nz,+
	ld l,Interaction.counter2
	dec (hl)
	jr z,@give
+
	ld a,(wTextIsActive)
	or a
	jr nz,@busy
	; un autre trésor (un quart de cœur...) pas encore ramassé
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,++
	inc l
	ld a,(hl)
	cp INTERAC_TREASURE
	jr z,@busy
++
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	call interactionDecCounter1
	ret nz
@give:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_TREASURE
	inc l
	ld e,Interaction.var30
	ld a,(de)
	ldi (hl),a
	inc e
	ld a,(de)
	ld (hl),a
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	jp interactionDelete

@busy:
	ld e,Interaction.counter1
	ld a,30
	ld (de),a
	ret


;;
; Tarkin, le voisin de Marine ($25, sa maison 3:2b, à côté de celle de Marine) :
; son sprite de
; DX (PALH_TARKIN), de face ; A : une de ses répliques (TX_5c0f-13, TX_5cd3)
tarkinNeighbor:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp z,interactionDelete
	ld a,PALH_TARKIN
	call loadPaletteHeader
	jp npcLikeInit
@idle:
	call objectPreventLinkFromPassing
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	call getRandomNumber
	and $07
	cp $06
	jr c,+
	sub $02
+
	; (la 6e : sa borne d'arcade)
	ld bc,TX_5cd3
	cp $05
	jp z,showText
	add <TX_5c0f
	ld c,a
	ld b,>TX_5c0f
	jp showText


;;
; Un personnage immobile à qui l'on parle (A devant lui)
npcLikeInit:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisiblec2

;;
; La première image d'un objet : son dessin, visible
finObjectInit:
	ld e,Interaction.state
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	call interactionInitGraphics
	jp objectSetVisiblec2

;;
; Crée un objet (b = son sous-type) à la position h (y), l (x)
createFinObjectAt:
	ld a,b
	ld (wBalladeTerrierTmp),a
	ld a,h
	ld (wBalladeTerrierTmp+1),a
	ld a,l
	ld (wBalladeTerrierTmp+2),a
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_CREUSE
	inc l
	ld a,(wBalladeTerrierTmp)
	ld (hl),a
	ld l,Interaction.yh
	ld a,(wBalladeTerrierTmp+1)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(wBalladeTerrierTmp+2)
	ld (hl),a
	ret

;;
; Un nuage à la position h (y), l (x)
createFinPuffAt:
	push hl
	call getFreeInteractionSlot
	pop bc
	ret nz
	ld (hl),INTERAC_PUFF
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	ret


; ==================================================================================================
; Le volley contre Marine : l'arbitrage ($16, dans 1:5c et 3:2c), le ballon ($17), Marine ($18), Zelda
; arbitre ($2d), les chiffres du score ($2e), les cœurs ($2f). Sur la plage (1:5c), Marine dit les
; règles ; la partie a son écran à elle (3:2c, tools/make_terrain_volley.py), vu de côté : le ciel, la
; mer, le sable, un poteau au milieu, le score en haut dans les coins.
;
; Link et Marine restent au sol (y = VOLLEY_Y), chacun dans son camp ; le ballon a une hauteur et une
; ombre. Il rebondit sur la tête de celui qui est dessous, et part selon l'endroit où il le touche (vers
; l'arrière de la tête : court, vers l'avant : loin) ; il rebondit sur les bords de l'écran. Le poteau monte
; jusqu'au milieu de l'écran ; le saut est haut et flotte un peu ; en haut du saut, on smashe : deux fois
; plus vite, à plat, juste au-dessus du filet. Avec la Cape, le bouton gardé enfoncé, on saute encore plus
; haut, et le smash est plus rapide encore.
; Les règles : une touche par camp ; la
; deuxième de suite, ou le ballon dans le sable de son camp : le point est pour l'autre, qui sert.
; Premier à VOLLEY_WIN. Link gagne : un double bisou, des cœurs, et sa vie remonte.
;
; wBalladeVolleyState : 0 rien, 1 les règles à l'écran, 2 on y va (fondu), 3 l'écran apparaît, 4 en jeu,
;                       5 un point, 6 fini (Marine parle), 7 on rentre (fondu), 8 le bisou
; wBalladeVolleyScore : Link, Marine ; wBalladeVolleyServe : 1 Link sert (il a marqué), 0 Marine
; ==================================================================================================
.define VOLLEY_Y		$68
.define VOLLEY_NET		$50	; le poteau
.define VOLLEY_NET_HEIGHT	44
.define VOLLEY_NET_TAPE	28	; à partir de là, il touche le haut du filet, et passe quand même
.define VOLLEY_SMASH		26	; à cette hauteur de saut
.define VOLLEY_CAPE_SMASH	44	; à cette hauteur de ballon, la cape ouverte : le smash de la Cape
.define VOLLEY_REACH		14	; à combien de pixels du ballon on le touche encore
.define VOLLEY_WIN		5
.define VOLLEY_BALL_MIN		$08	; les bords de l'écran, pour le ballon
.define VOLLEY_BALL_MAX		$98
.define VOLLEY_LINK_MIN		$0a
.define VOLLEY_LINK_MAX		$42
.define VOLLEY_MARINE_MIN	$5e
.define VOLLEY_MARINE_MAX	$96
.define VOLLEY_LINK_SERVE	$28
.define VOLLEY_MARINE_SERVE	$78
.define VOLLEY_UMPIRE_Y		$37	; Zelda, sur sa chaise haute, derrière le poteau
.define VOLLEY_UMPIRE_X		$60

;;
; Le déroulement ($16). var30 le temps qui reste (après un point, pendant le bisou), var31 Link est en l'air, var32 la
; dernière réplique de Marine, mauvaise joueuse
volley:
	ld a,(wActiveGroup)
	cp $03
	jr z,@match

; Sur la plage (1:5c) : les règles lues, on y va
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	; en entrant dans la salle : pas de partie
	call interactionIncState
	xor a
	ld (wLinkTurningDisabled),a
	ld (wBalladeVolleyState),a
	ret
+
	ld a,(wBalladeVolleyState)
	dec a
	ret nz
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,$02
	ld bc,$832c
	ld l,$72
; Fondu vers la salle bc, à la case l ; wBalladeVolleyState = a
@warp:
	ld (wBalladeVolleyState),a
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

; Le match (3:2c)
@match:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	call interactionIncState
	; Chacun à sa place, derrière le fondu
	ld hl,wBalladeVolleyScore
	xor a
	ldi (hl),a
	ldi (hl),a
	ld (hl),$01		; (Link sert : wBalladeVolleyServe)
	ld a,$03
	ld (wBalladeVolleyState),a
	ld a,VOLLEY_LINK_SERVE
	ld (w1Link.xh),a
	ld hl,(VOLLEY_Y<<8)|VOLLEY_MARINE_SERVE
	ld b,$18
	call createFinObjectAt
	; Zelda arbitre, derrière le filet, si on l'a invitée
	ld a,GLOBALFLAG_BALLADE_ZELDA
	call checkGlobalFlag
	ld hl,(VOLLEY_UMPIRE_Y<<8)|VOLLEY_UMPIRE_X
	ld b,$2d
	call nz,createFinObjectAt
@run:
	call @keepLink
	ld a,(wBalladeVolleyState)
	sub $03
	rst_jumpTable
	.dw @ready
	.dw @nothing
	.dw @point
	.dw @over
	.dw @nothing
	.dw @kiss

; Link : rien que la plume, sur sa ligne, dans son camp ; il regarde
; toujours Marine, même en reculant
@keepLink:
	callab balladeCreuse.setFeatherLoadout
	ld a,VOLLEY_Y
	ld (w1Link.yh),a
	; il court moitié plus vite qu'ailleurs
	ld a,(wBalladeVolleyState)
	cp $04
	jr nz,@@clamp
	ld a,(wGameKeysPressed)
	ld c,a
	ld hl,w1Link.x
	ld a,(hl)
	bit BTN_BIT_RIGHT,c
	jr z,+
	add $80
	ldi (hl),a
	jr nc,@@clamp
	inc (hl)
	jr @@clamp
+
	bit BTN_BIT_LEFT,c
	jr z,@@clamp
	sub $80
	ldi (hl),a
	jr nc,@@clamp
	dec (hl)
@@clamp:
	ld hl,w1Link.xh
	ld a,(hl)
	cp VOLLEY_LINK_MIN
	jr nc,+
	ld (hl),VOLLEY_LINK_MIN
+
	cp VOLLEY_LINK_MAX+1
	jr c,+
	ld (hl),VOLLEY_LINK_MAX
+
	; son saut : il part plus vite (-$2e0, 42 pixels de haut) et retombe un peu plus doucement ($1c au
	; lieu de $20) ; avec la Cape, le bouton gardé enfoncé : elle s'ouvre avant le sommet, et il monte à
	; 60 pixels (var31 : 1 en l'air, 2 la cape ouverte)
	ld a,(wLinkInAir)
	or a
	ld e,Interaction.var31
	jr z,@onGround
	ld a,(de)
	or a
	ld hl,w1Link.speedZ
	jr nz,+
	inc a
	ld (de),a
	ld a,<(-$2e0)
	ldi (hl),a
	ld (hl),>(-$2e0)
	jr ++
+
	dec a
	jr z,@@noCape
	; (la cape ouverte : $18 au lieu de $0a)
	ld a,(hl)
	add $0e
	ldi (hl),a
	jr nc,++
	inc (hl)
	jr ++
@@noCape:
	ld a,(hl)
	sub $04
	ldi (hl),a
	ld a,(hl)
	sbc $00
	ld (hl),a
	inc a			; (il monte encore, à moins d'un pixel par image)
	jr nz,++
	ld a,(wFeatherLevel)
	cp $02
	jr c,++
	ld a,(wGameKeysPressed)
	and BTN_A
	jr z,++
	ld (hl),>(-$200)
	dec l
	ld (hl),<(-$200)
	ld a,$02
	ld (de),a
	ld hl,wLinkInAir
	set 5,(hl)
	push de
	ld d,>w1Link
	ld a,LINK_ANIM_MODE_ROCS_CAPE
	call specialObjectSetAnimation
	pop de
	ld a,SND_THROW
	call playSound
	jr ++
@onGround:
	ld (de),a
++
	ld a,(wBalladeVolleyState)
	cp $08
	ld b,DIR_DOWN		; (le bisou : il nous regarde)
	jr z,+
	ld b,DIR_RIGHT
+
	ld a,$80
	ld (wLinkTurningDisabled),a
	ld a,b
	ld (w1Link.direction),a
@nothing:
	ret

@ready:
	; (la barre du haut s'est dessinée avant la plume : encore)
	ld a,(wFrameCounter)
	and $07
	jr nz,+
	dec a
	ld (wStatusBarNeedsRefresh),a
+
	ld a,(wPaletteThread_mode)
	or a
	ret nz
@serve:
	; le ballon attend un instant en l'air, au-dessus de celui qui sert
	ld a,(wBalladeVolleyServe)
	or a
	ld c,VOLLEY_LINK_SERVE
	jr nz,+
	ld c,VOLLEY_MARINE_SERVE
+
	ld e,Interaction.var30
	ld a,55
	ld (de),a
	ld a,$04
	ld (wBalladeVolleyState),a
	call findVolleyBall
	jr z,+
	ld h,VOLLEY_Y
	ld l,c
	ld b,$17
	jp createFinObjectAt
+
	ld l,Interaction.state
	ld (hl),$00
	ld l,Interaction.xh
	ld (hl),c
	ret

@point:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	jr z,@next
	; Marine a marqué : elle se moque ; Link a marqué : elle râle
	ld a,(hl)
	cp 30
	ret nz
	ld a,(wBalladeVolleyServe)
	or a
	jr nz,@complain
	ld a,(wBalladeVolleyScore+1)
	cp VOLLEY_WIN
	ret nc
	dec a
	add a
	ld c,a
	call getRandomNumber
	and $01
	add c
	add <TX_5c51
	ld c,a
	ld b,>TX_5c51
	jp showText

; Mauvaise joueuse : une réplique pour le premier point de Link, une pour le deuxième, puis une des autres au
; hasard, jamais deux fois de suite la même ; la balle de match : rien, TX_5b12 arrive
@complain:
	ld a,(wBalladeVolleyScore)
	cp VOLLEY_WIN
	ret nc
	ld e,Interaction.var32
	dec a
	cp $02
	jr c,++
-
	call getRandomNumber
	and $0f
	cp (@complaintsEnd-@complaints)/2-2
	jr nc,-
	add $02
	ld c,a
	ld a,(de)
	cp c
	jr z,-
	ld a,c
++
	ld (de),a
	ld hl,@complaints
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	jp showText

@complaints:
	.dw TX_5aa8 TX_5aa9 TX_5aaa TX_5aab TX_5aac TX_5ade TX_5c25 TX_5c26 TX_5c27 TX_5cbf TX_5cf7 TX_5cf8
@complaintsEnd:

@next:
	ld bc,TX_5b12
	ld a,(wBalladeVolleyScore)
	cp VOLLEY_WIN
	jr nc,+
	ld bc,TX_5b13
	ld a,(wBalladeVolleyScore+1)
	cp VOLLEY_WIN
	jp c,@serve
+
	ld a,$06
	ld (wBalladeVolleyState),a
	jp showText

@over:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wBalladeVolleyScore)
	cp VOLLEY_WIN
	jr c,@leave
	; Link a gagné : elles viennent à côté de lui
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld a,$08
	ld (wBalladeVolleyState),a
	ld e,Interaction.var30
	ld a,240
	ld (de),a
	ret

; Le double bisou : d'un côté,
; de l'autre, deux cœurs s'envolent, sa vie se remplit
@kiss:
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	ld a,(hl)
	jr z,@leave
	ld c,$09
	cp 110
	jr z,@heart
	ld c,-$09
	cp 80
	ret nz
	call @heart
	ld a,TREASURE_HEART_REFILL
	ld c,$40
	jp giveTreasure
@heart:
	ld a,(w1Link.xh)
	add c
	ld l,a
	ld h,VOLLEY_Y-$10
	ld b,$2f
	call createFinObjectAt
	ld a,SND_GAINHEART
	jp playSound

; On rentre sur la plage, à côté de Marine ; Link y retrouve ses objets (objectLoading.s)
@leave:
	ld a,$07
	ld bc,$815c
	ld l,$37
	jp @warp

;;
; Un point pour b (1 Link, 2 Marine) : le score, et il servira
volleyPoint:
	ld hl,wBalladeVolleyScore
	ld a,b
	dec a
	jr z,+
	inc hl
+
	inc (hl)
	xor $01
	ld (wBalladeVolleyServe),a
	ld a,$05
	ld (wBalladeVolleyState),a
	ld a,SND_WHISTLE
	jp playSound

;;
; Le ballon ($17) : var30-31 sa hauteur (8.8), var32 sa vitesse en hauteur (1/16 de pixel par image),
; var33-34 sa vitesse en x (8.8), var35 qui l'a touché (0 personne, 1 Link, 2 Marine), var36 le x où il
; retombera à hauteur de tête, var37 le nombre de touches, var38 l'angle, var39 l'attente du service,
; var3a un smash, var3b le temps avant qu'une deuxième touche compte, var3e-3f l'image montrée
volleyBall:
	ld a,(wBalladeVolleyState)
	or a
	jp z,interactionDelete
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	call finObjectInit
	call objectSetVisiblec1
	ld a,PALH_BALLADE_BALL
	call loadPaletteHeader
	ld h,d
	ld l,Interaction.var30
	ld b,$10
	xor a
-
	ldi (hl),a
	dec b
	jr nz,-
	ld l,Interaction.var31
	ld (hl),60
	ld l,Interaction.var39
	ld (hl),28
	jp @draw

@run:
	ld h,d
	ld l,Interaction.var3b
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
+
	ld l,Interaction.var39
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	jp @draw
+
	; la pesanteur ; hauteur += vitesse / 16 (en 8.8 : vitesse x 16)
	ld l,Interaction.var32
	dec (hl)
	dec (hl)
	ld a,(hl)
	ld c,a
	rlca
	sbc a
	ld b,a
	ld a,$04
-
	sla c
	rl b
	dec a
	jr nz,-
	ld l,Interaction.var30
	ld a,(hl)
	add c
	ldi (hl),a
	ld a,(hl)
	adc b
	ld (hl),a
	bit 7,a
	call nz,@ground
	; en x (b : où il était)
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	inc l
	ld c,(hl)
	ld l,Interaction.xh
	ld b,(hl)
	dec l
	add (hl)
	ldi (hl),a
	ld a,(hl)
	adc c
	ld (hl),a
	; les bords de l'écran : il y rebondit, moitié moins vite
	cp VOLLEY_BALL_MIN
	jr c,@leftEdge
	cp VOLLEY_BALL_MAX+1
	jr c,@inScreen
	cp $d0
	ld a,VOLLEY_BALL_MAX
	jr c,@edge
@leftEdge:			; (passé sous 0 : $d0 et plus)
	ld a,VOLLEY_BALL_MIN
@edge:
	ld (hl),a
	push af
	ld l,Interaction.var33
	xor a
	sub (hl)
	ldi (hl),a
	ld a,$00
	sbc (hl)
	ld (hl),a
	sra (hl)
	dec l
	rr (hl)
	pop af
@inScreen:
	; le filet : il s'y arrête, et retombe du côté d'où il vient
	ld c,a
	ld l,Interaction.var31
	ld a,(hl)
	cp VOLLEY_NET_HEIGHT
	jr nc,@noNet
	ld a,b
	cp VOLLEY_NET
	sbc a
	ld b,a
	ld a,c
	cp VOLLEY_NET
	sbc a
	cp b
	jr z,@noNet
	; le haut du filet : il saute par-dessus (un smash, toujours)
	ld l,Interaction.var3a
	ld a,(hl)
	ld l,Interaction.var31
	or a
	jr nz,+
	ld a,(hl)
	cp VOLLEY_NET_TAPE
	jr c,@inNet
+
	ld (hl),VOLLEY_NET_HEIGHT
	ld l,Interaction.var32
	ld (hl),$0e
	ld a,SND_CLINK
	call playSound
	jr @noNet
@inNet:
	ld a,b
	or a
	ld a,VOLLEY_NET-$0a
	jr nz,+
	ld a,VOLLEY_NET+$0a
+
	ld l,Interaction.xh
	ld (hl),a
	ld l,Interaction.var33
	xor a
	ldi (hl),a
	ld (hl),a
	ld a,SND_CLINK
	call playSound
@noNet:
	; il tourne, dans le sens où il va : la vitesse / 32
	ld h,d
	ld l,Interaction.var33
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
	; une tête dessous ? (pendant la partie)
	ld a,(wBalladeVolleyState)
	cp $04
	jr nz,@draw
	ld a,(w1Link.zh)
	cpl
	inc a
	ld c,a			; la hauteur du saut
	ld a,(w1Link.xh)
	ld b,$01
	call @head
	jr c,@draw
	ld a,(wBalladeVolleyMarineJump)
	ld c,a
	ld a,(wBalladeVolleyMarineX)
	ld b,$02
	call @head

@draw:
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	cpl
	inc a
	ld l,Interaction.zh
	ld (hl),a
	; l'image : huit huitièmes de tour, les quatre derniers la tête en bas (l'animation 7)
	ld l,Interaction.var38
	ld a,(hl)
	swap a
	rrca
	and $07
	ld b,a
	and $03
	add a
	add a
	call showRelativeTile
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

; Il touche le sable : le point est pour l'autre camp ; il rebondit encore un peu
@ground:
	ld h,d
	ld l,Interaction.var30
	xor a
	ldi (hl),a
	ldi (hl),a
	ld a,(hl)
	cpl
	inc a
	srl a
	cp $05
	jr nc,+
	xor a
+
	ldi (hl),a	; (var32)
	inc l
	sra (hl)
	dec l
	rr (hl)
	or a
	ld a,SND_BOMB_LAND
	call nz,playSound
	ld a,(wBalladeVolleyState)
	cp $04
	ret nz
	ld e,Interaction.xh
	ld a,(de)
	cp VOLLEY_NET
	ld b,$02
	jp c,volleyPoint
	dec b
	jp volleyPoint

;;
; Une tête sous le ballon ? a = son x, b = qui (1 Link, 2 Marine), c = la hauteur de son saut. Au sol, il
; faut qu'il lui tombe dessus ; en l'air, tout le corps compte, même si le ballon monte
; @param[out]	cflag	set s'il l'a touché
@head:
	ld h,d
	ld l,Interaction.xh
	ld e,a
	ld a,(hl)
	sub e
	ld e,a			; e = de combien le ballon est à droite de sa tête
	call finAbs
	bit 1,b
	jr z,+
	add $02			; (Marine a le bras un peu plus court)
+
	cp VOLLEY_REACH
	ret nc			; trop loin
	; (la cape traîne sous lui)
	call @capeOpen
	ld l,Interaction.var31
	ld a,(hl)
	jr z,+
	add $08
+
	add $04
	sub c
	jr c,@noHead
	cp $14
	jr c,+
	cp $1c
	ret nc			; trop haut
	call @capeOpen
	scf
	ccf
	ret z
+
	inc c
	dec c
	jr nz,+
	cp $07
	jr c,@noHead		; à ses pieds
	ld l,Interaction.var32
	bit 7,(hl)
	jr z,@noHead
+
	ld l,Interaction.var35
	ld a,(hl)
	cp b
	jr nz,@fair
	; sa deuxième touche de suite, quand il retombe : le point est pour l'autre
	ld l,Interaction.var32
	bit 7,(hl)
	jr z,@noHead
	ld l,Interaction.var3b
	ld a,(hl)
	or a
	jr nz,@noHead
	ld a,b
	xor $03
	ld b,a
	call volleyPoint
	ld h,d
	ld l,Interaction.var32
	ld (hl),$10
	scf
	ret
@noHead:
	and a
	ret

@fair:
	ld (hl),b
	ld l,Interaction.var37
	inc (hl)
	ld l,Interaction.var3b
	ld (hl),20
	ld a,c
	ld l,Interaction.var31
	ld c,(hl)		; (la hauteur du ballon)
	ld l,Interaction.var3a
	ld (hl),$00
	cp VOLLEY_SMASH
	jr nc,@@smash
	; il remonte d'autant moins qu'il est pris haut : toujours à l'écran
	ld a,c
	sub $0a
	jr nc,+
	xor a
+
	srl a
	cpl
	add $41			; ($40 - a)
	ld l,Interaction.var32
	ld (hl),a
	ld a,c
	cp 20
	ld c,$08
	jr c,+
	inc c
+
	ld a,SND_JUMP
	jr @@launch
@@smash:
	; en haut de son saut : un smash, juste au-dessus du filet
	inc (hl)
	call @capeOpen
	jr z,+
	ld a,c
	cp VOLLEY_CAPE_SMASH
	jr nc,@@cape
+
	ld a,72
	sub c
	cp 20
	jr nc,+
	ld a,20
+
	ld c,$0e
	jr +++
@@cape:
	; pris plus haut encore, grâce à la Cape : il fond droit sur le sable, l'écran tremble
	ld a,$08
	ld (wScreenShakeCounterY),a
	ld a,62
	sub c
	jr nc,+
	xor a
+
	ld c,$11
+++
	ld l,Interaction.var32
	ld (hl),a
	ld a,SND_STRIKE
@@launch:
	call playSound
	; où il va tomber : Link, selon l'endroit de sa tête ; Marine, au hasard
	ld a,b
	dec a
	jr nz,+
	ld a,e
	add VOLLEY_REACH
	srl a
	ld hl,@linkTargets
	jr ++
+
	call getRandomNumber
	and $07
	ld hl,@marineTargets
++
	rst_addAToHl
	ld a,(hl)
	; la vitesse : la distance x 4 (une cloche : 64 images de vol), x 7 (un smash : 37 images), x 8,5
	; (à la Cape : 30 images)
	ld h,d
	ld l,Interaction.xh
	sub (hl)
	ld b,$00		; b = le sens (bit 7 : vers la gauche) ; la distance peut dépasser 127
	jr nc,+
	cpl
	inc a
	ld b,$80
+
	push de
	ld e,a
	ld d,$00
	ld hl,$0000
	push bc
-
	add hl,de
	dec c
	jr nz,-
	pop bc
	srl h
	rr l
	bit 7,b
	jr z,+
	ld a,l
	cpl
	ld l,a
	ld a,h
	cpl
	ld h,a
	inc hl
+
	ld a,e			; la distance
	ld b,h
	ld c,l
	pop de
	ld h,d
	ld l,Interaction.var33
	ld (hl),c
	inc l
	ld (hl),b
	; à hauteur de tête : tout le chemin
	bit 7,b
	jr z,+
	cpl
	inc a
+
	ld l,Interaction.xh
	add (hl)
	ld l,Interaction.var36
	ld (hl),a
	scf
	ret

;;
; @param	b	Qui (1 Link, 2 Marine)
; @param[out]	zflag	nz : c'est Link, la cape ouverte (bc, de, hl gardés)
@capeOpen:
	bit 1,b
	jr nz,+
	ld a,(wLinkInAir)
	and $20
	ret
+
	xor a
	ret

; De l'arrière de la tête de Link à l'avant
@linkTargets:
	.db $5c $60 $64 $68 $6d $72 $77 $7b $7f $83 $87 $8b $8f $92
@marineTargets:
	.db $0f $15 $1b $22 $28 $2e $35 $3e

;;
; Montre l'image a (en tuiles) de l'objet, en relatif : le jeu recale oamTileIndexBase selon la place des
; images en mémoire vidéo. var3e l'image montrée. Rend h = d
showRelativeTile:
	ld h,d
	ld l,Interaction.var3e
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ret

finAbs:
	bit 7,a
	ret z
	cpl
	inc a
	ret

;;
; Marine sur le terrain ($18) : elle lit où le ballon va tomber (en se trompant un peu), y court après un
; temps de réaction, et parfois saute pour smasher (plus souvent quand Link mène).
; var31 où elle en est de son saut, var32 son temps de réaction, var33 où elle va, var34 la dernière touche
; vue, var35 1 : elle va smasher, var36 où le ballon va tomber, d'après elle
; Link a gagné : elle va lui faire un bisou
volleyMarine:
	ld a,(wBalladeVolleyState)
	or a
	jr nz,+
	ld (wBalladeVolleyMarineJump),a
	jp interactionDelete
+
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	ld e,Interaction.var33
	ld a,VOLLEY_MARINE_SERVE
	ld (de),a
+
	call findVolleyBall
	jp nz,@move
	ld b,h
	; une nouvelle touche ?
	ld l,Interaction.var37
	ld a,(hl)
	ld h,d
	ld l,Interaction.var34
	cp (hl)
	jr z,@wait
	ld (hl),a
	or a
	jr z,@wait
	ld h,b
	ld l,Interaction.var35
	ld a,(hl)
	cp $02
	jr z,@home
	; Link l'a renvoyé : où il va tomber, à peu près
	ld l,Interaction.var36
	ld c,(hl)
	ld l,Interaction.var3a
	ld b,(hl)
	call getRandomNumber
	and $0f
	ld hl,@errors
	rst_addAToHl
	ld a,(hl)
	add c
	ld h,d
	ld l,Interaction.var36
	ld (hl),a
	; le temps de réagir : 10 à 17 images, 14 à 21 pour un smash
	call getRandomNumber
	and $07
	add 10
	bit 0,b
	jr z,+
	add $04
+
	ld l,Interaction.var32
	ld (hl),a
	jr @move

; Elle l'a renvoyé : elle se replace, pas toujours au même endroit
@home:
	call getRandomNumber
	and $0f
	add VOLLEY_MARINE_SERVE-$08
	ld h,d
	ld l,Interaction.var33
	ld (hl),a
	ld l,Interaction.var35
	ld (hl),$00
	jr @move

@wait:
	; personne n'y a encore touché : c'est peut-être à elle de servir
	ld h,b
	ld l,Interaction.var35
	ld a,(hl)
	or a
	jr nz,+
	ld h,d
	ld l,Interaction.var33
	ld (hl),VOLLEY_MARINE_SERVE
	jr @move
+
	ld h,d
	ld l,Interaction.var32
	ld a,(hl)
	or a
	jr z,@move
	dec (hl)
	jr nz,@move
	ld l,Interaction.var36
	ld a,(hl)
	ld l,Interaction.var33
	ld (hl),a
	; (sur un smash, elle garde les pieds au sol)
	ld h,b
	ld l,Interaction.var3a
	ld a,(hl)
	or a
	ld h,d
	jr nz,@move
	; un smash ? 6 fois sur 16, une de plus par point de Link
	ld a,(wBalladeVolleyScore)
	add $06
	ld c,a
	call getRandomNumber
	and $0f
	cp c
	jr nc,@move
	ld l,Interaction.var35
	ld (hl),$01
	; (elle le prendra plus haut, avant qu'il arrive : un peu plus près du filet)
	ld l,Interaction.var33
	ld a,(hl)
	sub $0a
	ld (hl),a

@move:
	ld h,d
	ld a,(wBalladeVolleyState)
	cp $08
	jr z,@kiss
	cp $05
	jr nc,@still
	ld l,Interaction.var33
	ld a,(hl)
	cp VOLLEY_MARINE_MIN
	jr nc,+
	ld a,VOLLEY_MARINE_MIN
+
	cp VOLLEY_MARINE_MAX
	jr c,+
	ld a,VOLLEY_MARINE_MAX
+
@goTo:
	call volleyWalk
	jr z,@still
	call volleyWalkPose
	jr @pose
; (à droite de Link)
@kiss:
	ld a,(w1Link.xh)
	add $0b
	jr @goTo
@still:
	ld a,$02
@pose:
	ld b,a
	ld a,(wBalladeVolleyState)
	cp $05
	jr nz,@jump
	; un point : si c'est le sien, elle saute de joie
	ld a,(wBalladeVolleyServe)
	or a
	jr nz,@jump
	ld l,Interaction.var31
	ld a,(hl)
	or a
	jr nz,@jump
	inc (hl)

@jump:
	ld l,Interaction.xh
	ld a,(hl)
	ld (wBalladeVolleyMarineX),a
	push bc
	call @jumpHeight
	pop bc
	ld (wBalladeVolleyMarineJump),a
	cpl
	inc a
	ld h,d
	ld l,Interaction.zh
	ld (hl),a
	ld a,b
	ld b,$00
	jp humanShow

; @param[out]	a	la hauteur de son saut
@jumpHeight:
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	or a
	jr nz,@inAir
	; au sol : elle saute quand elle a prévu un smash, qu'elle est en place, et que le ballon arrive en haut
	; de sa cloche : elle le prend en haut de son saut
	ld l,Interaction.var35
	ld a,(hl)
	or a
	ret z
	call findVolleyBall
	ld a,$00
	ret nz
	ld l,Interaction.var32
	ld a,(hl)
	add 6
	cp 22			; (de -6 à 15)
	ld a,$00
	ret nc
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	ld l,Interaction.xh
	sub (hl)
	call finAbs
	cp $04
	ld a,$00
	ret nc
	ld l,Interaction.var35
	ld (hl),a
	ld l,Interaction.var31
	inc (hl)
	ret
@inAir:
	inc (hl)
	ld bc,@jumpTable-1
	add c
	ld c,a
	jr nc,+
	inc b
+
	ld a,(bc)
	cp $ff
	ret nz
	xor a
	ld (hl),a
	ret

@jumpTable:
	.db 2 5 8 10 13 15 17 19 21 23 25 27 28 30 31 32 34 35 35 36
	.db 37 37 38 38 39 39 39 39 38 38 38 37 37 36 35 34 33 32 31 29
	.db 28 26 24 23 21 19 16 14 12 9 7 4 1 $ff

; Elle se trompe un peu : 3 fois sur 16, assez pour rater une cloche
@errors:
	.db 0 0 1 $ff 2 $fe 3 $fd 4 $fc 5 $fa 6 $f3 13 $f2

;;
; @param[out]	h	Le ballon ; zflag set s'il y en a un
findVolleyBall:
	ld h,$d2
-
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,+
	inc l
	ld a,(hl)
	cp $17
	ret z
+
	inc h
	ld a,h
	cp $e0
	jr c,-
	or a
	ret

;;
; L'objet va vers x = a, un pixel par image ; z : il y est
volleyWalk:
	ld h,d
	ld l,Interaction.xh
	cp (hl)
	ret z
	jr c,+
	inc (hl)
	ret nz
	dec (hl)	; (jamais : x = $ff)
+
	dec (hl)
	or d
	ret

; Les deux pas du profil : l'image 2 ou 3
volleyWalkPose:
	ld a,(wFrameCounter)
	rrca
	rrca
	rrca
	and $01
	add $02
	ret


;;
; Zelda, l'arbitre ($2d) : sur sa
; chaise haute, elle suit le ballon des yeux ; à chaque point, elle se tourne vers celui qui marque. Link a
; gagné : elle vient lui faire un bisou, à sa gauche
volleyUmpire:
	ld a,(wBalladeVolleyState)
	or a
	jp z,interactionDelete
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	ld a,PALH_ZELDA
	call loadPaletteHeader
+
	ld a,(wBalladeVolleyState)
	cp $08
	jr z,@kiss
	cp $05
	jr nc,@point
	call findVolleyBall
	jr nz,@front
	ld l,Interaction.xh
	ld a,(hl)
	cp VOLLEY_NET-$0c
	jr c,@left
	cp VOLLEY_NET+$0c
	jr nc,@right
@front:
	xor a
	ld b,a
	jp humanShow
@point:
	ld a,(wBalladeVolleyServe)
	or a
	jr z,@right
@left:
	ld b,$00
	jr +
@right:
	ld b,$01
+
	ld a,$02
	jp humanShow

@kiss:
	ld a,(w1Link.xh)
	sub $0b
	call volleyWalk
	ld b,a			; (le x où elle va)
	jr nz,+
	; arrivée derrière lui : elle descend sur la ligne
	ld l,Interaction.yh
	ld a,(hl)
	cp VOLLEY_Y
	jr z,@right
	inc (hl)
	call volleyWalkPose
	ld b,$01
	jp humanShow
+
	call volleyWalkPose
	ld b,$00
	jp humanShow

;;
; Un cœur du bisou ($2f) : il monte en se balançant, puis disparaît. var30 le temps qui reste
volleyHeart:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	call objectSetVisiblec0
	ld h,d
	ld l,Interaction.var30
	ld (hl),64
+
	ld h,d
	ld l,Interaction.var30
	dec (hl)
	jp z,interactionDelete
	ld a,(hl)
	rrca
	ret c
	ld l,Interaction.yh
	dec (hl)
	and $0f
	cp $08
	ld l,Interaction.xh
	jr c,+
	inc (hl)
	ret
+
	dec (hl)
	ret

;;
; Un chiffre du score ($2e), en haut dans son coin : à gauche Link (vert), à droite Marine (orange). Quand
; il change, il clignote. var30 le temps qui reste à clignoter, var31 le chiffre montré
volleyDigit:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call finObjectInit
	ld e,Interaction.xh
	ld a,(de)
	cp VOLLEY_NET
	jr c,+
	ld h,d
	ld l,Interaction.oamFlagsBackup
	ld a,$03
	ldi (hl),a
	ld (hl),a
+
	ld e,Interaction.xh
	ld a,(de)
	cp VOLLEY_NET
	ld a,(wBalladeVolleyScore)
	jr c,+
	ld a,(wBalladeVolleyScore+1)
+
	ld b,a
	ld h,d
	ld l,Interaction.var31
	cp (hl)
	jr z,+
	ld (hl),a
	dec l
	ld (hl),60
	ld a,b
	add a
	call showRelativeTile
+
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	or a
	ret z
	dec (hl)
	ld a,(hl)
	ld l,Interaction.visible
	set 7,(hl)
	and $08
	ret z
	res 7,(hl)
	ret


; ==================================================================================================
; Marine suit Link partout après la fin, avec son épée :
; $19 Marine qui suit, $1a (plus utilisé : followRoomLoad la fait venir dans chaque
; salle), $1b son coup d'épée. wBalladeMarineFollow : 1 quand elle suit Link.
; ==================================================================================================

;;
; Elle arrive avec Link dans la salle ($1a)
followSpawner:
	ld a,(wBalladeMarineFollow)
	or a
	jp z,interactionDelete
	ld a,(w1Link.yh)
	ld h,a
	ld a,(w1Link.xh)
	ld l,a
	ld b,$19
	call createFinObjectAt
	jp interactionDelete

;;
; Marine qui suit Link ($19) : elle marche vers lui quand il s'éloigne ; quand l'épée de Link sort,
; elle frappe aussi ($1b) ; quand Link ne fait rien, elle chante. Chez elle (3:2a), elle reste là.
; var30 son attente entre deux coups, var31 sa direction (0 bas, 1 haut, 2 gauche, 3 droite) ; ses
; poses de DX : humanShow
follower:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @follow
	.dw @atHome

@init:
	ld a,(wBalladeMarineFollow)
	or a
	jp z,interactionDelete
	; l'écran défile encore : Link n'est pas à sa place (chez elle, elle se retrouvait dans le mur d'en face, sans
	; son texte)
	ld a,(wScrollMode)
	and $01
	ret z
	; (dans l'eau, si Link nage : ses images de nage, code/ages/balladeNage.s)
	call followPlace
	callab balladeEpee.startSheet
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectSetVisiblec2
	; chez elle (sa maison, 3:2a) : elle reste là, Link reviendra la chercher sur la plage
	ld a,(wActiveGroup)
	cp $03
	ret nz
	ld a,(wActiveRoom)
	cp $2a
	ret nz
	xor a
	ld (wBalladeMarineFollow),a
	call interactionIncState
	ld h,d
	; par l'ouverture, depuis chez Tarkin : pas sur Link, dans le mur ; dans la pièce, devant lui
	ld l,Interaction.xh
	ld a,(hl)
	cp $90
	jr c,+
	ld (hl),$78
+
	; elle chantera dans quelques secondes
	ld l,Interaction.var34
	ld (hl),$01
	ld bc,TX_5b25
	jp showText

@follow:
	ld a,(wBalladeMarineFollow)
	or a
	jp z,@home
	ld a,(wTextIsActive)
	or a
	ret nz
	call @ringOnBeach
	ret c
	call @bombThrow
	ret c
	call @idle
	callab balladeParole.alone
	jpab balladeEpee.follow

; Sur sa plage (1:5c), les quatre anneaux des jeux gagnés : elle donne sa bague (islandMarine le fait quand on lui
; parle ; ici, elle suit Link). stunCounter : depuis combien de temps elle est là ;
; $ff : c'est fait
; @param[out]	cflag	c : elle la donne
@ringOnBeach:
	ld a,(wActiveRoom)
	cp $5c
	jr nz,@@no
	ld a,(wActiveGroup)
	dec a
	jr nz,@@no
	ld a,(wBalladeVolleyState)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ld b,a
	ld a,(wPaletteThread_mode)
	or b
	ld b,a
	ld a,(wLinkInAir)
	or b
	jr nz,@@no
	; (une seconde après l'arrivée : le nom de l'île d'abord)
	ld h,d
	ld l,Interaction.stunCounter
	ld a,(hl)
	cp 60
	jr nc,+
	inc (hl)
	jr @@no
+
	inc a
	jr z,@@no
	call islandMarine@allRings
	jr nz,@@no
	ld e,Interaction.stunCounter
	ld a,$ff
	ld (de),a
	ld bc,TX_5b72
	call showText
	ld a,BALLADE_EASTER_RING
	ld bc,TREASURE_OBJECT_RING_2d
	call balladeRingReward
	scf
	ret
@@no:
	or a
	ret

; La bombe que Link tenait (Select, balladeMarine.checkBombPower) : elle la prend, la lève au-dessus de sa
; tête et la lance, aussi loin que la mouette l'emportait, devant Link (dans son axe à lui : les énigmes
; du Coffre à Jouets restent les mêmes), par-dessus tout.
; var3d : la bombe (l'octet haut de son adresse ; 0 : rien) ; substate : 0 début, 1 elle la prend, 2 elle la
; lève, 3 la bombe vole ; var32 la direction de Link (4 : vers le haut, en vue de côté), var33-var34 où la
; bombe doit tomber ; counter1 le temps.
; @param[out]	cflag	c : elle est occupée
@bombThrow:
	ld e,Interaction.var3d
	ld a,(de)
	or a
	ret z
	; toujours une bombe, pas en train d'exploser ?
	ld h,a
	ld l,Item.enabled
	ldi a,(hl)
	or a
	jr z,@@over
	ld a,(hl)
	cp ITEM_BOMB
	jr nz,@@over
	ld l,Item.var2f
	bit 4,(hl)
	jr nz,@@over
	; tant qu'elle la porte ou qu'elle vole, elle ne tombe pas
	ld l,Item.speedZ
	xor a
	ldi (hl),a
	ld (hl),a
	ld e,Interaction.substate
	ld a,(de)
	rst_jumpTable
	.dw @@start
	.dw @@take
	.dw @@lift
	.dw @@fly

@@over:
	ld h,d
	xor a
	ld l,Interaction.var3d
	ld (hl),a
	ld l,Interaction.substate
	ld (hl),a
	ld l,Interaction.zh
	ld (hl),a
	scf
	ret

@@start:
	call stopSinging
	ld h,d
	ld l,Interaction.substate
	inc (hl)
	ld l,Interaction.counter1
	ld (hl),30
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	ld a,(w1Link.direction)
	jr z,+
	ld a,$04
+
	ld e,Interaction.var32
	ld (de),a
	add a
	ld hl,@@reach
	rst_addAToHl
	ld a,(wRoomEdgeY)
	ld c,a
	ld a,(w1Link.yh)
	call @@target
	ld e,Interaction.var33
	ld (de),a
	inc hl
	ld a,(wRoomEdgeX)
	ld c,a
	ld a,(w1Link.xh)
	call @@target
	ld e,Interaction.var34
	ld (de),a
	; elle se tourne du même côté
	ld e,Interaction.var32
	ld a,(de)
	add a
	ld hl,@@poses
	rst_addAToHl
	ldi a,(hl)
	ld b,(hl)
	call humanShow
	scf
	ret

; La bombe vient au-dessus de sa tête
@@take:
	ld h,d
	ld l,Interaction.yh
	ld b,(hl)
	ld l,Interaction.xh
	ld c,(hl)
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	jr z,+
	ld a,b
	sub 14
	ld b,a
+
	call @@bombToward
	push af
	ld a,$f2
	call @@setHeight
	pop af
	jr z,+
	call interactionDecCounter1
	jr nz,@@busy
	call @@getBomb
	ld l,Item.yh
	ld (hl),b
	ld l,Item.xh
	ld (hl),c
+
	ld h,d
	ld l,Interaction.substate
	inc (hl)
	ld l,Interaction.counter1
	ld (hl),12
@@busy:
	scf
	ret

; Elle prend son élan
@@lift:
	call @@getBomb
	ld a,$f0
	call @@setHeight
	call interactionDecCounter1
	jr nz,@@busy
	ld h,d
	ld l,Interaction.substate
	inc (hl)
	ld l,Interaction.counter1
	ld (hl),$00
	ld a,SND_THROW
	call playSound
	scf
	ret

; La bombe vole, quatre pixels par image, en cloche ; Marine a sauté pour la lancer
@@fly:
	ld h,d
	ld l,Interaction.counter1
	inc (hl)
	ld a,(hl)
	cp 12
	jr c,+
	ld a,12
+
	ld hl,@@hop
	rst_addAToHl
	ld a,(hl)
	ld e,Interaction.zh
	ld (de),a
	ld h,d
	ld l,Interaction.var33
	ldi a,(hl)
	ld c,(hl)
	ld b,a
	call @@bombToward
	jp z,@@over
	; sa hauteur : 12 + (le temps passé * celui qui reste) / 8
	push hl
	ld l,Item.yh
	ld a,(hl)
	sub b
	call finAbs
	ld e,a
	ld l,Item.xh
	ld a,(hl)
	sub c
	call finAbs
	cp e
	jr nc,+
	ld a,e
+
	srl a
	srl a
	ld b,a
	ld e,Interaction.counter1
	ld a,(de)
	ld c,a
	xor a
	inc b
-
	add c
	jr nc,+
	ld a,$ff
	jr ++
+
	dec b
	jr nz,-
++
	srl a
	srl a
	srl a
	add 12
	cpl
	inc a
	pop hl
	call @@setHeight
	scf
	ret

; @param	a	La hauteur de la bombe (h) ; vue de côté : aucune, elle s'ajouterait à sa place à chaque image
@@setHeight:
	ld l,Item.zh
	ld (hl),a
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	ret z
	ld (hl),$00
	ret

@@getBomb:
	ld e,Interaction.var3d
	ld a,(de)
	ld h,a
	ret

; La bombe avance vers un point, quatre pixels par image sur chaque axe
; @param	bc	Le point (y, x)
; @param[out]	h	La bombe
; @param[out]	zflag	z : elle y est
@@bombToward:
	call @@getBomb
	ld l,Item.xh
	ld a,(hl)
	ld e,c
	call @@step
	ld (hl),a
	ld l,Item.yh
	ld a,(hl)
	ld e,b
	call @@step
	ld (hl),a
	cp b
	ret nz
	ld l,Item.xh
	ld a,(hl)
	cp c
	ret

; a va vers e, de quatre au plus
@@step:
	cp e
	ret z
	jr c,+
	sub e
	cp $04
	jr c,++
	add e
	sub $04
	ret
+
	push bc
	ld b,a
	ld a,e
	sub b
	cp $04
	ld a,b
	pop bc
	jr c,++
	add $04
	ret
++
	ld a,e
	ret

; Un point devant Link, dans la salle (à huit pixels du bord au moins)
; @param	a	Où est Link sur cet axe
; @param	hl	De combien
; @param	c	Le bord de la salle
@@target:
	bit 7,(hl)
	jr nz,+
	add (hl)
	jr c,@@edge
	ld b,a
	ld a,c
	sub $08
	cp b
	ret c
	ld a,b
	ret
@@edge:
	ld a,c
	sub $08
	ret
+
	add (hl)
	jr nc,+
	cp $08
	ret nc
+
	ld a,$08
	ret

; Jusqu'où (y, x) : Link regarde en haut, à droite, en bas, à gauche ; vue de côté : au-dessus de lui
@@reach:
	.db -BALLADE_CARRY_FRAMES*2, 0
	.db 0, BALLADE_CARRY_FRAMES*2
	.db BALLADE_CARRY_FRAMES*2, 0
	.db 0, -BALLADE_CARRY_FRAMES*2
	.db -BALLADE_CARRY_FRAMES*3, 0
; Sa pose (humanShow) : de dos, de profil vers la droite, de face, de profil vers la gauche, de dos
@@poses:
	.db $01 $00, $02 $01, $00 $00, $02 $00, $01 $00
; Son petit saut
@@hop:
	.db $00 $fd $fb $f9 $f8 $f7 $f7 $f8 $f9 $fb $fd $ff $00

; Quand Link ne fait rien (10 secondes sans bouger ni toucher un bouton), elle chante ; dès qu'il
; bouge, elle s'arrête. var38-var39 : où était Link ; var3a-var3b : depuis combien de temps
@idle:
	call singNotes
	ld a,(wGameKeysPressed)
	or a
	jr nz,@busy
	ld h,d
	ld l,Interaction.var38
	ld a,(w1Link.yh)
	cp (hl)
	jr nz,@busy
	inc l
	ld a,(w1Link.xh)
	cp (hl)
	jr nz,@busy
	ld l,Interaction.var3a
	inc (hl)
	jr nz,+
	inc l
	inc (hl)
+
	ld l,Interaction.var3b
	ld a,(hl)
	cp >600
	ret c
	dec l
	ld a,(hl)
	cp <600
	ret c
	; Dans un donjon, sa Ballade couperait la musique : elle se tait ; au Palais Givré, elle chante la mélodie
	; du palais (code/ages/balladeChante.s)
	ld a,(wDungeonIndex)
	inc a
	jp z,startSinging
	cp $08
	ret nz
	; (et une pause entre deux chansons)
	ld h,d
	ld l,Interaction.var3a
	xor a
	ldi (hl),a
	ld (hl),a
	jpab balladeChante.hum
@busy:
	ld h,d
	ld l,Interaction.var38
	ld a,(w1Link.yh)
	ldi (hl),a
	ld a,(w1Link.xh)
	ldi (hl),a
	xor a
	ldi (hl),a
	ld (hl),a
	jp stopSinging

; Chez elle : elle reste là, et chante de temps en temps
@atHome:
	ld a,(wTextIsActive)
	or a
	ret nz
	jp islandSinging

@home:
	call stopSinging
	; elle rentre chez elle (un nuage)
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	ld l,Interaction.xh
	ld l,(hl)
	ld h,a
	call createFinPuffAt
	jp interactionDelete

;;
; Marine arrive avec Link dans la salle (appelé au chargement des objets de chaque salle, quand elle
; le suit : code/objectLoading.s), juste derrière lui
followRoomLoad:
	; (la salle du tuto du contre parfait, 3:2e : elle attend au club)
	ld a,(wActiveGroup)
	cp $03
	jr nz,+
	ld a,(wActiveRoom)
	cp $2e
	ret z
+
	ld a,(w1Link.yh)
	ld h,a
	ld a,(w1Link.xh)
	ld l,a
	ld b,$19
	jp createFinObjectAt

;;
; Coincée loin de Link : un nuage, elle réapparaît derrière lui
followTeleport:
	call @puff
	call followPlace
@puff:
	ld e,Interaction.yh
	ld a,(de)
	ld h,a
	ld e,Interaction.xh
	ld a,(de)
	ld l,a
	jp createFinPuffAt

;;
; Arrivée derrière Link : elle attend ; pendant qu'elle chante, sa pose (code/ages/balladeChante.s) ; après, de face
followRest:
	ld a,(wBalladeChanteVoice)
	or a
	jr z,+
	jpab balladeChante.pose
+
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret nz
	ld e,Interaction.var3e
	ld a,(de)
	cp 4*4
	ret c
	xor a
	ld b,a
	jp humanShow

;;
; Marine se place derrière Link (à sa première image dans la salle : au chargement de la salle, Link
; n'est pas encore à sa place)
followPlace:
	ld a,(w1Link.direction)
	and $03
	add a
	ld hl,@behind
	rst_addAToHl
	ld a,(w1Link.yh)
	add (hl)
	ld b,a
	inc hl
	ld a,(w1Link.xh)
	add (hl)
	ld c,a
	; derrière lui, c'est hors de l'écran (en entrant par le bord) : sur lui
	ld a,(wRoomEdgeY)
	dec a
	cp b
	jr c,+
	ld a,(wRoomEdgeX)
	dec a
	cp c
	jr c,+
	; dans l'eau (s'il ne nage pas), un trou ou un mur : sur lui aussi
	callab balladeEpee.checkPlace
	ld a,b
	inc a
	jr nz,++
+
	ld a,(w1Link.yh)
	ld b,a
	ld a,(w1Link.xh)
	ld c,a
++
	ld h,d
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	jpab balladeEpee.placed

@behind:
	.db $10 $00, $00 $f0, $f0 $00, $00 $10	; Link regarde en haut, à droite, en bas, à gauche

;;
; Un coffre de boussole ou de carte (on les a d'office) donne 10 rubis (moins d'argent) ; après la fin, un coffre
; qui donne un objet déjà eu (pas une clé, des rubis ni un quart de cœur) aussi
; @param	bc	Le contenu du coffre (le trésor, son sous-type) ; modifié
postGameChest:
	ld a,b
	or a
	ret z
	cp TREASURE_RUPEES
	ret z
	cp TREASURE_HEART_PIECE
	ret z
	cp TREASURE_SMALL_KEY
	ret z
	cp TREASURE_BOSS_KEY
	ret z
	; la boussole et la carte : on les a déjà (objectLoading.s), toujours des rubis à la place
	cp TREASURE_COMPASS
	jr z,@rupees
	cp TREASURE_MAP
	jr z,@rupees
	push bc
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	pop bc
	ret z
	ld a,b
	push bc
	call checkTreasureObtained
	pop bc
	ret nc
@rupees:
	ld bc,TREASURE_OBJECT_RUPEES_02
	ret


;;
; Marine chante la Ballade du Poisson-Rêve (MUS_TITLESCREEN : la Ballade chantée par Marine) ; des
; notes s'envolent. var35 la musique d'avant, var36 elle chante, var37 le temps avant la note
startSinging:
	; (une musique choisie avec Zelda : elle l'écoute, elle ne la coupe pas)
	ld a,(wBalladeSong)
	or a
	ret nz
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	ld a,(wActiveMusic)
	ld e,Interaction.var35
	ld (de),a
	; (la musique en cours : en changeant d'écran, le jeu remet celle de l'écran)
	ld a,MUS_TITLESCREEN
	ld (wActiveMusic),a
	jp playSound

stopSinging:
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	; de nouveau de face
	ld b,a
	call humanShow
	ld e,Interaction.var35
	ld a,(de)
	ld (wActiveMusic),a
	jp playSound

; Pendant qu'elle chante : elle se balance (singPose) ; une note qui s'envole, de temps en temps
singNotes:
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret z
	call singPose
	ld h,d
	ld l,Interaction.var37
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	ld (hl),40
	call getRandomNumber
	and $01
	ld bc,$f800
	jp objectCreateFloatingMusicNote

;;
; Pendant qu'elle chante, elle se balance comme dans DX (MarinCreditsSpriteVariants 8, 8, 8, 9, 10,
; 10, 10, 9 : penchée, droite, penchée de l'autre côté, droite ; 16 images chacune)
singPose:
	ld a,(wFrameCounter)
	swap a
	and $07
	ld hl,@sway
	rst_addAToHl
	ld c,(hl)
	jpab balladeChante.stance

@sway:
	.db $00 $00 $00 $02 $04 $04 $04 $02

;;
; Marine humaine (spr_marine_human, tools/make_marine_dx.py : ses poses de Link's Awakening DX) :
; montre l'image a (humanShowC : c ; 0 de face, 1 de dos, 2-3 de profil vers la gauche, 4-5 elle chante, 7 le bras tendu), retournée
; si b = 1 (l'animation 5 d'INTERAC_BALLADE_CREUSE). En relatif : le jeu recale oamTileIndexBase
; selon la place des images en mémoire vidéo. var3e l'image montrée (4 x l'image), var3f retournée
humanShowC:
	ld a,c
humanShow:
	add a
	add a
	ld h,d
	ld l,Interaction.var3e
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ld l,Interaction.var3f
	ld a,(hl)
	cp b
	ret z
	ld (hl),b
	ld a,b
	or a
	jr z,+
	ld a,$05
+
	jp interactionSetAnimation

;;
; Marine sur son île : de temps en temps, elle chante (var33-var34 : le temps qui reste avant de
; chanter, ou de s'arrêter)
islandSinging:
	call singNotes
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	inc l
	or (hl)
	jr nz,@wait
	; le moment de chanter, ou de s'arrêter
	ld e,Interaction.var36
	ld a,(de)
	or a
	jr nz,@stop
	call startSinging
	ld h,d
	ld l,Interaction.var33
	ld (hl),<600
	inc l
	ld (hl),>600
	ret
@stop:
	call stopSinging
	; la prochaine fois : dans 20 à 40 secondes
	call getRandomNumber
	and $07
	add $05
	ld h,d
	ld l,Interaction.var34
	ld (hl),a
	dec l
	ld (hl),$00
	ret
@wait:
	ld l,Interaction.var33
	ld a,(hl)
	sub $01
	ldi (hl),a
	ld a,(hl)
	sbc $00
	ld (hl),a
	ret
