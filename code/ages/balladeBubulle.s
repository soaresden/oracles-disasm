; ==================================================================================================
; BALLADE: le club de plongée (INTERAC_MARINE $0c, 3:24) : Marine sort de la tunique, parle, et y retourne :
; - Ganon vu sans la Master Sword : elle demande de l'aide à Bulle (« Bubulle... On a un souci »), qui répond ;
; - Link remonte de la Fosse sans l'épée, à bout de souffle ou égaré : elle l'encourage (en entier la première fois) ; s'il
;   la cherche, elle le met ensuite sur la piste : ce qu'il a vu chez Bulle (les flèches de la salle d'entraînement) ;
; - il remonte avec la Master Sword : il la brandit (reveal : la lumière converge vers la lame, puis elle explose de
;   partout), et Marine n'en revient pas.
; Bulle parle d'abord, s'il le faut (la syncope, le tuto du contre parfait : balladeObjects.surfInstructor).
; var30-31 : la suite des textes ; var32-33 : où elle vole (y, x) ; var34 = 1 : Link brandit l'épée, elle sautille de joie
; var35 : l'épée brandie (l'objet INTERAC_TREASURE : l'octet haut de son adresse) ; var36 : les éclairs qui restent
; var37 = 1 : un éclair passe, les palettes sont à remettre après lui ; var38 : l'étincelle suivante de l'aura
; ==================================================================================================
main:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @wait
	.dw @out
	.dw @next
	.dw @reading
	.dw @back
	.dw reveal@spin
	.dw reveal@gather
	.dw reveal@burst

@wait:
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ld b,a
	ld a,(wPaletteThread_mode)
	or b
	ret nz
	ld a,(wScrollMode)
	and $01
	ret z
	ld a,GLOBALFLAG_BALLADE_SYNCOPE
	call checkGlobalFlag
	ret nz
	; (Bulle emmène Link au tuto : elle attend)
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call checkGlobalFlag
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_CONTRE_PRET
	call checkGlobalFlag
	jr z,+
	call quest
	ld a,b
	or a
	ret z
+
	ld a,GLOBALFLAG_BALLADE_PRISON
	call checkGlobalFlag
	jp nz,interactionDelete

	ld a,GLOBALFLAG_BALLADE_LEGENDE
	call checkGlobalFlag
	jr z,+
	ld a,GLOBALFLAG_BALLADE_LEGENDE
	call unsetGlobalFlag
	ld a,GLOBALFLAG_BALLADE_RATE
	call unsetGlobalFlag
	jp reveal
+
	ld a,(wSwordLevel)
	cp $03
	jp nc,interactionDelete
	ld a,GLOBALFLAG_BALLADE_RATE
	call checkGlobalFlag
	jr z,@checkGanon
	ld a,GLOBALFLAG_BALLADE_RATE
	call unsetGlobalFlag
	ld a,GLOBALFLAG_BALLADE_COURAGE
	call checkGlobalFlag
	jr nz,@again
	ld a,GLOBALFLAG_BALLADE_COURAGE
	call setGlobalFlag
	ld bc,@failed
	jr @nextToLink
@again:
	call quest
	ld a,b
	or a
	ld bc,@failedAgain
	jr z,@nextToLink
	; (le tuto fait : les flèches, il les a vues ; sinon, Bulle attend Link)
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call checkGlobalFlag
	ld bc,@clue
	jr nz,@nextToLink
	ld a,GLOBALFLAG_BALLADE_PLUS_TARD
	call checkGlobalFlag
	ld bc,@bulleWaits
	jr nz,@nextToLink
	ld bc,@failedAgain
@nextToLink:
	ld a,(w1Link.yh)
	sub $08
	ld h,a
	ld a,(w1Link.xh)
	add $14
	ld l,a
	jr @start

@checkGanon:
	ld a,(wGroup5RoomFlags+$c7)
	and $20
	jp z,interactionDelete
	ld a,GLOBALFLAG_BALLADE_BUBULLE
	call checkGlobalFlag
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_BUBULLE
	call setGlobalFlag
	ld bc,@help
	ldhl $44, $54		; à côté de Bulle

