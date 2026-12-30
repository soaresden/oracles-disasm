; ==================================================================================================
; BALLADE: PAC-LINK, le jeu d'arcade de Tarkin, sur l'île de Marine (sa maison, 3:2b).
;
; Trois labyrinthes, chacun entier sur l'écran (tools/make_pacman.py, art/pacman.txt). Link court tout seul et ne
; s'arrête que contre un mur ; une direction : il tourne dès qu'il peut (elle est gardée jusque-là). Il ramasse tous les
; rubis. Quatre Lynels sortent de l'enclos du milieu et le poursuivent, chacun à sa façon : le rouge le suit, le rose
; vise devant lui, le bleu le prend à revers, l'orange change d'avis quand il est tout près. Trois morceaux de Triforce :
; Link brille, les Lynels ont peur, il les bat en les touchant (5, 10, 20, 50 rubis) ; leurs yeux rentrent à l'enclos.
; Trois cœurs pour les trois labyrinthes. Start : on s'en va.
;
; La borne (cabinet, INTERAC_BALLADE_CREUSE $01) l'ouvre par le menu de voyage (MENU_BALLADE_VOYAGE, comme le grand
; huit) ; au retour, var32 : PAC_WON, PAC_LOST ou 0 (parti), var33-34 : les rubis ramassés (en décimal).
;
; Les variables sont en banque 5 ($da00, w5Chariot : le grand huit et lui ne tournent jamais ensemble), que tout ce code
; garde ouverte. La carte de l'écran aussi ($d000) : c'est elle, le labyrinthe ; sous DOOR, une case où l'on passe.
; ==================================================================================================
.define PAC_MUSIC	MUS_MINIGAME
.define PAC_WON		1
.define PAC_LOST	2

.define PAC_MAP		w5NameEntryCharacterGfx
.define PAC_TO_SCREEN	$c8	; de la carte ($d0xx) à l'écran ($98xx)
.define PAC_W		19
.define PAC_H		17
; Les tuiles (tools/make_pacman.py)
.define PAC_FLOOR	0
.define PAC_DOT		1
.define PAC_GEM		2
.define PAC_DOOR	3
.define PAC_DIGITS	4
.define PAC_RUPEE	14
.define PAC_PIECE	15	; pas encore ; + 1 : ramassé
.define PAC_HEART	17	; perdu ; + 1 : il est là
; Les images
.define PACSPR_LYNEL_UP		6
.define PACSPR_LYNEL_SIDE	7
.define PACSPR_LYNEL_DOWN	9
.define PACSPR_EYES		10
.define PACSPR_STAR		11
.define PACSPR_POINTS		12
.define PACSPR_NUMBERS		16
.define PAC_SPRITE_BLOCKS	80

.define PAC_DOOR_X	9*8+4	; la porte
.define PAC_PEN_Y	9*8+4	; dans l'enclos
.define PAC_OUT_Y	7*8+4	; devant la porte

; Link (le premier) et les Lynels : 16 octets
.define AC_X		0	; son milieu, en points, dans le labyrinthe ; -12 à -1 (244-255) : il sort par la gauche
.define AC_Y		1
.define AC_DIR		2	; 0 en haut, 1 à droite, 2 en bas, 3 à gauche
.define AC_WANT		3	; Link : la direction demandée ($ff : aucune)
.define AC_ACC		4	; sa vitesse s'y accumule : un point quand ça déborde
.define AC_MODE		5	; Lynel : PACMODE_... ; Link : 1 il marche, 0 contre un mur
.define AC_SCARED	6
.define AC_TIMER	7
.define AC_STEP		8	; les points parcourus (ses pas)

.define PACMODE_WAIT	0	; dans l'enclos
.define PACMODE_LEAVE	1	; il sort
.define PACMODE_ROAM	2	; dans le labyrinthe
.define PACMODE_EYES	3	; battu : il rentre
.define PACMODE_ENTER	4	; il passe la porte

.define PACRUN_READY	0
.define PACRUN_PLAY	1
.define PACRUN_POINTS	2
.define PACRUN_CAUGHT	3
.define PACRUN_CLEARED	4
.define PACRUN_FADE	5
.define PACRUN_NEXT	6
.define PACRUN_LEAVING	7

.define pcActors	w5Chariot
.define pcMode		w5Chariot+$60
.define pcTimer		w5Chariot+$61
.define pcLevel		w5Chariot+$62
.define pcLives		w5Chariot+$63
.define pcLeft		w5Chariot+$64	; ce qui reste à ramasser
.define pcRupees	w5Chariot+$65	; en décimal (2 octets)
.define pcPower		w5Chariot+$67	; ils ont peur (deux images par unité)
.define pcCombo		w5Chariot+$68
.define pcPieces	w5Chariot+$69
.define pcWave		w5Chariot+$6a	; pair : ils se dispersent, impair : ils poursuivent
.define pcWaveTimer	w5Chariot+$6b
.define pcCur		w5Chariot+$6c	; celui dont on s'occupe (son adresse)
.define pcTargetX	w5Chariot+$6d
.define pcTargetY	w5Chariot+$6e
.define pcBest		w5Chariot+$6f	; (2 octets)
.define pcBestDir	w5Chariot+$71
.define pcResult	w5Chariot+$72
.define pcOffY		w5Chariot+$73	; la barre en haut : 16, en bas : 8
.define pcHud		w5Chariot+$74	; elle est à refaire
.define pcEaten		w5Chariot+$75	; le Lynel qui vient d'être battu
.define pcBite		w5Chariot+$76
.define pcSettings	w5Chariot+$78	; les réglages du labyrinthe (8 octets)

