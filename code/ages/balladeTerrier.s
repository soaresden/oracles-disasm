; ==================================================================================================
; BALLADE: le Terrier des Serpents (donjon facultatif, index $0b, salles 4:d0-d7 ; le
; Gantelet des Âmes). Voir story/salles/terrier.txt.
;
; - Le Gantelet des âmes ($0d), sur son socle (4:d1) : A devant, Link le prend (bit 0 de
;   wBalladeSoulState). Ensuite, chaque ennemi battu laisse une âme ($0b) qui vole jusqu'à Link :
;   le gantelet l'absorbe (wBalladeSouls). Une jarre ($0e), dans le coin de l'écran, se remplit.
; - Le contrôleur de chaque salle ($0a) : les âmes des ennemis qui meurent ; les ennemis qui
;   reviennent toujours (@config) ; les portes des âmes (le volet du haut, $07) qui s'ouvrent à 20, 30
;   et 40 âmes ; dans l'arène (4:d7), à 64 âmes, le boss. Les serpents (ENEMY_ROPE), neuf à la fois, sont gris (la
;   palette 7) et tiennent deux coups d'épée.
; - Le boss ($0c) : une machine de guerre, possédée par un fantôme.
;   Elle danse :
;   cinq morceaux de la série, des flèches ($27) qui montent vers quatre cibles ($28) ; voir plus
;   bas. Cinq manches gagnées : elle explose ; le gantelet absorbe l'âme du fantôme : une relique,
;   le Bracelet des Âmes (bit 1 de wBalladeSoulState ; l'épée gardée chargée aspire les cœurs). La première fois, Bulle
;   montre comment s'en servir (balladeLecon.s) ; puis Link revient à l'entrée du Terrier (pas tout le chemin à l'envers).
; ==================================================================================================

.define TERRIER_DOOR1		20	; les âmes de chaque porte : les serpents, les fantômes, l'antichambre
.define TERRIER_DOOR2		30
.define TERRIER_DOOR3		40
.define TERRIER_BOSS_SOULS	64	; les âmes qu'il faut pour que le boss apparaisse
.define TERRIER_BOSS_HP		12
.define TERRIER_GHOST_HP	3
.define TERRIER_RESPAWN		100	; un ennemi revient toutes les 100 images (s'il en manque)
.define TERRIER_SNAKE_RESPAWN	30	; un serpent, plus vite
.define TERRIER_SNAKE_MAX	9	; combien de serpents à la fois (il y a 16 emplacements d'ennemis)
.define TERRIER_SNAKE_MARINE	6	; ... quand Marine suit Link (la salle en a huit en arrivant)
.define TERRIER_SNAKE_HP	4	; un serpent : deux coups d'épée (l'épée L-1 enlève 2)

.define SOUL_RANGE		60	; le Bracelet des Âmes : jusqu'où il prend les ennemis
.define SOUL_BEAT		120	; ... un cœur toutes les deux secondes
.define SOUL_HEART		4	; ... un cœur : ce qu'un ennemi perd et ce que Link gagne, en quarts
.define SOUL_RISE		16	; ... il monte un peu, puis il vole

;;
; Le contrôleur d'une salle du Terrier (d = le contrôleur). var31 l'ennemi qui revient, var32
; combien au plus, var33 la porte des âmes (0 : pas de porte), var34-var35 les ennemis déjà
; comptés (un bit par emplacement), var36 le texte de la porte est dit, var37 le boss est là, var38 le temps
; avant qu'un ennemi revienne
controller:
	ld e,Interaction.state
	ld a,(de)
	or a
	jp nz,@run

	inc a
	ld (de),a
	ld a,PALH_TERRIER
	call loadPaletteHeader
	ld a,PALH_TERRIER_SNAKES
	call loadPaletteHeader
	; La configuration de la salle
	ld a,(wActiveRoom)
	ld b,a
	ld hl,@config
-
	ldi a,(hl)
	cp $ff
	jr z,@configDone
	cp b
	jr z,+
	inc hl
	inc hl
	inc hl
	inc hl
	jr -
+
	ld e,Interaction.var31
	ldi a,(hl)
	ld (de),a
	inc e
	ldi a,(hl)
	cp TERRIER_SNAKE_MAX
	jr nz,+
	; (Marine se bat aussi : moins de serpents, le jeu garde sa vitesse)
	ld a,(wBalladeMarineFollow)
	or a
	ld a,TERRIER_SNAKE_MAX
	jr z,+
	push hl
	call @twoLess
	pop hl
	ld e,Interaction.var32
	ld a,TERRIER_SNAKE_MARINE
+
	ld (de),a
	inc e
	ldi a,(hl)
	ld (de),a
	ld a,(hl)
	ld e,Interaction.var38
	ld (de),a
	ld e,Interaction.counter1
	ld (de),a
@configDone:
	; (la salle de la statue : deux serpents de moins aussi, quand Marine est là)
	ld a,(wActiveRoom)
	cp $d3
	jr nz,+
	ld a,(wBalladeMarineFollow)
	or a
	call nz,@twoLess
+
	; La jarre des âmes, si Link a le gantelet
	ld a,(wBalladeSoulState)
	rrca
	jr nc,+
	ld b,$0e
	call createTerrierObject
+
	; L'arène, une fois le boss battu : plus d'ennemis
	ld a,(wActiveRoom)
	cp $d7
	jr nz,+
	ld a,(wBalladeSoulState)
	bit 1,a
	jr z,+
	ld e,Interaction.var31
	xor a
	ld (de),a
+
	ret

;;
; Deux serpents de moins (ils viennent d'être posés, pas encore réglés)
@twoLess:
	ld h,FIRST_ENEMY_INDEX
	ld c,$02
-
	ld l,Enemy.enabled
	ldi a,(hl)
	or a
	jr z,+
	ld a,(hl)
	cp ENEMY_ROPE
	jr nz,+
	push hl
	ld l,Enemy.enabled
	ld b,$40
	call clearMemory
	ld hl,wNumEnemies
	dec (hl)
	pop hl
	dec c
	ret z
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	ret

@texts:
	; (les serpents gris dès qu'ils sont là, même pendant que l'écran défile)
	call @snakes
	; Les textes en arrivant (la salle prête) : l'entrée (une fois), l'arène (une fois)
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	cpl
	and $01
	ret nz
	; (le nom du donjon d'abord : balladeRefaire.entrance)
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	ld a,(wActiveRoom)
	cp $d0
	ld b,$04
	ld hl,TX_5a18
	jr z,@onceText
	cp $d7
	ld b,$08
	ld hl,TX_5a1b
	ret nz
	ld a,(wBalladeSoulState)
	bit 1,a
	ret nz
@onceText:
	ld a,(wBalladeSoulState)
	and b
	ret nz
	ld a,(wBalladeSoulState)
	or b
	ld (wBalladeSoulState),a
	ld b,h
	ld c,l
	jp showText

@run:
	cp $01
	jr z,@texts
	ld a,(wTextIsActive)
	or a
	ret nz
	; (une image sur deux chacun)
	ld a,(wFrameCounter)
	rrca
	push af
	call c,@snakes
	pop af
	call nc,@absorb
	call @respawn
	call @gate
	ld a,(wActiveRoom)
	cp $d7
	ret nz
	jp @arena

;;
; Les serpents du Terrier : gris (la palette 7, PALH_TERRIER_SNAKES ; pas la 6 : une statue qu'on pousse y met ses
; couleurs, objectMimicBgTile) et solides (TERRIER_SNAKE_HP), une fois qu'ils sont initialisés (Enemy.state non
; nul ; la palette 7 dit qu'ils sont déjà réglés)
@snakes:
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp ENEMY_ROPE
	jr nz,+
	ld l,Enemy.state
	ld a,(hl)
	or a
	jr z,+
	ld l,Enemy.oamFlagsBackup
	ld a,(hl)
	and $07
	cp $07
	jr z,+
	ld a,(hl)
	or $07
	ldi (hl),a		; oamFlagsBackup, puis oamFlags
	ld (hl),a
	ld l,Enemy.health
	ld (hl),TERRIER_SNAKE_HP
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	ret

;;
; Les âmes : chaque ennemi qui meurt laisse une âme, si Link a le gantelet. (Un ennemi battu
; disparaît aussitôt : on guette le nuage qu'il laisse, PART_ENEMY_DESTROYED, une âme par nuage.)
@absorb:
	ld a,(wBalladeSoulState)
	rrca
	ret nc
	; h = l'emplacement ; (de), c : son octet dans var34-var35, son bit
	ld h,FIRST_PART_INDEX
	ld e,Interaction.var34
	ld c,$01
@nextSlot:
	ld l,Part.enabled
	ld a,(hl)
	or a
	jr z,@clear
	inc l
	ld a,(hl)
	cp PART_ENEMY_DESTROYED
	jr nz,@clear
	; déjà compté ?
	ld a,(de)
	ld b,a
	and c
	jr nz,@next
	ld a,b
	or c
	ld (de),a
	; une âme, là où il est tombé
	push hl
	push bc
	push de
	ld l,Part.yh
	ld a,(hl)
	ld l,Part.xh
	ld l,(hl)
	ld h,a
	ld b,$0b
	call createTerrierObjectAt
	pop de
	pop bc
	pop hl
	jr @next
@clear:
	ld a,c
	cpl
	ld b,a
	ld a,(de)
	and b
	ld (de),a
@next:
	rlc c
	jr nc,+
	inc e
+
	inc h
	ld a,h
	cp FIRST_PART_INDEX+$10
	jr c,@nextSlot
	ret

;;
; Les ennemis qui reviennent toujours (s'il en manque)
@respawn:
	ld e,Interaction.var31
	ld a,(de)
	or a
	ret z
	ld c,a			; c = l'ennemi
	; combien en vie ?
	ld b,$00
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp c
	jr nz,+
	ld l,Enemy.health
	ld a,(hl)
	or a
	jr z,+
	inc b
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	ld e,Interaction.var32
	ld a,(de)
	cp b
	ret z
	ret c
	; un de moins : il revient dans un moment
	call interactionDecCounter1
	ret nz
	ld e,Interaction.var38
	ld a,(de)
	ld (hl),a
	; contre un mur, loin de Link
	call getRandomNumber
	and $03
	ld b,a
	ld a,(w1Link.yh)
	cp $58
	ld a,b
	jr nc,+			; Link en bas : en haut
	or $04			; Link en haut : en bas
+
	add a
	ld hl,@corners
	rst_addAToHl
	ldi a,(hl)
	ld b,a
	ld a,(hl)
	ld c,a
	push bc
	call getFreeEnemySlot
	pop bc
	ret nz
	ld e,Interaction.var31
	ld a,(de)
	ldi (hl),a		; l'ennemi
	ld (hl),$00		; sous-type
	ld l,Enemy.yh
	ld (hl),b
	ld l,Enemy.xh
	ld (hl),c
	; un nuage là où il apparaît
	ld h,b
	ld l,c
	ld b,$10		; (sous-type inutilisé : seulement le nuage)
	jp createTerrierPuffAt

@corners:
	.db $28 $28, $28 $58, $28 $98, $28 $c8	; en haut
	.db $88 $28, $88 $58, $88 $98, $88 $c8	; en bas

;;
; La porte des âmes (le volet du haut, $07) : elle s'ouvre quand le gantelet a assez d'âmes ; sinon,
; en entrant, la porte dit combien il en faut
@gate:
	ld e,Interaction.var33
	ld a,(de)
	or a
	ret z
	ld b,a
	ld a,(wRoomLayout+$07)
	cp $78
	ret nz
	; (Link arrive par cette porte, d'en haut : elle s'ouvre)
	ld a,(w1Link.yh)
	cp $18
	jr c,+
	ld a,(wBalladeSouls)
	cp b
	jr c,@notEnough
+
	ld c,$07
	ld a,$a0
	call setTile
	ld a,SND_SOLVEPUZZLE
	jp playSound
@notEnough:
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	; (combien il en manque encore, en BCD, pour \num1)
	ld a,(wBalladeSouls)
	cpl
	inc a
	add b
	call hexToDec
	ld (wTextNumberSubstitution),a
	xor a
	ld (wTextNumberSubstitution+1),a
	ld bc,TX_5a1a
	jp showText

;;
; L'arène : à TERRIER_BOSS_SOULS âmes, les ennemis s'en vont et le boss apparaît
@arena:
	ld e,Interaction.var37
	ld a,(de)
	or a
	ret nz
	ld a,(wBalladeSoulState)
	bit 1,a
	ret nz
	ld a,(wBalladeSouls)
	cp TERRIER_BOSS_SOULS
	ret c
	ld a,$01
	ld (de),a
	ld e,Interaction.var31
	xor a
	ld (de),a
	; les ennemis : en fumée
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,+
	push hl
	ld l,Enemy.yh
	ld a,(hl)
	ld l,Enemy.xh
	ld l,(hl)
	ld h,a
	call createTerrierPuffAt
	pop hl
	ld l,Enemy.enabled
	ld (hl),$00
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	; le boss, au milieu en haut
	ld hl,$4078
	ld b,$0c
	call createTerrierObjectAt
	ld a,SND_STRONG_POUND
	call playSound
	ld a,$20
	call setScreenShakeCounter
	ld bc,TX_5a1c
	jp showText

; salle, l'ennemi qui revient, combien au plus, la porte des âmes (0 : pas de porte), tous les combien
@config:
	.db $d2, ENEMY_ROPE,  TERRIER_SNAKE_MAX, TERRIER_DOOR1, TERRIER_SNAKE_RESPAWN
	.db $d4, ENEMY_GHINI, 2,                 TERRIER_DOOR2, TERRIER_RESPAWN
	.db $d6, ENEMY_KEESE, 3,                 TERRIER_DOOR3, TERRIER_RESPAWN
	.db $d7, ENEMY_ROPE,  TERRIER_SNAKE_MAX, 0,             TERRIER_SNAKE_RESPAWN
	.db $ff


;;
; Crée un objet du Terrier à la position du contrôleur... (b = son sous-type)
createTerrierObject:
	ld hl,$0808
;;
; Crée un objet du Terrier (b = son sous-type) à la position h (y), l (x)
; @param[out]	zflag	nz : plus de place, pas d'objet
createTerrierObjectAt:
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
	xor a
	ret

;;
; Un nuage de fumée à la position h (y), l (x)
createTerrierPuffAt:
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


;;
; a (0-99) -> a en BCD
hexToDec:
	ld b,$00
-
	cp 10
	jr c,+
	sub 10
	inc b
	jr -
+
	ld c,a
	ld a,b
	swap a
	or c
	ret


;;
; La première image d'un objet du Terrier : son dessin, visible
terrierObjectInit:
	ld e,Interaction.state
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	call interactionInitGraphics
	jp objectSetVisible82

;;
; a -> |a| (signé)
terrierAbs:
	bit 7,a
	ret z
	cpl
	inc a
	ret


;;
; Une âme ($0b) : elle vole jusqu'à Link (2 pixels par image), et le gantelet l'absorbe
soul:
	call terrierObjectInit
	ld a,(wTextIsActive)
	or a
	ret nz
	call soulFly
	ret nc
	ld hl,wBalladeSouls
	ld a,(hl)
	cp 99
	jr nc,+
	inc (hl)
+
	ld a,SND_GETSEED
	call playSound
	jp interactionDelete

;;
; L'objet (d) vole vers Link, deux pixels à la fois
; @param[out]	cflag	c : il y est
soulFly:
	ld h,d
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	call @step
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	call @step
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	sub (hl)
	call terrierAbs
	cp $06
	ret nc
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	sub (hl)
	call terrierAbs
	cp $06
	ret

; (hl) va vers a : deux pixels (un seul s'il est à un pixel)
@step:
	sub (hl)
	ret z
	jr c,@minus
	cp $01
	jr z,+
	inc (hl)
+
	inc (hl)
	ret
@minus:
	cp $ff
	jr z,+
	dec (hl)
+
	dec (hl)
	ret


;;
; Le Gantelet des âmes ($0d) sur son socle : A devant, Link le prend
gauntlet:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@waitA
	ld a,(wBalladeSoulState)
	rrca
	jp c,interactionDelete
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
@waitA:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	ld hl,wBalladeSoulState
	set 0,(hl)
	call objectUnmarkSolidPosition
	ld e,Interaction.start
	call objectRemoveFromAButtonSensitiveObjectList
	ld a,SND_GETITEM
	call playSound
	ld b,$0e
	call createTerrierObject
	ld bc,TX_5a19
	call showText
	jp interactionDelete


;;
; La jarre des âmes ($0e) : fixe à l'écran (en haut à droite), elle se remplit ; pleine à chaque
; porte des âmes et pour le boss (@steps). var30 : le dessin de la jarre vide
jar:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	inc a
	ld (de),a
	call interactionInitGraphics
	call objectSetVisible80
	ld e,Interaction.oamTileIndexBase
	ld a,(de)
	ld e,Interaction.var30
	ld (de),a
+
	ldh a,(<hCameraY)
	add $18
	ld e,Interaction.yh
	ld (de),a
	ldh a,(<hCameraX)
	add $90
	ld e,Interaction.xh
	ld (de),a
	; Combien de pas franchis ? Quatre par porte
	ld a,(wBalladeSouls)
	ld hl,@steps
	ld b,$ff
-
	inc b
	cp (hl)
	inc hl
	jr nc,-
	ld a,b
	cp $10
	ld a,$04
	jr nc,++
	ld a,b
	and $03
++
	add a
	add a
	ld b,a
	ld e,Interaction.var30
	ld a,(de)
	add b
	ld e,Interaction.oamTileIndexBase
	ld (de),a
	ret

@steps:
	.db TERRIER_DOOR1/4, TERRIER_DOOR1/2, TERRIER_DOOR1*3/4, TERRIER_DOOR1
	.db (TERRIER_DOOR1*3+TERRIER_DOOR2)/4, (TERRIER_DOOR1+TERRIER_DOOR2)/2, (TERRIER_DOOR1+TERRIER_DOOR2*3)/4, TERRIER_DOOR2
	.db (TERRIER_DOOR2*3+TERRIER_DOOR3)/4, (TERRIER_DOOR2+TERRIER_DOOR3)/2, (TERRIER_DOOR2+TERRIER_DOOR3*3)/4, TERRIER_DOOR3
	.db (TERRIER_DOOR3*3+TERRIER_BOSS_SOULS)/4, (TERRIER_DOOR3+TERRIER_BOSS_SOULS)/2, (TERRIER_DOOR3+TERRIER_BOSS_SOULS*3)/4, TERRIER_BOSS_SOULS
	.db $ff


; ==================================================================================================
; Le boss ($0c) : la machine possédée, en grand, au fond de l'arène : 7 x 5 briques du décor
; (tools/make_rex.py) qui sortent de l'ombre quand elle apparaît. Puis elle danse :
; le mégamedley (music/medley.txt : la Berceuse de Zelda, la Ballade de la Déesse, le Chant des Tempêtes, la
; Vallée Gerudo, Lorule Castle), d'une traite. Des flèches ($27) montent vers les quatre cibles grises ($28,
; en haut de l'écran) ; la croix dans la bonne direction quand une flèche touche sa cible (à
; DANSE_WINDOW images près) = coup juste. Une faute : la voix du thème se tait (NR51) jusqu'au prochain coup
; juste.
; La jauge de rythme, sur le sol, à droite (quatre briques, JAUGE_BRICK ; ses 16 tuiles, à la place des lettres
; des textes : aucun texte pendant la danse) : elle monte d'un cran à chaque coup juste, descend de
; 3 ou 4 à chaque faute (balladeDanseSongs). Vide : Link perd un cœur (jamais le dernier quart) et la chanson reprend à son
; début. Chaque chanson finie : la machine a mal, la suivante est déjà là, son titre s'affiche dans la barre
; d'état ; au bouquet final, elle explose.
; Le temps : wBalladeRhythmClock (compté par le moteur son), compté depuis le début du medley.
;
; var30 les chansons qui restent, var31 la rangée de briques (en apparaissant, en disparaissant),
; var32 l'étape de la danse (0 Marine explique, 1 une chanson commence, 2 la danse, 3 perdu),
; var33-34 la prochaine flèche à lancer, var35-36 la prochaine à juger, var37 la jauge, var38 le thème est
; coupé, var39 les coups justes, var3a les flèches jugées,
; var3b le temps où elle reste blanche (touchée) ou les yeux fermés (un coup juste), var3c la voix du thème (NR51),
; var3d le temps où le titre reste affiché, var3e-3f le temps « maintenant » ; counter1 l'attente (perdu, l'explosion),
; counter2 la jauge affichée ($ff : à redessiner)
; ==================================================================================================

.include "data/ages/balladeDanseCharts.s"

.define REX_HP		5	; les chansons
.define REX_BRICK	$c0	; ses briques ($c0-$e2, tools/make_rex.py), 7 par rangée
.define REX_POS		$14	; la brique en haut à gauche (ligne 1, colonne 4)
.define REX_BOTTOM	$60	; (en pixels : le bas, la gauche, la droite de la machine)
.define REX_LEFT	$40
.define REX_RIGHT	$b0

.define DANSE_WINDOW	10	; un coup juste : à 10 images près
.define DANSE_TRAVEL	62	; une flèche met 62 images à monter jusqu'à sa cible (2 pixels par image)
.define DANSE_TARGET_Y	$0a	; les cibles, à l'écran (tout en haut : la machine se voit derrière)
.define DANSE_CENTER_X	$50	; le milieu des quatre cibles (à 16 pixels l'une de l'autre)
.define DANSE_LINK_Y	$78	; Link danse ici, figé
.define DANSE_LINK_X	$78
.define DANSE_CAMERA_Y	$08	; l'écran montre la machine en entier, et Link devant elle
.define DANSE_CAMERA_X	$28
.define DANSE_GAUGE_MAX	20	; la jauge pleine
.define DANSE_GAUGE_START	10	; au début d'une chanson où l'on revient, et de la danse
.define DANSE_TITLE	150	; le titre reste 2 secondes et demie
.define JAUGE_BRICK	$e3	; ses quatre briques ($e3-$e6, tools/make_rex.py), de haut en bas
.define JAUGE_POS	$4b	; à droite de la machine (ligne 4, colonne 11)
.define JAUGE_VRAM	$9600	; ses tuiles (banque 0) : celles des lettres de la 2e ligne des textes
.define TITRE_TILE	$40
.define TITRE_VRAM	$9400	; celles de la 1re ligne : le titre de la chanson

rex:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @rise
	.dw @danse
	.dw @explode
	.dw @vanish
	.dw @relic

@init:
	call interactionIncState
	ld h,d
	ld l,Interaction.var30
	ld (hl),REX_HP
	; l'écran se cadre sur elle, jusqu'à la fin du combat
	ld l,Interaction.yh
	ld (hl),DANSE_CAMERA_Y+SCREEN_HEIGHT*16/2
	ld l,Interaction.xh
	ld (hl),DANSE_CAMERA_X+SCREEN_WIDTH*16/2
	call setCameraFocusedObject
	ld a,PALH_REX
	call loadPaletteHeader
	; Link pas dans la machine
	ld a,(w1Link.yh)
	cp REX_BOTTOM+$10
	jr nc,+
	ld a,$88
	ld (w1Link.yh),a
+
	ld a,MUS_MINIBOSS
	jp playSound

; Elle sort de l'ombre : une rangée de briques toutes les 8 images, de bas en haut
@rise:
	ld a,(wFrameCounter)
	and $07
	ret nz
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	cp $05
	jp nc,interactionIncState
	inc (hl)
	ld b,a
	ld a,$04
	sub b
	ld e,$01
	call @drawRow
	ld a,SND_STRONG_POUND
	call playSound
	ld a,$08
	jp setScreenShakeCounter

;;
; Une rangée de briques : la machine (e = 1) ou le sol (e = 0)
; @param	a	La rangée (0-4)
@drawRow:
	ld c,a
	swap a
	add REX_POS
	ld b,a			; b = la position de la première brique
	ld a,c
	add a
	add a
	add a
	sub c
	add REX_BRICK
	ld c,a			; c = sa brique
	ld a,$07
--
	push af
	push bc
	push de
	ld a,e
	or a
	ld a,c
	jr nz,+
	ld a,$a0
+
	ld c,b
	call setTile
	pop de
	pop bc
	inc b
	inc c
	pop af
	dec a
	jr nz,--
	ret

; ----- La danse -----
@danse:
	; (pendant que Marine parle : le texte prend la palette de ses yeux, la 1 ; ce texte-là ne s'en sert pas)
	ld a,(wTextIsActive)
	or a
	ld a,PALH_REX
	jp nz,loadPaletteHeader
	; touchée : elle reste blanche un instant ; un coup juste : elle ferme les yeux
	ld h,d
	ld l,Interaction.var3b
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ld a,PALH_REX
	call z,loadPaletteHeader
+
	ld e,Interaction.var32
	ld a,(de)
	rst_jumpTable
	.dw @explain
	.dw @start
	.dw @play
	.dw @lost

; Marine explique (une fois) ; Link se met face à la machine, figé
@explain:
	; (une fois l'écran en place)
	ldh a,(<hCameraY)
	cp DANSE_CAMERA_Y
	ret nz
	ldh a,(<hCameraX)
	cp DANSE_CAMERA_X
	ret nz
	ld a,SNDCTRL_STOPMUSIC
	call playSound
	ld a,(wDisabledObjects)
	or DISABLE_LINK
	ld (wDisabledObjects),a
	ld a,$01
	ld (wMenuDisabled),a
	ld a,DANSE_LINK_Y
	ld (w1Link.yh),a
	ld a,DANSE_LINK_X
	ld (w1Link.xh),a
	ld a,DIR_UP
	ld (w1Link.direction),a
	ld b,$28
	call createTerrierObject
	call @nextStep
	; (elle garde la main pendant le texte : voir @danse ; la boîte en bas : on voit la machine)
	call interactionSetAlwaysUpdateBit
	ld a,$02
	ld (wTextboxPosition),a
	ld a,TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a
	ld bc,TX_5c40
	jp showText

;;
; hl = la chanson en cours (balladeDanseSongs : 8 octets chacune)
@song:
	ld e,Interaction.var30
	ld a,(de)
	ld b,a
	ld a,REX_HP
	sub b
	add a
	add a
	add a
	ld hl,balladeDanseSongs
	rst_addAToHl
	ret

; Une chanson commence, ou reprend : le medley, pris à cet endroit ; ses flèches ; la jauge à moitié
@start:
	call @song
	ldi a,(hl)
	ld b,a			; b = la musique
	ld e,Interaction.var3c
	ldi a,(hl)
	ld (de),a
	ld e,Interaction.var3e
	ldi a,(hl)
	ld (de),a
	inc e
	ldi a,(hl)
	ld (de),a
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld e,Interaction.var33
	call @storeHl
	call @storeHl		; (var35-36 : la même)
	ld a,DANSE_GAUGE_START
	ld (de),a		; var37
	inc e
	xor a
	ld (de),a		; var38, var39, var3a
	inc e
	ld (de),a
	inc e
	ld (de),a
	ld e,Interaction.counter2
	dec a
	ld (de),a
	ld a,b
	ld (wActiveMusic),a
	di
	call playSound
	ld h,d
	ld l,Interaction.var3e
	ldi a,(hl)
	ld (wBalladeRhythmClock),a
	ld a,(hl)
	ld (wBalladeRhythmClock+1),a
	ei
	ld e,JAUGE_BRICK
	call @gaugeBricks
	call @showTitle
@nextStep:
	ld e,Interaction.var32
	ld a,(de)
	inc a
	ld (de),a
	ret

; La danse
@play:
	call @now
	call @spawn
	call @judge
	call @voices
	call @titleTimer
	call @gaugeStep
	; la jauge est vide : perdu
	ld h,d
	ld l,Interaction.var37
	ld a,(hl)
	or a
	jr z,@lose
	; la chanson suivante (ou le bouquet) a commencé : la machine a mal
	call @song
	ld bc,$000a
	add hl,bc
	ld e,Interaction.var3e
	ld a,(de)
	sub (hl)
	inc hl
	inc e
	ld a,(de)
	sbc (hl)
	ret c
	ld h,d
	ld l,Interaction.var3b
	ld (hl),30
	ld a,PALH_REX_HIT
	call loadPaletteHeader
	ld a,SND_BOSS_DAMAGE
	call playSound
	ld a,$20
	call setScreenShakeCounter
	ld h,d
	ld l,Interaction.var38
	ld (hl),$00
	ld l,Interaction.var30
	dec (hl)
	jr z,@won
	call @song
	inc hl
	ld e,Interaction.var3c
	ld a,(hl)
	ld (de),a
	jp @showTitle

; Les cinq chansons : elle explose, sur le bouquet (Link regarde)
@won:
	ld l,Interaction.state
	ld (hl),$03
	ld l,Interaction.counter1
	ld (hl),80
	ld a,$ff
	ld ($ff00+R_NR51),a
	call @hideTitle
	ld e,$00
	call @gaugeBricks
	jp @clearTargets

; Perdu : elle frappe du pied, la musique s'arrête, Link perd un cœur (jamais le dernier quart)
@lose:
	ld a,SNDCTRL_STOPMUSIC
	call playSound
	ld a,$ff
	ld ($ff00+R_NR51),a
	call @clearArrows
	call @hideTitle
	ld a,SND_STRONG_POUND
	call playSound
	ld a,SND_DAMAGE_LINK
	call playSound
	ld a,$20
	call setScreenShakeCounter
	ld a,60
	ld (w1Link.invincibilityCounter),a
	ld a,(wLinkHealth)
	sub $04
	jr z,+
	jr nc,++
+
	ld a,$01
++
	ld (wLinkHealth),a
	ld e,Interaction.counter1
	ld a,75
	ld (de),a
	jp @nextStep

; Un peu plus d'une seconde, et la chanson reprend
@lost:
	call @gaugeStep
	call interactionDecCounter1
	ret nz
	ld l,Interaction.var32
	ld (hl),$01
	ret

;;
; Les quatre briques de la jauge, de haut en bas
; @param	e	La première (JAUGE_BRICK), ou 0 : le sol
@gaugeBricks:
	ld c,JAUGE_POS
	ld b,$04
-
	push bc
	push de
	ld a,e
	or a
	jr nz,+
	ld a,$a0
+
	call setTile
	pop de
	pop bc
	ld a,c
	add $10
	ld c,a
	ld a,e
	or a
	jr z,+
	inc e
+
	dec b
	jr nz,-
	ret

;;
; La jauge affichée rejoint la vraie, un cran par image (ses 16 tuiles, tools/make_rex.py)
@gaugeStep:
	ld h,d
	ld l,Interaction.var37
	ld b,(hl)
	ld l,Interaction.counter2
	ld a,(hl)
	cp b
	ret z
	jr c,@@up
	cp $ff
	jr z,@@now
	dec a
	jr @@draw
@@up:
	inc a
	jr @@draw
@@now:
	ld a,b
@@draw:
	ld (hl),a
	push de
	add >jaugeTiles
	ld h,a
	ld l,$00
	ld de,JAUGE_VRAM
	ldbc $0f, :jaugeTiles
	call queueDmaTransfer
	pop de
	ret

;;
; Le titre de la chanson dans la barre d'état, à la place des objets et des cœurs : 16 x 2 tuiles de la liste
; des musiques (tools/make_musiques.py)
@showTitle:
	ld e,Interaction.var3d
	ld a,DANSE_TITLE
	ld (de),a
	call @song
	ld a,$06
	rst_addAToHl
	ld b,(hl)
	push de
	ldLanguagePointer @@names
	ld a,h
	add b
	ld h,a
	ld de,TITRE_VRAM
	ld b,$1f
	call queueDmaTransfer
	ld a,($ff00+R_SVBK)
	push af
	ld a,:w4StatusBarTileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4StatusBarAttributeMap
	ld b,$40
	ld a,$80
	call fillMemory
	ld hl,w4StatusBarTileMap
	ld b,$40
	call clearMemory
	ld hl,w4StatusBarTileMap+$02
	ld a,TITRE_TILE
	call @@row
	ld hl,w4StatusBarTileMap+$22
	call @@row
	pop af
	ld ($ff00+R_SVBK),a
	; (et les objets de A et B, des sprites)
	ld hl,wOam
	ld b,$10
	call clearMemory
	ld a,$01
	ld (wDontUpdateStatusBar),a
	xor a
	ld (wStatusBarNeedsRefresh),a
	ld a,UNCMP_GFXH_03
	call loadUncompressedGfxHeader
	pop de
	ret
@@names:
	Pointer3Byte musicNamesEn
	Pointer3Byte musicNamesFr
	Pointer3Byte musicNamesPt
	Pointer3Byte musicNamesDe
	Pointer3Byte musicNamesEs
@@row:
	ld b,$10
-
	ldi (hl),a
	inc a
	dec b
	jr nz,-
	ret

;;
; Le titre s'en va au bout de DANSE_TITLE images : la barre d'état revient
@titleTimer:
	ld h,d
	ld l,Interaction.var3d
	ld a,(hl)
	or a
	ret z
	dec (hl)
	ret nz
	push de
	call showStatusBar
	pop de
	ret
@hideTitle:
	ld h,d
	ld l,Interaction.var3d
	ld a,(hl)
	ld (hl),$00
	or a
	ret z
	push de
	call showStatusBar
	pop de
	ret

;;
; La voix du thème : coupée après une faute, jusqu'au prochain coup juste
@voices:
	ld e,Interaction.var38
	ld a,(de)
	or a
	ld a,$ff
	jr z,+
	ld e,Interaction.var3c
	ld a,(de)
	cpl
+
	ld ($ff00+R_NR51),a
	ret

;;
; Maintenant = l'horloge du moteur son
@now:
	di
	ld a,(wBalladeRhythmClock)
	ld c,a
	ld a,(wBalladeRhythmClock+1)
	ei
	ld h,d
	ld l,Interaction.var3e
	ld (hl),c
	inc l
	ld (hl),a
	ret

;;
; hl = l'adresse en (de) ; e avance de 2
@loadHl:
	ld a,(de)
	ld l,a
	inc e
	ld a,(de)
	ld h,a
	inc e
	ret

;;
; (de) = hl ; e avance de 2
@storeHl:
	ld a,l
	ld (de),a
	inc e
	ld a,h
	ld (de),a
	inc e
	ret

;;
; La flèche dont l'adresse est en (de) :
; @param[out]	hl	Son temps - maintenant
; @param[out]	b	Sa direction (0-3 : gauche, bas, haut, droite)
; @param[out]	cf	1 : plus de flèches
@chartDelta:
	call @loadHl
; (ou à l'adresse hl)
@deltaHl:
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld b,a
	and c
	inc a
	scf
	ret z
	push hl
	ld h,d
	ld l,Interaction.var3e
	ld a,c
	sub (hl)
	ld c,a
	inc l
	ld a,b
	sbc (hl)
	pop hl
	ld e,a			; (e : le poids fort)
	ld b,(hl)
	ld h,e
	ld l,c
	or a
	ret

;;
; Les flèches à lancer : celles qui touchent leur cible dans DANSE_TRAVEL images ou moins
@spawn:
	ld e,Interaction.var33
	call @chartDelta
	ret c
	bit 7,h
	jr nz,+			; déjà en retard : tout de suite, sur sa cible
	ld a,h
	or a
	ret nz
	ld a,l
	cp DANSE_TRAVEL+1
	ret nc
	jr ++
+
	xor a
++
	add a
	add DANSE_TARGET_Y
	ld c,a			; c = sa hauteur à l'écran
	ld a,b
	call @laneX
	ldh a,(<hCameraY)
	add c
	ld h,a
	ld b,$27
	call createTerrierObjectAt
	ret nz			; (plus de place : à la prochaine image)
	; la suivante
	ld h,d
	ld l,Interaction.var33
	ld a,(hl)
	add $03
	ldi (hl),a
	ld a,(hl)
	adc $00
	ld (hl),a
	jr @spawn

;;
; l = le x (dans la salle) de la cible a (0-3)
@laneX:
	swap a
	add DANSE_CENTER_X-24
	ld l,a
	ldh a,(<hCameraX)
	add l
	ld l,a
	ret

;;
; La flèche à juger : un appui sur la croix près d'elle, ou elle est passée. Des notes serrées sont à portée
; toutes ensemble : l'appui vaut pour la première qui a sa direction, et celles d'avant sont ratées
@judge:
	ld e,Interaction.var35
	call @chartDelta
	ret c
	call @inWindow
	jr c,@near
	bit 7,h
	jr nz,@missed		; trop tard : ratée
	ret			; (trop tôt : rien)
@near:
	ld a,(wGameKeysJustPressed)
	and BTN_UP|BTN_DOWN|BTN_LEFT|BTN_RIGHT
	ret z
	ldh (<hFF8B),a		; hFF8B = l'appui
	xor a
	ldh (<hFF8C),a		; hFF8C = les flèches qu'il saute
	ld e,Interaction.var35
	call @loadHl
@look:
	push hl
	call @deltaHl
	jr c,@wrong
	call @inWindow
	jr nc,@wrong
	ld a,b
	ld hl,@laneButtons
	rst_addAToHl
	ldh a,(<hFF8B)
	and (hl)
	jr nz,@found
	pop hl
	inc hl
	inc hl
	inc hl
	ldh a,(<hFF8C)
	inc a
	ldh (<hFF8C),a
	jr @look
@wrong:
	pop hl
	jr @missed		; la mauvaise direction : ratée
@found:
	pop hl
	push bc
-
	ldh a,(<hFF8C)
	or a
	jr z,+
	dec a
	ldh (<hFF8C),a
	call @missed
	jr -
+
	pop bc
	; juste ! la jauge monte, le thème s'entend ; la flèche disparaît
	ld h,d
	ld l,Interaction.var39
	inc (hl)
	ld l,Interaction.var38
	ld (hl),$00
	ld l,Interaction.var37
	ld a,(hl)
	cp DANSE_GAUGE_MAX
	jr nc,+
	inc (hl)
+
	ld a,b
	call @hitArrow
	; ses yeux clignotent (elle a senti le coup)
	ld h,d
	ld l,Interaction.var3b
	ld (hl),8
	ld a,PALH_REX_STUN
	call loadPaletteHeader
	jr @judged
@missed:
	; une faute : la jauge tombe (de 4, ou de 3 dans les chansons aux notes serrées), le thème se tait, Link clignote
	call @song
	ld a,$07
	rst_addAToHl
	ld b,(hl)
	ld h,d
	ld l,Interaction.var38
	ld (hl),$01
	ld l,Interaction.var37
	ld a,(hl)
	sub b
	jr nc,+
	xor a
+
	ld (hl),a
	ld a,16
	ld (w1Link.invincibilityCounter),a
@judged:
	ld h,d
	ld l,Interaction.var3a
	inc (hl)
	ld l,Interaction.var35
	ld a,(hl)
	add $03
	ldi (hl),a
	ld a,(hl)
	adc $00
	ld (hl),a
	ret

@laneButtons:
	.db BTN_LEFT, BTN_DOWN, BTN_UP, BTN_RIGHT

;;
; @param	hl	Un écart, en images
; @param[out]	cf	1 : à DANSE_WINDOW images près
@inWindow:
	ld a,l
	add DANSE_WINDOW
	ld c,a
	ld a,h
	adc $00
	ret nz
	ld a,c
	cp DANSE_WINDOW*2+1
	ret

;;
; La flèche la plus haute de la cible a disparaît (dans un petit nuage, sans bruit : la musique)
@hitArrow:
	call @laneX
	ld c,l			; c = son x
	ld b,$ff		; b = la plus haute
	ld e,$00		; e = son objet
	ld h,FIRST_INTERACTION_INDEX
-
	call @isArrow
	jr nz,+
	ld l,Interaction.xh
	ld a,(hl)
	cp c
	jr nz,+
	ld l,Interaction.yh
	ld a,(hl)
	cp b
	jr nc,+
	ld b,a
	ld e,h
+
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	ld a,e
	or a
	ret z
	ld h,a
	ld l,Interaction.yh
	ld b,(hl)
	ld l,Interaction.xh
	ld c,(hl)
	push bc
	call @deleteObject
	call getFreeInteractionSlot
	pop bc
	ret nz
	ld (hl),INTERAC_PUFF
	inc l
	ld (hl),$80		; (sans son)
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	ret

;;
; z si l'objet h est une flèche ($27)
@isArrow:
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,@notObject
	inc l
	ld a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,@notObject
	inc l
	ld a,(hl)
	cp $27
	ret

;;
; z si l'objet h est un objet de la danse de sous-type c
@isObjectC:
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,@notObject
	inc l
	ld a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,@notObject
	inc l
	ld a,(hl)
	cp c
	ret
@notObject:
	or $01
	ret

;;
; L'objet h disparaît (vidé en entier, comme le jeu)
@deleteObject:
	ld l,Interaction.enabled
	xor a
-
	ldi (hl),a
	bit 7,l
	jr z,-
	ret

;;
; Les flèches qui restent disparaissent (et les cibles)
@clearArrows:
	ld c,$27
	jr @clearObjects
@clearTargets:
	call @clearArrows
	ld c,$28
@clearObjects:
	ld h,FIRST_INTERACTION_INDEX
-
	call @isObjectC
	call z,@deleteObject
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	ret

; Elle explose : des explosions partout sur elle (blanche un instant, puis ses couleurs)
@explode:
	ld e,Interaction.counter1
	ld a,(de)
	cp 50
	ld a,PALH_REX
	call z,loadPaletteHeader
	ld a,(wFrameCounter)
	and $07
	jr nz,+
	call getRandomNumber
	and $3f
	add $18
	ld h,a
	call getRandomNumber
	and $5f
	add REX_LEFT+8
	ld l,a
	call createTerrierPuffAt
	ld a,SND_EXPLOSION
	call playSound
	ld a,$08
	call setScreenShakeCounter
+
	call interactionDecCounter1
	ret nz
	ld l,Interaction.var31
	ld (hl),$00
	ld a,SND_BIG_EXPLOSION
	call playSound
	jp interactionIncState

; Elle disparaît : le sol, une rangée toutes les 8 images
@vanish:
	ld a,(wFrameCounter)
	and $07
	ret nz
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	cp $05
	jr nc,@done
	inc (hl)
	push af
	ld b,a
	swap b
	; une explosion sur la rangée
	ld a,b
	add $18
	ld h,a
	ld l,$78
	call createTerrierPuffAt
	pop af
	ld e,$00
	jp @drawRow
@done:
	; Link est libre, l'écran le suit de nouveau
	ld a,(wDisabledObjects)
	and ~DISABLE_LINK
	ld (wDisabledObjects),a
	xor a
	ld (wMenuDisabled),a
	call setCameraFocusedObjectToLink
	; Le gantelet absorbe l'âme du fantôme : la relique, le Bracelet des Âmes
	ld hl,wBalladeSoulState
	bit 1,(hl)
	set 1,(hl)
	ld l,Interaction.var31
	ld h,d
	ld (hl),$00
	jr nz,+
	inc (hl)		; (la première fois : Bulle l'explique)
+
	ld a,SND_SOLVEPUZZLE
	call playSound
	ld bc,TX_5a1d
	call showText
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),90
	ret

; Les textes finis (et la réplique de Marine, INTERAC_MARINE $08) : Link revient à l'entrée du
; Terrier (pas tout le chemin à l'envers)
@relic:
	ld a,(wTextIsActive)
	or a
	jr z,+
	ld e,Interaction.counter1
	ld a,90
	ld (de),a
	ret
+
	call interactionDecCounter1
	ret nz
	ld l,Interaction.var31
	bit 0,(hl)
	jr z,+
	callab balladeLecon.soulFromTerrier
	jp interactionDelete
+
	ld a,$84
	ld (wWarpDestGroup),a
	ld a,$d0
	ld (wWarpDestRoom),a
	ld a,$97
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ld a,SND_TELEPORT
	call playSound
	jp interactionDelete


;;
; Une flèche de la danse ($27) : elle monte de 2 pixels par image jusqu'au-dessus des cibles. Sa
; direction vient de son x (un objet tout neuf est vidé avant sa première image : la machine la
; crée sous sa cible). Image 7 de art/rex.txt : la flèche du haut ($1c), celle de gauche ($1e) ;
; retournées, celles du bas et de droite
danseArrow:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	inc a
	ld (de),a
	call interactionInitGraphics
	call objectSetVisible80
	ldh a,(<hCameraX)
	ld b,a
	ld e,Interaction.xh
	ld a,(de)
	sub b
	sub DANSE_CENTER_X-24
	swap a
	and $03
	add a
	ld hl,@lanes
	rst_addAToHl
	ld e,Interaction.oamTileIndexBase
	ld a,(de)
	add (hl)
	ld (de),a
	inc hl
	ld a,(hl)
	ld e,Interaction.oamFlagsBackup
	ld (de),a
	inc e
	ld (de),a
@run:
	ld h,d
	ld l,Interaction.yh
	dec (hl)
	dec (hl)
	; barre d'état en bas : la flèche naît derrière elle, on ne la voit qu'au-dessus (elle se
	; dessinait sur les cœurs)
	m_BalladeHudBas
	jr z,+
	ldh a,(<hCameraY)
	add $78
	cp (hl)
	ld l,Interaction.visible
	set 7,(hl)
	jr nc,+
	res 7,(hl)
+
	ld l,Interaction.yh
	ldh a,(<hCameraY)
	add DANSE_TARGET_Y-$0a
	cp (hl)
	ret c
	jp interactionDelete

; l'image en plus, les retournements et la palette : gauche, bas, haut, droite
@lanes:
	.db $02, $02
	.db $00, $41
	.db $00, $01
	.db $02, $22

;;
; Les quatre cibles grises de la danse ($28) : fixes à l'écran, en haut
danseTargets:
	call terrierObjectInit
	ldh a,(<hCameraY)
	add DANSE_TARGET_Y
	ld e,Interaction.yh
	ld (de),a
	ldh a,(<hCameraX)
	add DANSE_CENTER_X
	ld e,Interaction.xh
	ld (de),a
	ret


;;
; Les projectiles de la machine ($0f ; plus utilisés depuis qu'elle danse) : var3e 0 un missile (il file vers là où était Link), 1 un
; rocher (son ombre, puis il tombe), 2 une étincelle. Images (spr_ballade_rex, art/rex.txt) : 0-1 le
; missile, 2 le rocher, 3 son ombre, 4-5 l'étincelle
ghost:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	inc a
	ld (de),a
	call interactionInitGraphics
	; son type, d'après là où il apparaît (un objet tout neuf est vidé avant sa première image :
	; la machine ne peut pas le lui dire) : un rocher devant la machine, un missile au lance-missiles,
	; sinon une étincelle
	ld e,Interaction.yh
	ld a,(de)
	ld b,$01
	cp REX_BOTTOM+$08
	jr nc,++
	ld b,$02
	cp $28
	jr nz,++
	ld e,Interaction.xh
	ld a,(de)
	cp $68
	jr z,+
	cp $88
	jr nz,++
+
	ld b,$00
++
	ld e,Interaction.var3e
	ld a,b
	ld (de),a
	ld hl,@first
	rst_addAToHl
	ld b,(hl)
	ld a,(de)
	ld hl,@time
	rst_addAToHl
	ld c,(hl)
	ld h,d
	ld l,Interaction.counter1
	ld (hl),c
	ld a,b
	call @image
	ld e,Interaction.var3e
	ld a,(de)
	or a
	jr nz,+
	; le missile : vers Link
	call objectGetAngleTowardLink
	ld e,Interaction.angle
	ld (de),a
	ld e,Interaction.speed
	ld a,SPEED_180
	ld (de),a
+
	jp objectSetVisible81

@first:
	.db 0, 3, 4
@time:
	.db 120, 64, 20

; a = l'image
@image:
	add a
	add a
	ld h,d
	ld l,Interaction.var3f
	ld b,a
	ld a,(hl)
	or a
	jr nz,+
	ld l,Interaction.oamTileIndexBase
	ld a,(hl)
	ld l,Interaction.var3f
	ld (hl),a		; var3f : la première tuile (l'image 0)
+
	ld a,(hl)
	add b
	ld l,Interaction.oamTileIndexBase
	ld (hl),a
	ret

@run:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var3e
	ld a,(de)
	rst_jumpTable
	.dw @missileRun
	.dw @rockRun
	.dw @sparkRun

@missileRun:
	call objectApplySpeed
	; la flamme : deux images
	ld a,(wFrameCounter)
	and $04
	rrca
	rrca
	call @image
	ld a,$0a
	call @touch
	ld a,$fc
	jr c,@hit
	call interactionDecCounter1
	jr z,@puff
	ld e,Interaction.yh
	ld a,(de)
	cp $a8
	jr nc,@puff
	ret

@rockRun:
	call interactionDecCounter1
	jr z,@landed
	ld a,(hl)
	cp 24
	jr nc,@shadow
	jr nz,+
	; il tombe, de haut
	ld a,2
	call @image
	ld h,d
	ld l,Interaction.zh
	ld (hl),-48
+
	ld h,d
	ld l,Interaction.zh
	ld a,(hl)
	add $02
	ld (hl),a
	ret
@shadow:
	; l'ombre, qui clignote
	ld h,d
	ld l,Interaction.visible
	set 7,(hl)
	ld a,(wFrameCounter)
	and $02
	ret z
	res 7,(hl)
	ret
@landed:
	ld a,SND_STRONG_POUND
	call playSound
	ld a,$06
	call setScreenShakeCounter
	ld a,$0c
	call @touch
	ld a,$f8
	jr c,@hit
	jr @puff

@sparkRun:
	ld a,(wFrameCounter)
	and $04
	rrca
	rrca
	add $04
	call @image
	call interactionDecCounter1
	ret nz
	jp interactionDelete

; Il touche Link : des dégâts (a), puis un nuage
@hit:
	ld b,a
	ld a,(w1Link.invincibilityCounter)
	or a
	jr nz,@puff
	ld a,b
	ld (w1Link.damageToApply),a
	ld a,$30
	ld (w1Link.invincibilityCounter),a
	ld a,SND_DAMAGE_LINK
	call playSound
@puff:
	ld h,d
	ld l,Interaction.yh
	ld a,(hl)
	ld l,Interaction.xh
	ld l,(hl)
	ld h,a
	call createTerrierPuffAt
	jp interactionDelete

; cf : Link est à moins de a pixels
@touch:
	ld b,a
	ld h,d
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	sub (hl)
	call terrierAbs
	cp b
	ret nc
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	sub (hl)
	call terrierAbs
	cp b
	ret


;;
; Le Bracelet des Âmes. Rien à équiper : tant que Link garde son épée chargée (le bouton enfoncé, elle brille ;
; object_code/common/itemParents/swordParent.s), les ennemis autour de lui perdent un cœur, tout de suite, puis un autre
; toutes les SOUL_BEAT images ; chaque cœur vole jusqu'à Link, qui le gagne. Il lâche, ou s'éloigne : ça s'arrête.
; Jamais les boss, ni ce qui n'est pas vivant.
; Appelé pendant que l'épée est chargée : l'objet qui pompe ($40), s'il n'est pas déjà là
soulPump:
	ld a,(wBalladeSoulState)
	bit 1,a
	ret z
	ld h,FIRST_DYNAMIC_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ldi a,(hl)
	or a
	jr z,+
	ldi a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,+
	ld a,(hl)
	cp $40
	ret z
+
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	push de
	ld b,$40
	call createTerrierObject
	pop de
	ret

;;
; L'objet qui pompe les cœurs ($40, invisible). var30-var3f, une par emplacement d'ennemi : dans combien d'images il peut
; perdre le prochain. L'épée lâchée, il reste jusqu'à ce qu'elles soient toutes à zéro : la recharger ne va pas plus vite.
soulDrain:
	ld a,(wTextIsActive)
	or a
	ret nz
	; b = l'épée est-elle chargée ?
	ld b,$00
	ld hl,w1WeaponItem.enabled
	ldi a,(hl)
	or a
	jr z,+
	ld a,(hl)
	cp ITEM_SWORD
	jr nz,+
	ld l,<w1WeaponItem.state
	ld a,(hl)
	cp $03
	jr nz,+
	inc b
+
	ld h,FIRST_ENEMY_INDEX
	ld e,Interaction.var30
	ld c,b			; c = 0 : plus rien à faire
@next:
	ld a,(de)
	or a
	jr z,@ready
	dec a
	ld (de),a
	inc c
	jr @after
@ready:
	bit 0,b
	call nz,@take
@after:
	inc e
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,@next
	ld a,c
	or a
	ret nz
	jp interactionDelete

;;
; L'ennemi h : s'il est à prendre, il perd un cœur
@take:
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	ret z
	ld l,Enemy.yh
	ld a,(w1Link.yh)
	call @near
	ret nc
	ld l,Enemy.xh
	ld a,(w1Link.xh)
	call @near
	ret nc
	; (caché sous terre, en l'air... : dès qu'on peut le toucher)
	ld l,Enemy.collisionType
	bit 7,(hl)
	ret z
	ld l,Enemy.health
	ld a,(hl)
	or a
	ret z
	cp 25
	ret nc			; (les boss)
	; Ni un boss, ni un mini-boss (ENEMY_$01-$08 : Ramrock et ses bras, Veran... ; $70 et plus) : Givrolin n'a que 4
	; points de vie, ses phases se comptent ailleurs ; vidé, il ne renvoyait plus ses bras (on était bloqué)
	ld l,Enemy.id
	ld a,(hl)
	cp ENEMY_RIVER_ZORA
	ret c
	cp $70
	ret nc
	push bc
	push de
	push hl
	ld b,a
	ld hl,@never
-
	ldi a,(hl)
	or a
	jr z,@heart
	cp b
	jr nz,-
	jr @ret
@heart:
	ld a,SOUL_BEAT
	ld (de),a
	pop hl
	push hl
	ld l,Enemy.health
	ld a,(hl)
	sub SOUL_HEART
	jr nc,+
	xor a
+
	ld (hl),a
	ld l,Enemy.invincibilityCounter
	ld (hl),$10		; (il clignote)
	ld l,Enemy.yh
	ld a,(hl)
	ld l,Enemy.xh
	ld l,(hl)
	ld h,a
	ld b,$41
	call createTerrierObjectAt
	ld a,SND_DAMAGE_ENEMY
	call playSound
@ret:
	pop hl
	pop de
	pop bc
	ret

; cf : (hl) est à moins de SOUL_RANGE de a
@near:
	sub (hl)
	call terrierAbs
	cp SOUL_RANGE
	ret

; Dark Link (il ne craint que le contre parfait), et ce qui n'a pas de cœur : les pièges, le feu, les buissons, les graines...
; ou ce qui n'a rien fait : les cocottes, les fées
@never:
	.db ENEMY_LINK_MIMIC
	.db ENEMY_BLADE_TRAP, ENEMY_GIANT_BLADE_TRAP, ENEMY_THWIMP, ENEMY_THWOMP, ENEMY_SPARK, ENEMY_WHISP
	.db ENEMY_PODOBOO, ENEMY_PODOBOO_TOWER, ENEMY_FIREBALL_SHOOTER, ENEMY_FLYING_TILE, ENEMY_BUSH_OR_ROCK
	.db ENEMY_ITEM_DROP_PRODUCER, ENEMY_SEEDS_ON_TREE, ENEMY_BEAMOS, ENEMY_GREAT_FAIRY, ENEMY_BUTTERFLY
	.db ENEMY_DRAGONFLY, ENEMY_CUCCO, ENEMY_BABY_CUCCO, ENEMY_GIANT_CUCCO
	.db $00

;;
; Un cœur aspiré ($41) : il monte un instant au-dessus de l'ennemi, puis vole jusqu'à Link, qui le gagne
soulHeart:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	call terrierObjectInit
	ld e,Interaction.counter1
	ld a,SOUL_RISE
	ld (de),a
	jp objectSetVisible80
@run:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld h,d
	ld l,Interaction.counter1
	ld a,(hl)
	or a
	jr z,@fly
	dec (hl)
	rrca
	ret c
	ld l,Interaction.yh
	dec (hl)
	ret
@fly:
	; (trois images sur quatre : un peu plus vite que Link)
	ld a,(wFrameCounter)
	and $03
	ret z
	call soulFly
	ret nc
	ld a,(wLinkDeathTrigger)
	or a
	jp nz,interactionDelete
	ld a,TREASURE_HEART_REFILL
	ld c,SOUL_HEART
	call giveTreasure
	jp interactionDelete