; @param	bc	la suite des textes
; @param	hl	où elle vole (y, x)
@start:
	push hl
	ld h,d
	ld l,Interaction.var30
	ld (hl),c
	inc l
	ld (hl),b
	pop bc
	inc l
	ld (hl),b
	inc l
	ld (hl),c
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	ld a,DIR_UP
	ld (w1Link.direction),a
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	ld h,d
	ld l,Interaction.state
	ld (hl),$01
	ld l,Interaction.counter1
	ld (hl),40
	ld l,Interaction.zh
	ld (hl),-$08
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ld a,$03		; en vol
	call interactionSetAnimation
	call puff
	ld a,SND_BALLADE_GULL
	call playSound
	jp objectSetVisible80

; L'épée a parlé : Marine sort
@legendTalk:
	ld bc,@legend
	jr @nextToLink

@out:
	call fly
	call interactionDecCounter1
	ret nz
	jp interactionIncState

@next:
	call fly
	ld h,d
	ld l,Interaction.var30
	ld c,(hl)
	inc l
	ld b,(hl)
-
	ld a,(bc)
	inc bc
	or a
	jr z,@leave
	; le vinaigre : seulement si Link a dérouillé son épée
	cp <TX_5cdf
	jr nz,+
	ld a,(wSwordLevel)
	cp $02
	jr c,-
	ld a,<TX_5cdf
+
	ld (hl),b
	dec l
	ld (hl),c
	ld c,a
	cp <TX_5ce1
	ld a,SND_BALLADE_GULL
	call nz,playSound
	ld b,>TX_5cdf
	call showText
	jp interactionIncState

@leave:
	ld l,Interaction.state
	ld (hl),$04
	ld l,Interaction.var32
	ld a,(w1Link.yh)
	ldi (hl),a
	ld a,(w1Link.xh)
	ld (hl),a
	ld a,SND_BALLADE_GULL
	jp playSound

@reading:
	call fly
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	ret

; Dans la tunique
@back:
	call fly
	ret nz
	call puff
	xor a
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	jp interactionDelete

@help:
	.db <TX_5cde, <TX_5cdf, <TX_5ce0, <TX_5ce1, <TX_5ce2, $00
@failed:
	.db <TX_5ce3, $00
@failedAgain:
	.db <TX_5ce4, $00
@clue:
	.db <TX_5cf5, $00
@bulleWaits:
	.db <TX_5cf6, $00
@legend:
	.db <TX_5ce5, <TX_5ce6, <TX_5ce7, $00

;;
puff:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_PUFF
	jp objectCopyPosition

;;
; Elle bat des ailes et va vers (var32, var33), un pixel par image dans chaque sens
; @param[out]	zflag	z : elle y est
fly:
	call interactionAnimate
	ld h,d
	ld l,Interaction.var34
	ld a,(hl)
	or a
	jr z,+
	; de joie
	ld a,(wFrameCounter)
	and $08
	sub $10
	ld l,Interaction.zh
	ld (hl),a
	call aura
	ld h,d
+
	ld e,Interaction.var32
	ld l,Interaction.yh
	call @step
	ld b,a
	inc e
	ld l,Interaction.xh
	call @step
	or b
	ret

; @param[out]	a	0 : arrivée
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

; ==================================================================================================
; Link brandit la Master Sword : le coup tournoyant et la lame au-dessus de sa tête (INTERAC_TREASURE, comme pour le
; vinaigre), la lumière qui converge vers elle, puis trois éclairs blancs, des rayons et des éclats dans toutes les
; directions, comme l'épée de la maison des coquillages de Link's Awakening. La lumière est dorée et blanche (palettes 6
; et 7 des sprites, chargées ici : personne d'autre ne s'en sert au club).
; ==================================================================================================
.define SPARKLE_GOLD $06
.define SPARKLE_WHITE $07