.define PACSET_LINK	pcSettings	; les vitesses : 256es de point par image
.define PACSET_LYNEL	pcSettings+1
.define PACSET_SCARED	pcSettings+2
.define PACSET_TUNNEL	pcSettings+3
.define PACSET_POWER	pcSettings+4	; combien de temps ils ont peur
.define PACSET_WAIT	pcSettings+5	; avant que le rose, le bleu, l'orange sortent (deux images par unité)

; hl = le champ \1 de celui dont on s'occupe
.macro m_Pac
	ld a,(pcCur)
	add \1
	ld l,a
	ld h,>w5Chariot
.endm

main:
	call clearOam
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	ld a,(wMenuActiveState)
	or a
	jp nz,run
	ld hl,wMenuActiveState
	inc (hl)
	ld hl,w5Chariot
	ld b,$80
	call clearMemory
	ld a,$03
	ld (pcLives),a
	call setMusicVolume

	; la barre : en haut, ou en bas (l'option du jeu)
	m_BalladeHudBas
	ldbc 16, $f8
	jr z,+
	ldbc 8, $00
+
	ld a,b
	ld (pcOffY),a
	push bc

	call disableLcd
	ld hl,pacTiles
	ld de,$9000
	ldbc $7f, :pacTiles
	call queueDmaTransfer
	ld hl,pacSprites
	ld de,$8000
	ldbc PAC_SPRITE_BLOCKS-1, :pacSprites
	call queueDmaTransfer
	call loadLevel
	call sendAttributes
	call sendTiles
	ld a,$15
	call loadGfxRegisterStateIndex
	pop bc
	ld a,c
	ld (wGfxRegs1.SCY),a
	ld (wGfxRegs2.SCY),a
	ld a,$fc
	ld (wGfxRegs1.SCX),a
	ld (wGfxRegs2.SCX),a
	; pas de fenêtre
	ld a,$c7
	ld (wGfxRegs1.WINY),a
	ld (wGfxRegs2.WINY),a
	ld (wGfxRegs1.WINX),a
	ld (wGfxRegs2.WINX),a
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld a,PAC_MUSIC
	ld (wActiveMusic),a
	call playSound
	call draw
	jp fastFadeinFromWhite

; ==================================================================================================
; Le labyrinthe

;;
; Le labyrinthe pcLevel : sa carte, ses couleurs, ses réglages ; tout le monde à sa place
loadLevel:
	ld hl,PAC_MAP
	ld bc,$0800
	call clearMemoryBc
	; sa carte : 17 rangées de 19 cases
	ld a,(pcLevel)
	ld hl,pacMaps
	ld bc,PAC_W*PAC_H
	jr ++
-
	add hl,bc
	dec a
++
	or a
	jr nz,-
	ld de,PAC_MAP
	ld b,PAC_H
@row:
	push bc
	ld b,PAC_W
-
	ldi a,(hl)
	ld (de),a
	; sa couleur : la 0 pour les murs, sinon la même que la tuile
	cp PAC_DOOR+1
	jr c,+
	xor a
+
	set 2,d
	ld (de),a
	res 2,d
	inc de
	dec b
	jr nz,-
	ld a,32-PAC_W
	add e
	ld e,a
	jr nc,+
	inc d
+
	pop bc
	dec b
	jr nz,@row

	ld a,(pcLevel)
	ld hl,pacCounts
	rst_addAToHl
	ld a,(hl)
	ld (pcLeft),a
	ld a,(pcLevel)
	add a
	add a
	add a
	ld hl,@settings
	rst_addAToHl
	ld de,pcSettings
	ld b,$08
	call copyMemory
	xor a
	ld (pcPieces),a
	call loadPalettes
	call hud
	jp placeAll

; Par labyrinthe : la vitesse de Link, des Lynels, des Lynels qui ont peur, des Lynels dans le passage des côtés, le
; temps de la peur, puis avant que le rose, le bleu et l'orange sortent
@settings:
	.db 214 150  96 100 230  30 110 200
	.db 220 168 104 110 200  25  90 160
	.db 226 186 110 118 170  20  70 120

;;
loadPalettes:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,pacBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$80	; (puis celles des sprites)
	call copyMemory
	; la tunique
	call balladeTunicColor
	ld hl,w2TilesetSprPalettes+4
	ld a,c
	ldi (hl),a
	ld (hl),b
	call wallPalettes
	ld de,w2TilesetBgPalettes
	ld b,$10
	call copyMemory
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	ret

; hl = les couleurs des murs et des rubis de ce labyrinthe
wallPalettes:
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	ld a,(pcLevel)
	swap a
	ld hl,pacWallPalettes
	rst_addAToHl
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ret

sendAttributes:
	ld hl,PAC_MAP+$400
	ld de,$9801
	jr ++
sendTiles:
	ld hl,PAC_MAP
	ld de,$9800
++
	ldbc $3f, :w5NameEntryCharacterGfx
	jp queueDmaTransfer

;;
; Au départ : Link en bas, le rouge devant la porte, les trois autres dans l'enclos
placeAll:
	ld hl,pcActors
	ld b,$50
	call clearMemory
	ld hl,@places
	ld de,pcActors
-
	ld b,$08
	call copyMemory
	ld a,e
	add $08
	ld e,a
	cp <pcActors+$50
	jr c,-
	; combien de temps ils attendent
	ld hl,PACSET_WAIT
	ld de,pcActors+$20+AC_TIMER
	ld b,$03
-
	ldi a,(hl)
	ld (de),a
	ld a,e
	add $10
	ld e,a
	dec b
	jr nz,-
	xor a
	ld (pcPower),a
	ld (pcWave),a
	call waveTime
	ld (pcWaveTimer),a
	xor a
	ld (pcMode),a
	ld a,120
	ld (pcTimer),a
	ret
; x, y, direction, demande, -, mode, -, -
@places:
	.db 9*8+4  15*8+4 3 $ff 0 1 0 0
	.db PAC_DOOR_X    PAC_OUT_Y 3 0 0 PACMODE_ROAM 0 0
	.db PAC_DOOR_X-16 PAC_PEN_Y 1 0 0 PACMODE_WAIT 0 0
	.db PAC_DOOR_X    PAC_PEN_Y 0 0 0 PACMODE_WAIT 0 0
	.db PAC_DOOR_X+16 PAC_PEN_Y 3 0 0 PACMODE_WAIT 0 0

;;
; @param[out]	a	La durée de la vague pcWave (8 images par unité ; 0 : elle ne finit pas)
waveTime:
	ld a,(pcLevel)
	add a
	add a
	ld hl,@times
	rst_addAToHl
	ld a,(pcWave)
	and $03
	rst_addAToHl
	ld a,(hl)
	ret
; se disperser, poursuivre, se disperser, poursuivre, et on recommence (huit images par unité)
@times:
	.db 45 110 40 150
	.db 38 130 32 170
	.db 30 150 26 200

; ==================================================================================================
; Les cases

;;
; @param	b,c	Une place, en points (y, x)
; @param[out]	b,c	Sa case (rangée, colonne ; dehors : 19 et plus)
toCell:
	srl b
	srl b
	srl b
	srl c
	srl c
	srl c
	ret

;;
; @param	b,c	Une case (rangée, colonne)
; @param[out]	hl	Son adresse dans la carte
cellAddr:
	ld a,b
	and $07
	swap a
	add a
	or c
	ld l,a
	ld a,b
	srl a
	srl a
	srl a
	add >PAC_MAP
	ld h,a
	ret

;;
; b,c = la case d'à côté, dans la direction e
neighbour:
	ld a,e
	or a
	jr nz,+
	dec b
	ret
+
	dec a
	jr nz,+
	inc c
	ret
+
	dec a
	jr nz,+
	inc b
	ret
+
	dec c
	ret

;;
; @param	b,c	Une case
; @param	e	Une direction
; @param[out]	cflag	c : on y passe (b,c, de gardés)
isOpen:
	push bc
	call neighbour
	ld a,c
	cp PAC_W
	jr nc,+
	call cellAddr
	ld a,(hl)
	cp PAC_DOOR
	pop bc
	ret
+
	; dehors : le passage
	pop bc
	scf
	ret

;;
; @param[out]	b,c	La case de celui dont on s'occupe
; @param[out]	zflag	z : il est juste au milieu, et pas dehors
atCentre:
	m_Pac AC_X
	ldi a,(hl)
	ld c,a
	ld b,(hl)
	and $07
	cp $04
	jr nz,@no
	ld a,b
	and $07
	cp $04
	jr nz,@no
	call toCell
	ld a,c
	cp PAC_W
	jr nc,+
	xor a
	ret
@no:
	call toCell
+
	or $01
	ret

;;
; La vitesse a
; @param[out]	cflag	c : il avance d'un point à cette image
tick:
	ld b,a
	m_Pac AC_ACC
	ld a,(hl)
	add b
	ld (hl),a
	ret

;;
; Il avance d'un point
step:
	m_Pac AC_STEP
	inc (hl)
	m_Pac AC_DIR
	ld a,(hl)
	ld hl,@deltas
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,a
	ld c,(hl)
	m_Pac AC_Y
	ld a,(hl)
	add b
	ldd (hl),a
	ld a,(hl)
	add c
	; il sort d'un côté : il rentre de l'autre
	cp PAC_W*8+12
	jr nz,+
	ld a,-12
	jr ++
+
	cp -13
	jr nz,++
	ld a,PAC_W*8+11
++
	ld (hl),a
	ret
@deltas:
	.db $ff $00
	.db 0 1
	.db 1 0
	.db $00 $ff

; ==================================================================================================
; Link

;;
; La direction demandée : la dernière appuyée ; elle reste jusqu'à ce qu'il puisse tourner
steer:
	ld a,(wKeysJustPressed)
	and $f0
	ret z
	ld b,$00
	bit BTN_BIT_UP,a
	jr nz,+
	inc b
	bit BTN_BIT_RIGHT,a
	jr nz,+
	inc b
	bit BTN_BIT_DOWN,a
	jr nz,+
	inc b
+
	ld a,b
	ld (pcActors+AC_WANT),a
	ret

moveLink:
	ld a,<pcActors
	ld (pcCur),a
	ld a,(PACSET_LINK)
	call tick
	ret nc
	call turnLink
	ld a,(pcActors+AC_MODE)
	or a
	ret z
	call step
	; fall through

; Ce qu'il y a sous ses pieds
eat:
	call atCentre
	ld a,c
	cp PAC_W
	ret nc
	call cellAddr
	ld a,(hl)
	cp PAC_DOT
	jr z,@dot
	cp PAC_GEM
	ret nz
	call @take
	jp power
@dot:
	call @take
	ld a,$01
	call addRupees
	; wa, ka, wa, ka
	ld hl,pcBite
	ld a,(hl)
	xor $01
	ld (hl),a
	add SND_BALLADE_WAKA
	jp playSound
@take:
	ld (hl),PAC_FLOOR
	ld a,l
	and $f0
	ld l,a
	ld e,a
	ld a,h
	add PAC_TO_SCREEN
	ld d,a
	ldbc $00, :w5NameEntryCharacterGfx
	call queueDmaTransfer
	ld hl,pcLeft
	dec (hl)
	ret

;;
; Il tourne s'il le peut ; contre un mur, il s'arrête
turnLink:
	ld a,(pcActors+AC_DIR)
	ld e,a
	ld a,(pcActors+AC_WANT)
	ld d,a
	call atCentre
	ld a,d
	jr z,@centre
	cp $04
	ret nc
	xor e
	ret z
	cp $02
	jr z,@turn		; demi-tour : tout de suite
	; dehors : on ne tourne pas
	ld a,c
	cp PAC_W
	ret nc
	; appuyé un peu tard (3 points au plus après le milieu) : il tourne quand même
	m_Pac AC_X
	bit 0,e
	jr nz,+
	inc l
+
	ld a,(hl)
	and $07
	sub $04
	bit 1,e			; (à droite et en bas, on avance vers le plus grand)
	jr z,+
	bit 0,e
	jr z,@forward
	jr @backward
+
	bit 0,e
	jr nz,@forward
@backward:
	cpl
	inc a
@forward:
	; 1 à 3
	dec a
	cp $03
	ret nc
	push hl
	push de
	ld e,d
	call isOpen
	pop de
	pop hl
	ret nc
	ld a,(hl)
	and $f8
	or $04
	ld (hl),a
@turn:
	ld a,d
	ld (pcActors+AC_DIR),a
	ld a,$01
	ld (pcActors+AC_MODE),a
	ret

@centre:
	cp $04
	jr nc,+
	push de
	ld e,d
	call isOpen
	pop de
	jr c,@turn
+
	call isOpen
	ld a,$00
	rla
	ld (pcActors+AC_MODE),a
	ret

;;
; @param	a	Des rubis de plus (en décimal)
addRupees:
	ld hl,pcRupees
	add (hl)
	daa
	ldi (hl),a
	ld a,(hl)
	adc $00
	daa
	cp $10
	jr c,+
	; 999 au plus
	ld a,$99
	ld (pcRupees),a
	ld a,$09
+
	ld (hl),a
	ld a,$01
	ld (pcHud),a
	ret

;;
; Un morceau de Triforce : ils ont peur, et font demi-tour
power:
	ld a,(PACSET_POWER)
	ld (pcPower),a
	xor a
	ld (pcCombo),a
	ld hl,pcPieces
	inc (hl)
	ld a,$01
	ld (pcHud),a
	ld a,<pcActors+$10
-
	ld (pcCur),a
	m_Pac AC_MODE
	ldi a,(hl)
	cp PACMODE_EYES
	jr nc,+
	ld (hl),$01
	cp PACMODE_ROAM
	call z,turnBack
+
	ld a,(pcCur)
	add $10
	cp <pcActors+$50
	jr c,-
	ld a,SND_SOLVEPUZZLE
	jp playSound

turnBack:
	m_Pac AC_DIR
	ld a,(hl)
	xor $02
	ld (hl),a
	ret

; ==================================================================================================
; Les Lynels

lynels:
	; la peur s'en va
	ld a,(wFrameCounter)
	and $01
	jr nz,@waves
	ld hl,pcPower
	ld a,(hl)
	or a
	jr z,@waves
	dec (hl)
	jr nz,@waves
	xor a
	ld (pcActors+$10+AC_SCARED),a
	ld (pcActors+$20+AC_SCARED),a
	ld (pcActors+$30+AC_SCARED),a
	ld (pcActors+$40+AC_SCARED),a
@waves:
	; tour à tour, ils se dispersent et ils poursuivent
	ld a,(pcPower)
	or a
	jr nz,@move
	ld a,(wFrameCounter)
	and $07
	jr nz,@move
	ld hl,pcWaveTimer
	ld a,(hl)
	or a
	jr z,@move
	dec (hl)
	jr nz,@move
	ld hl,pcWave
	inc (hl)
	call waveTime
	ld (pcWaveTimer),a
	ld a,<pcActors+$10
-
	ld (pcCur),a
	m_Pac AC_MODE
	ld a,(hl)
	cp PACMODE_ROAM
	call z,turnBack
	ld a,(pcCur)
	add $10
	cp <pcActors+$50
	jr c,-
@move:
	ld a,<pcActors+$10
-
	ld (pcCur),a
	call moveLynel
	ld a,(pcCur)
	add $10
	cp <pcActors+$50
	jr c,-
	ret

moveLynel:
	m_Pac AC_MODE
	ld a,(hl)
	rst_jumpTable
	.dw @wait
	.dw @leave
	.dw @roam
	.dw @eyes
	.dw @enter

@wait:
	m_Pac AC_STEP
	inc (hl)
	ld a,(wFrameCounter)
	rrca
	ret c
	m_Pac AC_TIMER
	dec (hl)
	ret nz
	m_Pac AC_MODE
	ld (hl),PACMODE_LEAVE
	ret

; Vers la porte, puis dehors
@leave:
	ld a,(PACSET_TUNNEL)
	call tick
	ret nc
	m_Pac AC_STEP
	inc (hl)
	m_Pac AC_X
	ld a,(hl)
	cp PAC_DOOR_X
	jr z,@@up
	ld b,$01
	jr c,+
	ld b,$03
	dec (hl)
	dec (hl)
+
	inc (hl)
	inc l
	inc l
	ld (hl),b
	ret
@@up:
	inc l
	dec (hl)
	ldi a,(hl)
	ld (hl),$00
	cp PAC_OUT_Y
	ret nz
	call getRandomNumber
	and $02
	inc a
	ld (hl),a
	m_Pac AC_MODE
	ld (hl),PACMODE_ROAM
	ret

@roam:
	call lynelSpeed
	call tick
	ret nc
	call atCentre
	call z,choose
	jp step

; Ses yeux rentrent, deux fois plus vite
@eyes:
	call @@one
	m_Pac AC_MODE
	ld a,(hl)
	cp PACMODE_EYES
	ret nz
@@one:
	call atCentre
	jp nz,step
	ld a,b
	cp PAC_OUT_Y/8
	jr nz,+
	ld a,c
	cp PAC_DOOR_X/8
	jr nz,+
	m_Pac AC_MODE
	ld (hl),PACMODE_ENTER
	m_Pac AC_DIR
	ld (hl),$02
	ret
+
	call choose
	jp step

@enter:
	m_Pac AC_Y
	inc (hl)
	ld a,(hl)
	cp PAC_PEN_Y
	ret nz
	m_Pac AC_MODE
	ld (hl),PACMODE_LEAVE
	ret

;;
; @param[out]	a	Sa vitesse
lynelSpeed:
	m_Pac AC_SCARED
	ld a,(hl)
	or a
	ld a,(PACSET_SCARED)
	ret nz
	; dans le passage des côtés, ils vont moins vite
	m_Pac AC_Y
	ldd a,(hl)
	cp PAC_PEN_Y
	jr nz,+
	ld a,(hl)
	sub 4*8
	cp 11*8
	ld a,(PACSET_TUNNEL)
	ret nc
+
	; le rouge accélère quand il reste peu de rubis
	ld a,(pcCur)
	cp <pcActors+$10
	ld a,(PACSET_LYNEL)
	ret nz
	ld b,a
	ld a,(pcLeft)
	cp 40
	ld a,b
	ret nc
	add 14
	ret

;;
; À un croisement : par où
; @param	b,c	Sa case
choose:
	m_Pac AC_MODE
	ldi a,(hl)
	cp PACMODE_EYES
	jr z,@aim
	ld a,(hl)
	or a
	jr nz,@anywhere
	; de temps en temps, il se trompe (selon le labyrinthe)
	ld a,(pcLevel)
	ld hl,@folly
	rst_addAToHl
	ld e,(hl)
	call getRandomNumber
	cp e
	jr nc,@aim
	; il se trompe, ou il a peur : au hasard
@anywhere:
	call getRandomNumber
	and $03
	ld e,a
	ld d,$04
-
	call @allowed
	jr c,@take
	inc e
	ld a,e
	and $03
	ld e,a
	dec d
	jr nz,-
	ret
@take:
	m_Pac AC_DIR
	ld (hl),e
	ret

@aim:
	push bc
	call target
	pop bc
	ld a,$ff
	ld (pcBest),a
	ld (pcBest+1),a
	ld e,$00
@try:
	call @allowed
	jr nc,@next
	push bc
	call neighbour
	; la distance, au carré
	ld a,(pcTargetX)
	sub c
	call square
	push hl
	ld a,(pcTargetY)
	sub b
	call square
	pop bc
	add hl,bc
	pop bc
	ld a,(pcBest)
	ld d,a
	ld a,l
	sub d
	ld a,(pcBest+1)
	ld d,a
	ld a,h
	sbc d
	jr nc,@next
	ld a,l
	ld (pcBest),a
	ld a,h
	ld (pcBest+1),a
	ld a,e
	ld (pcBestDir),a
@next:
	inc e
	ld a,e
	cp $04
	jr c,@try
	m_Pac AC_DIR
	ld a,(pcBestDir)
	ld (hl),a
	ret

@folly:
	.db 64 40 20
; cf : la direction e est libre, et n'est pas un demi-tour
@allowed:
	m_Pac AC_DIR
	ld a,(hl)
	xor $02
	cp e
	jp nz,isOpen
	or a
	ret

; hl = a au carré (a : avec son signe)
square:
	bit 7,a
	jr z,+
	cpl
	inc a
+
	cp 40
	jr c,+
	ld a,39
+
	ld hl,@table
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ret
@table:
	.dw 0 1 4 9 16 25 36 49 64 81 100 121 144 169 196 225 256 289 324 361
	.dw 400 441 484 529 576 625 676 729 784 841 900 961 1024 1089 1156 1225 1296 1369 1444 1521

;;
; b,c = la case de Link (dehors : le bord)
linkCell:
	ld a,(pcActors+AC_X)
	ld c,a
	ld a,(pcActors+AC_Y)
	ld b,a
	call toCell
	ld a,c
	cp PAC_W
	ret c
	ld c,PAC_W-1
	cp 24
	ret c
	ld c,$00
	ret

;;
; Où il veut aller
; @param	b,c	Sa case
; @param[out]	pcTargetX, pcTargetY
target:
	m_Pac AC_MODE
	ld a,(hl)
	cp PACMODE_EYES
	jr nz,+
	ldbc PAC_OUT_Y/8, PAC_DOOR_X/8
	jr @set
+
	ld a,(pcCur)
	swap a
	and $0f
	dec a
	ld d,a
	; ils se dispersent : chacun son coin (sauf le rouge, quand il reste peu de rubis)
	ld a,(pcWave)
	rrca
	jr c,@chase
	ld a,d
	or a
	jr nz,@corner
	ld a,(pcLeft)
	cp 40
	jr c,@chase
@corner:
	ld a,d
	ld hl,@corners
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,a
	ld c,(hl)
@set:
	ld a,c
	ld (pcTargetX),a
	ld a,b
	ld (pcTargetY),a
	ret
@corners:
	.db 1 PAC_W-2
	.db 1 1
	.db PAC_H-2 PAC_W-2
	.db PAC_H-2 1

@chase:
	ld a,d
	or a
	jr z,@red
	dec a
	jr z,@pink
	dec a
	jr z,@blue
	; l'orange : vers Link ; à moins de 6 cases, il s'en va dans son coin
	push de
	push bc
	call linkCell
	pop de
	ld a,b
	sub d
	call @abs
	ld l,a
	ld a,c
	sub e
	call @abs
	add l
	pop de
	cp 6
	jr c,@corner
	jr @set
@red:
	call linkCell
	jr @set
@pink:
	; trois cases devant Link
	call linkCell
	ld a,(pcActors+AC_DIR)
	ld e,a
	call neighbour
	call neighbour
	call neighbour
	jr @set
@blue:
	; de l'autre côté de Link, par rapport au rouge
	call linkCell
	ld a,(pcActors+AC_DIR)
	ld e,a
	call neighbour
	push bc
	ld a,(pcActors+$10+AC_X)
	ld c,a
	ld a,(pcActors+$10+AC_Y)
	ld b,a
	call toCell
	ld d,b
	ld e,c
	pop bc
	ld a,b
	add a
	sub d
	ld b,a
	ld a,c
	add a
	sub e
	ld c,a
	jr @set

@abs:
	bit 7,a
	ret z
	cpl
	inc a
	ret

;;
; Un Lynel touche Link ?
touch:
	ld a,<pcActors+$10
-
	ld (pcCur),a
	call @check
	ld a,(pcCur)
	add $10
	cp <pcActors+$50
	jr c,-
	ret
@check:
	m_Pac AC_MODE
	ldi a,(hl)
	dec a
	cp PACMODE_ROAM
	ret nc
	ld d,(hl)		; il a peur
	m_Pac AC_X
	ld a,(pcActors+AC_X)
	sub (hl)
	add 5
	cp 11
	ret nc
	inc l
	ld a,(pcActors+AC_Y)
	sub (hl)
	add 5
	cp 11
	ret nc
	pop hl			; (un seul à la fois)
	ld a,d
	or a
	jr z,@caught
	; battu : ses yeux rentrent
	m_Pac AC_MODE
	ld (hl),PACMODE_EYES
	inc l
	ld (hl),$00
	ld a,(pcCur)
	ld (pcEaten),a
	ld hl,pcCombo
	ld a,(hl)
	cp $04
	jr nc,+
	inc (hl)
+
	ld a,(hl)
	dec a
	ld hl,@rewards
	rst_addAToHl
	ld a,(hl)
	call addRupees
	ld a,PACRUN_POINTS
	ld (pcMode),a
	ld a,36
	ld (pcTimer),a
	ld a,SND_KILLENEMY
	jp playSound
@caught:
	ld a,PACRUN_CAUGHT
	ld (pcMode),a
	ld a,130
	ld (pcTimer),a
	ld a,SND_DAMAGE_LINK
	jp playSound
@rewards:
	.db $05 $10 $20 $50

; ==================================================================================================
; Les images

;;
; Une image de 16 x 16
; @param	b,c	Où (comme dans l'OAM)
; @param	d	Laquelle (PACSPR_...)
; @param	e	Ses attributs ($20 : retournée)
sprite16:
	ldh a,(<hOamTail)
	cp $a0-4
	ret nc
	ld l,a
	ld h,>wOam
	sla d
	sla d
	ld a,b
	ldi (hl),a
	ld a,c
	ldi (hl),a
	ld a,d
	bit 5,e
	jr z,+
	add $02
+
	ldi (hl),a
	ld a,e
	ldi (hl),a
	ld a,b
	ldi (hl),a
	ld a,c
	add $08
	ldi (hl),a
	ld a,d
	bit 5,e
	jr nz,+
	add $02
+
	ldi (hl),a
	ld a,e
	ldi (hl),a
	ld a,l
	ldh (<hOamTail),a
	ret

;;
; Tout ce qui bouge, et la barre si elle a changé
draw:
	ld a,(pcHud)
	or a
	call nz,hud
	call glitter
	ld a,(pcMode)
	or a
	call z,drawCountdown
	call drawLink
	; attrapé : les Lynels s'en vont ; gagné aussi
	ld a,(pcMode)
	cp PACRUN_CLEARED
	ret z
	cp PACRUN_CAUGHT
	jr nz,+
	ld a,(pcTimer)
	cp 100
	ret c
+
	ld a,<pcActors+$10
-
	ld (pcCur),a
	call drawLynel
	ld a,(pcCur)
	add $10
	cp <pcActors+$50
	jr c,-
	ret

; 3, 2, 1, sous l'enclos
drawCountdown:
	ld a,(pcTimer)
	dec a
	ld b,$ff
-
	inc b
	sub 40
	jr nc,-
	ld a,b
	cp $03
	ret nc
	add PACSPR_NUMBERS
	ld d,a
	ld a,(pcOffY)
	add 11*8+4
	ld b,a
	ld c,PAC_DOOR_X+4
	ld e,$01
	jp sprite16

;;
; @param[out]	b,c	Où est dessiné celui dont on s'occupe
actorPlace:
	m_Pac AC_X
	ldi a,(hl)
	add $04
	ld c,a
	ld a,(pcOffY)
	add (hl)
	ld b,a
	ret

drawLink:
	ld a,<pcActors
	ld (pcCur),a
	call actorPlace
	ld a,(pcActors+AC_DIR)
	ld l,a
	ld a,(pcMode)
	cp PACRUN_CAUGHT
	jr nz,@walk
	ld a,(pcTimer)
	cp 100
	jr nc,@walk
	; attrapé : il tourne sur lui-même, puis une étoile
	cp 16
	ret c
	cp 34
	jr c,@star
	rrca
	rrca
	and $03
	ld l,a
	ld d,$00
	jr @turned
@star:
	ld de,PACSPR_STAR<<8|$07
	jp sprite16
@walk:
	ld a,(pcActors+AC_STEP)
	rrca
	rrca
	and $01
	ld d,a
@turned:
	; en haut 0-1, de côté 2-3 (vers la droite : retourné), en bas 4-5
	ld e,$00
	ld a,l
	dec a
	jr nz,+
	ld e,$20
	ld l,$01
+
	ld a,l
	cp $03
	jr nz,+
	ld a,$01
+
	add a
	add d
	ld d,a
	; il brille ; à la fin, moins souvent
	ld a,(pcPower)
	or a
	jp z,sprite16
	cp 50
	ld a,(wFrameCounter)
	jr nc,+
	rrca
	rrca
+
	and $04
	jp z,sprite16
	inc e
	jp sprite16

drawLynel:
	call actorPlace
	; les points qu'il vient de donner
	ld a,(pcMode)
	cp PACRUN_POINTS
	jr nz,+
	ld a,(pcCur)
	ld hl,pcEaten
	cp (hl)
	jr nz,+
	ld a,(pcCombo)
	add PACSPR_POINTS-1
	ld d,a
	ld e,$07
	jp sprite16
+
	m_Pac AC_MODE
	ld a,(hl)
	ld de,PACSPR_EYES<<8|$07
	cp PACMODE_EYES
	jp nc,sprite16
	; ses pas
	m_Pac AC_STEP
	ld a,(hl)
	rrca
	rrca
	rrca
	and $01
	ld l,a
	push hl
	m_Pac AC_DIR
	ld a,(hl)
	pop hl
	ld e,$00
	or a
	ld d,PACSPR_LYNEL_UP
	jr z,@front
	cp $02
	ld d,PACSPR_LYNEL_DOWN
	jr z,@front
	; de côté : deux images ; vers la droite : retourné
	cp $01
	jr nz,+
	ld e,$20
+
	ld a,PACSPR_LYNEL_SIDE
	add l
	ld d,a
	jr @colour
@front:
	bit 0,l
	jr z,@colour
	ld e,$20
@colour:
	m_Pac AC_SCARED
	ld a,(hl)
	or a
	jr nz,@scared
	; le rouge, le rose, le bleu, l'orange : les couleurs 2 à 5
	ld a,(pcCur)
	swap a
	and $0f
	inc a
	or e
	ld e,a
	jp sprite16
@scared:
	ld a,(pcPower)
	cp 50
	jr nc,+
	ld a,(wFrameCounter)
	and $08
	jr z,+
	inc e
+
	ld a,$06
	add e
	ld e,a
	jp sprite16

;;
; Les morceaux de Triforce scintillent
glitter:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wFrameCounter)
	and $0f
	ret nz
	ld a,(wFrameCounter)
	and $10
	ld hl,pacBgPalettes+2*8
	jr z,+
	ld hl,@dark
+
	ld bc,2*8<<8|$04
	jr setPalette
@dark:
	.dw $0000 $00ed $05d4 $22dc

;;
; Change une palette du décor
; @param	hl	Ses couleurs
; @param	b	Sa place (x 8)
; @param	c	Son bit
setPalette:
	ld a,:w2FadingBgPalettes
	ld ($ff00+R_SVBK),a
	ld a,b
	push bc
	ld de,w2FadingBgPalettes
	add e
	ld e,a
	ld b,$08
	call copyMemory
	pop bc
	ldh a,(<hDirtyBgPalettes)
	or c
	ldh (<hDirtyBgPalettes),a
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	ret

;;
; Un fondu s'arrête un rien avant les vraies couleurs : les voici
exactPalettes:
	ld a,:w2FadingBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,w2TilesetBgPalettes
	ld de,w2FadingBgPalettes
	ld b,$80
	call copyMemory
	ld a,$ff
	ldh (<hDirtyBgPalettes),a
	ldh (<hDirtySprPalettes),a
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	ret

;;
; La barre : les rubis, les morceaux de Triforce, les cœurs. Écrite deux fois, au-dessus du labyrinthe (la rangée 31)
; et au-dessous (la 17) : SCY montre l'une ou l'autre
hud:
	xor a
	ld (pcHud),a
	ld hl,PAC_MAP+17*32
	call @row
	ld hl,PAC_MAP+31*32
@row:
	push hl
	ld de,PAC_RUPEE<<8|$01
	call @tile
	ld a,(pcRupees+1)
	call @digit
	ld a,(pcRupees)
	swap a
	call @digit
	ld a,(pcRupees)
	call @digit
	; de la case 4 à la 8
	ld a,l
	add $04
	ld l,a
	ld a,(pcPieces)
	ld c,a
	ld b,$03
-
	ld de,PAC_PIECE<<8|$05
	ld a,c
	or a
	jr z,+
	dec c
	inc d
	dec e
+
	call @tile
	dec b
	jr nz,-
	ld a,l
	add $05
	ld l,a
	ld a,(pcLives)
	ld c,a
	ld b,$03
-
	ld de,PAC_HEART<<8|$05
	ld a,c
	or a
	jr z,+
	dec c
	inc d
+
	call @tile
	dec b
	jr nz,-
	pop hl
	; à l'écran : ses tuiles, ses couleurs (32 octets)
	push hl
	ld e,l
	ld a,h
	add PAC_TO_SCREEN
	ld d,a
	push de
	ldbc $01, :w5NameEntryCharacterGfx
	call queueDmaTransfer
	pop de
	inc e
	pop hl
	set 2,h
	ldbc $01, :w5NameEntryCharacterGfx
	jp queueDmaTransfer
@digit:
	and $0f
	add PAC_DIGITS
	ld d,a
	ld e,$04
@tile:
	ld (hl),d
	set 2,h
	ld (hl),e
	res 2,h
	inc l
	ret

; ==================================================================================================


run:
	ld a,(pcMode)
	rst_jumpTable
	.dw ready
	.dw play
	.dw points
	.dw caught
	.dw cleared
	.dw fade
	.dw next
	.dw leaving

; 3, 2, 1 : personne ne bouge ; on peut déjà choisir sa direction
ready:
	ld a,(wPaletteThread_mode)
	or a
	jp nz,draw
	call checkQuit
	call steer
	ld hl,pcTimer
	ld a,(hl)
	ld b,SND_DING
	cp 120
	jr z,@first
	cp 80
	jr z,@sound
	cp 40
	jr z,@sound
	dec (hl)
	jp nz,draw
	ld a,PACRUN_PLAY
	ld (pcMode),a
	ld a,SND_WHISTLE
	call playSound
	jp draw
@first:
	push hl
	push bc
	call exactPalettes
	pop bc
	pop hl
@sound:
	dec (hl)
	ld a,b
	call playSound
	jp draw

play:
	call checkQuit
	call steer
	call moveLink
	call lynels
	call touch
	; tout est ramassé ?
	ld a,(pcLeft)
	or a
	jp nz,draw
	ld a,(pcMode)
	cp PACRUN_PLAY
	jp nz,draw
	ld a,PACRUN_CLEARED
	ld (pcMode),a
	ld a,110
	ld (pcTimer),a
	ld a,SND_SOLVEPUZZLE_2
	call playSound
	jp draw

; Un Lynel battu : tout s'arrête un instant
points:
	call steer
	ld hl,pcTimer
	dec (hl)
	jp nz,draw
	ld a,PACRUN_PLAY
	ld (pcMode),a
	jp draw

caught:
	ld hl,pcTimer
	ld a,(hl)
	cp 100
	jr nz,+
	ld a,SND_LINK_DEAD
	call playSound
	ld hl,pcTimer
+
	dec (hl)
	jp nz,draw
	ld hl,pcLives
	dec (hl)
	ld a,PAC_LOST
	jp z,close
	; un cœur de moins : on repart, avec les rubis qui restent
	call placeAll
	call hud
	jp draw

; Le labyrinthe est vide : ses murs clignotent
cleared:
	ld hl,pcTimer
	dec (hl)
	jr z,@over
	ld a,(hl)
	and $07
	jp nz,draw
	bit 3,(hl)
	ld hl,pacBgPalettes+7*8
	jr z,+
	call wallPalettes
+
	ld bc,$0001
	call setPalette
	jp draw
@over:
	ld a,(pcLevel)
	cp $02
	ld a,PAC_WON
	jp z,close
	ld a,PACRUN_FADE
	ld (pcMode),a
	call draw
	jp fastFadeoutToWhite

; Le suivant : l'écran est blanc
fade:
	ld a,(wPaletteThread_mode)
	or a
	jp nz,draw
	ld hl,pcLevel
	inc (hl)
	call loadLevel
	ld a,PACRUN_NEXT
	ld (pcMode),a
	jp sendAttributes
next:
	call sendTiles
	xor a
	ld (pcMode),a
	call draw
	jp fastFadeinFromWhite

checkQuit:
	ld a,(wKeysJustPressed)
	bit BTN_BIT_START,a
	ret z
	pop hl
	xor a
; @param	a	PAC_WON, PAC_LOST, ou 0
close:
	ld d,a
	ld hl,pcRupees
	ldi a,(hl)
	ld e,a
	ld b,(hl)
	ld a,PACRUN_LEAVING
	ld (pcMode),a
	; à la borne : comment, et combien de rubis
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var32
	ld (hl),d
	inc l
	ld (hl),e
	inc l
	ld (hl),b
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	xor a
	ld (wcbaa+1),a
	; la musique de la maison
	ld a,(wActiveMusic2)
	ld (wActiveMusic),a
	call playSound
	ld a,SND_CLOSEMENU
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	call draw
	jp fastFadeoutToWhite
leaving:
	jp draw

; ==================================================================================================
; La borne, contre le mur chez Tarkin (dessinée dans le décor : tools/make_maison_dx.py)
; var30 : 0 rien, 1 le texte pose la question, 2 le jeu est ouvert
cabinet:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$08
	inc l
	ld (hl),$08
	ld e,Interaction.pressedAButton
	jp objectAddToAButtonSensitiveObjectList
@idle:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	ld (hl),$00
	dec a
	jr z,@answered
	dec a
	jr z,@back
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	ld (hl),$01
	ld bc,TX_5cd0
	jp showText

@answered:
	ld a,(wSelectedTextOption)
	or a
	ret nz
	ld (hl),$02
	ld l,Interaction.var32	; (var31 : pressedAButton)
	xor a
	ldi (hl),a
	ldi (hl),a
	ld (hl),a
	ld a,$91
	ld (wDisabledObjects),a
	ld a,d
	ld (wcbaa+1),a
	ld a,MENU_BALLADE_VOYAGE
	jp openMenu

; Les rubis ramassés sont à lui
@back:
	xor a
	ld (wDisabledObjects),a
	ld l,Interaction.var32
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld b,(hl)
	ld (wTextNumberSubstitution),a
	ld l,a
	ld h,b
	ld a,h
	ld (wTextNumberSubstitution+1),a
	or l
	jr z,+
	ld a,(wNumRupees)
	add l
	daa
	ld (wNumRupees),a
	ld a,(wNumRupees+1)
	adc h
	daa
	cp $10
	jr c,++
	ld a,$99
	ld (wNumRupees),a
	ld a,$09
++
	ld (wNumRupees+1),a
+
	ld a,c
	or a
	ret z
	dec a
	ld bc,TX_5cd1
	jp nz,showText
	ld a,SND_GETSEED
	call playSound
	ld bc,TX_5cd2
	jp showText

.include "code/ages/balladePacData.s"
pacMaps:
	.incbin "data/ages/pacman/maps.bin"