reveal:
	call loadLightPalettes
	ld h,d
	ld l,Interaction.state
	ld (hl),$05
	ld l,Interaction.counter1
	ld (hl),80
	ld l,Interaction.var34
	ld (hl),$01
	call interactionSetAlwaysUpdateBit
	ld a,$91
	ld (wDisabledObjects),a
	ld (wMenuDisabled),a
	call getFreeInteractionSlot
	ret nz
	ld e,Interaction.var35
	ld a,h
	ld (de),a
	ld (hl),INTERAC_TREASURE
	inc l
	ld (hl),TREASURE_SWORD
	inc l
	ld (hl),$05
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ret

@spin:
	call interactionDecCounter1
	ret nz
	ld (hl),110
	call interactionIncState
	ld a,SND_ENERGYTHING
	call playSound
	call swordPosition
	ld a,90
	jp createEnergySwirlGoingIn

@gather:
	call aura
	call interactionDecCounter1
	ret nz
	inc (hl)
	ld l,Interaction.var36
	ld (hl),$03
	jp interactionIncState

; Trois éclairs, un toutes les 24 images
@burst:
	; l'éclair est passé : les palettes exactes (le fondu s'arrête un cran trop clair)
	ld a,(wPaletteThread_mode)
	ld h,d
	ld l,Interaction.var37
	or a
	jr nz,+
	or (hl)
	jr z,+
	ld (hl),$00
	call clearPaletteFadeVariablesAndRefreshPalettes
+
	call aura
	call interactionDecCounter1
	ret nz
	ld (hl),24
	ld l,Interaction.var36
	ld a,(hl)
	or a
	jr z,@done
	dec (hl)
	jr nz,+
	ld l,Interaction.counter1
	ld (hl),60
+
	push af
	ld l,Interaction.var37
	ld (hl),$01
	call fastFadeinFromWhite
	; (l'écran tremble en largeur seulement : en hauteur, une ligne d'une autre salle se verrait sous la barre)
	ld a,20
	ld (wScreenShakeCounterX),a
	ld a,SND_BIG_EXPLOSION
	call playSound
	call swordPosition
	pop af
	push af
	ld a,20
	jr nz,+
	ld a,70			; les derniers rayons durent jusqu'à l'arrivée de Marine
+
	call createEnergySwirlGoingOut
	pop af
	; huit éclats en étoile (décalés d'un éclair à l'autre), qui durent un éclair ; les dorés vont plus loin
	and $01
	add a
	ld c,a
-
	push bc
	call getFreeInteractionSlot
	pop bc
	ret nz
	ld (hl),INTERAC_SPARKLE
	inc l
	ld (hl),$0a
	inc l
	ld (hl),SPARKLE_WHITE	; [var03]
	ld l,Interaction.counter1
	ld (hl),22
	ld l,Interaction.speed
	ld (hl),SPEED_200
	bit 2,c
	jr z,+
	ld (hl),SPEED_300
	ld l,Interaction.var03
	ld (hl),SPARKLE_GOLD
+
	ld l,Interaction.angle
	ld (hl),c
	push bc
	call swordPosition
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	pop bc
	ld a,c
	add $04
	ld c,a
	cp $20
	jr c,-
	ret

@done:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	jp main@legendTalk

;;
; @param[out]	bc	le milieu de la lame, au-dessus de Link (y, x)
swordPosition:
	ld a,(w1Link.yh)
	sub $12
	ld b,a
	ld a,(w1Link.xh)
	sub $04
	ld c,a
	ret

;;
; L'aura, à chaque image tant que Link brandit l'épée : la lame luit, et des étincelles dorées et blanches jaillissent
; tout autour d'elle : une toutes les 2 images (pas juste avant les éclairs, ni entre eux : la place des objets va aux
; éclats) ; une toutes les 4 images quand Marine est là (le texte qui s'écrit prend déjà presque tout le temps)
aura:
	call shine
	ld h,d
	ld l,Interaction.state
	ld a,(hl)
	ld b,$03
	cp $05
	jr c,@spark
	push af
	call lightBeads
	pop af
	ld h,d
	ld l,Interaction.counter1
	ld b,$01
	cp $06
	jr nz,+
	ld a,(hl)
	cp 24
	jr nc,@spark
	ret
+
	ld l,Interaction.var36
	ld a,(hl)
	or a
	ret nz
@spark:
	ld a,(wFrameCounter)
	and b
	ret nz
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_SPARKLE
	ld e,Interaction.var38
	ld a,(de)
	inc a
	ld (de),a
	ld l,Interaction.var03
	ld (hl),SPARKLE_GOLD
	rrca
	jr c,+
	ld (hl),SPARKLE_WHITE
+
	rlca
	; trois huitièmes de tour à chaque fois, à quelques pixels près
	ld e,a
	add a
	add e
	and $07
	push hl
	ld hl,@around
	rst_addDoubleIndex
	call swordPosition
	ldi a,(hl)
	add b
	ld b,a
	ld a,(hl)
	add c
	ld c,a
	call getRandomNumber
	pop hl
	ld e,a
	and $07
	sub $04
	add b
	ld l,Interaction.yh
	ld (hl),a
	ld a,e
	swap a
	and $07
	sub $04
	add c
	ld l,Interaction.xh
	ld (hl),a
	ret

; Autour de la lame (y, x), sans cacher le visage de Link (la cinquième est à sa pointe)
@around:
	.db $ec, $00
	.db $f2, $0c
	.db $ff, $10
	.db $0c, $11
	.db $f6, $00
	.db $0c, $ef
	.db $ff, $f0
	.db $f2, $f4

;;
; La lame luit : blanche et dorée 4 images sur 16
shine:
	ld e,Interaction.var35
	ld a,(de)
	or a
	ret z
	ld h,a
	ld l,Interaction.id
	ld a,(hl)
	cp INTERAC_TREASURE
	ret nz
	ld l,Interaction.oamFlagsBackup
	ldi a,(hl)
	ld b,a
	ld a,(wFrameCounter)
	and $0c
	jr nz,+
	ld a,b
	or SPARKLE_WHITE
	ld b,a
+
	ld (hl),b
	ret

;;
; Les gouttes de lumière qui vont vers la lame ou qui en partent (createEnergySwirl) : blanches au bord doré, pas bleues
lightBeads:
	ld hl,(FIRST_PART_INDEX<<8) | Part.id
-
	ld a,(hl)
	cp PART_BLUE_ENERGY_BEAD
	jr nz,+
	ld l,Part.oamFlagsBackup
	ld a,SPARKLE_WHITE
	ldi (hl),a
	ld (hl),a
	ld l,Part.id
+
	inc h
	ld a,h
	cp LAST_PART_INDEX+1
	jr c,-
	ret

;;
; Les palettes 6 et 7 des sprites : l'or, puis le blanc
loadLightPalettes:
	ld a,($ff00+R_SVBK)
	push af
	ld a,:w2TilesetSprPalettes
	ld ($ff00+R_SVBK),a
	ld hl,w2TilesetSprPalettes+6*8
	ld bc,@palettes
-
	ld a,(bc)
	inc bc
	ldi (hl),a
	ld a,l
	cp <(w2TilesetSprPalettes+8*8)
	jr nz,-
	pop af
	ld ($ff00+R_SVBK),a
	ld hl,hDirtySprPalettes
	set 6,(hl)
	set 7,(hl)
	ret

@palettes:
	m_RGB16 $1f $1f $1f
	m_RGB16 $1f $17 $03
	m_RGB16 $1f $1f $0f
	m_RGB16 $1f $1f $1f

	m_RGB16 $1f $1f $1f
	m_RGB16 $1f $1f $1f
	m_RGB16 $1f $1f $0f
	m_RGB16 $1f $16 $06

;;
; Link cherche-t-il la Master Sword (Marine l'a demandée à Bulle), ou l'a-t-il ? Le tuto du contre parfait attend.
; @param[out]	b	0 : non
quest:
	ld b,$01
	ld a,(wSwordLevel)
	cp $03
	ret nc
	ld a,GLOBALFLAG_BALLADE_BUBULLE
	call checkGlobalFlag
	ret nz
	dec b
	ret
