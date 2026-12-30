; ==================================================================================================
; BALLADE: le grand huit des Lynels, le 3e jeu du forain, en plein écran.
;
; Trois rails côte à côte qui montent, plongent et font des loopings. Link est dans un chariot, sur le rail du
; milieu ; des Lynels, plein, le suivent, accélèrent, se mettent à sa hauteur, lui donnent un coup d'épée ou le
; doublent, et restent juste devant lui, à portée. Une direction (devant, en haut, derrière, en bas) et B (ou A) : son coup d'épée, qui les fait reculer ; au
; quatrième, un Lynel déraille. Gardé enfoncé : le coup tournoyant, tout autour, qui compte double. Il faut passer
; l'arrivée en premier. Un coup reçu : le chariot ralentit, les autres passent.
;
; Le forain (balladeCreuse.main) l'ouvre par le menu de voyage (MENU_BALLADE_VOYAGE, comme le tuto) :
; wChariot dit quel circuit ; au retour, il a CHARIOT_WON ou CHARIOT_LOST en plus, rien si Link est parti (Start).
;
; Les circuits, la caméra, les images : tools/make_chariot.py. Le chemin a un point tous les 2 points d'écran (un
; « pas ») ; la place d'un Lynel est comptée en pas, devant (+) ou derrière (-) Link. Toutes les variables sont en
; banque 5 ($da00, w5Chariot), que tout ce code garde ouverte ; la carte de l'écran aussi ($d000).
; ==================================================================================================
.define CHARIOT_MUSIC		$0c	; « Lift Off! »
.define CHARIOT_MAX		9	; Lynels à la fois

; Un Lynel (16 octets)
.define LY_ON		0	; 0 pas là, 1 il roule, 2 il a déraillé
.define LY_RAIL		1	; 0 en haut, 1 celui de Link, 2 en bas
.define LY_POS		2	; sa place par rapport à Link : 256es de pas, puis pas
.define LY_SPEED	4	; par rapport à Link, en 32es de point par image
.define LY_HP		5
.define LY_MODE		6	; LYMODE_...
.define LY_TIMER	7
.define LY_FLASH	8	; il vient d'être touché
.define LY_GOAL		9	; sa place dans la meute, derrière
.define LY_X		10	; à l'écran (déraillé : 256es, puis points)
.define LY_Y		12
.define LY_VX		14	; déraillé : 16es de point par image
.define LY_VY		15

.define LYMODE_PACK	0	; dans la meute
.define LYMODE_CHASE	1	; il vient à la hauteur de Link
.define LYMODE_STRIKE	2	; il lève son épée
.define LYMODE_PASS	3	; il double, il reste devant
.define LYMODE_HIT	4	; il recule d'un coup

.define chLynels	w5Chariot
.define chMode		w5Chariot+$a0	; le compte à rebours, la course, l'arrivée, on s'en va
.define chTimer		w5Chariot+$a1
.define chPos		w5Chariot+$a2	; la place de Link : 256es de pas, puis pas (3 octets)
.define chX		w5Chariot+$a5	; ce que dit le chemin à cet endroit : x (2), y, angle, caméra x (2), y, vitesse
.define chY		w5Chariot+$a7
.define chAngle		w5Chariot+$a8
.define chCamX		w5Chariot+$a9
.define chCamY		w5Chariot+$ab
.define chPathSpeed	w5Chariot+$ac
.define chPoint		w5Chariot+$ad	; le même, pour un Lynel (8 octets)
.define chRide		w5Chariot+$b5
.define chNextCol	w5Chariot+$b6	; la prochaine colonne de la carte (2 octets)
.define chNewCols	w5Chariot+$b8	; combien attendent d'aller à l'écran
.define chFlush		w5Chariot+$b9
.define chDir		w5Chariot+$ba	; où Link regarde : 0 devant, 1 en haut, 2 derrière, 3 en bas
.define chSwing		w5Chariot+$bb	; son coup d'épée : les images qui restent
.define chSpin		w5Chariot+$bc	; le coup tournoyant
.define chCharge	w5Chariot+$bd
.define chStun		w5Chariot+$be	; touché : pas de coup
.define chSafe		w5Chariot+$bf	; touché : il clignote
.define chSlow		w5Chariot+$c0	; touché : le chariot ralentit
.define chLoss		w5Chariot+$c1	; ce que le chariot a perdu à cette image (2 octets)
.define chCap		w5Chariot+$c3	; la vitesse, au plus (l'arrivée)
.define chRank		w5Chariot+$c4
.define chKills		w5Chariot+$c5	; en décimal
.define chHudRank	w5Chariot+$c6	; ce que montre la barre
.define chHudKills	w5Chariot+$c7
.define chCur		w5Chariot+$c8	; le Lynel en cours (son adresse)
.define chOther		w5Chariot+$c9
.define chBodyX		w5Chariot+$ca	; Link à l'écran
.define chBodyY		w5Chariot+$cb
.define chBodyImage	w5Chariot+$cc	; les images déjà envoyées à l'écran
.define chCartImage	w5Chariot+$cd
.define chSwordImage	w5Chariot+$ce
.define chAttack	w5Chariot+$cf	; avant qu'un autre quitte la meute
.define chSpawn		w5Chariot+$d0	; avant qu'un autre arrive
.define chAlive		w5Chariot+$d1
.define chBusy		w5Chariot+$d2	; ceux qui ont quitté la meute
.define chSprint	w5Chariot+$d3	; 1 : la fin approche
.define chImpact	w5Chariot+$d4	; un choc à l'écran : images, x, y
.define chImpactX	w5Chariot+$d5
.define chImpactY	w5Chariot+$d6
.define chTmp		w5Chariot+$d7
.define chDamage	w5Chariot+$d8
.define chResult	w5Chariot+$d9
.define chColBuffer	w5Chariot+$100	; une colonne (64 octets)
.define chWindow	w5Chariot+$140	; la barre du bas : 2 rangées, puis leurs attributs (128 octets)

.define CHARIOT_REACH	11	; à combien de pas l'épée touche, en haut et en bas
.define CHARIOT_REACH_FRONT 24	; et devant (sur les deux rails de côté)
.define CHARIOT_LEAD	11	; ceux qui doublent restent à cette distance devant Link, ou au double
.define CHARIOT_SWING	14	; la durée d'un coup
.define CHARIOT_SPIN	24
.define CHARIOT_CHARGE	34

; hl = le champ \1 du Lynel en cours
.macro m_Lynel
	ld a,(chCur)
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
	ld b,$00
	call clearMemory
	ld a,$03
	call setMusicVolume
	ld a,(wChariot)
	and $01
	ld (chRide),a

	call disableLcd
	; Le décor (512 tuiles, avec la barre), les Lynels, les petites images
	ld a,(chRide)
	or a
	ld hl,chariot_tiles1
	jr z,+
	ld hl,chariot_tiles2
+
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld de,$8800
	call @tiles
	ld de,$9000
	call @tiles
	ld de,$8801
	call @tiles
	ld de,$9001
	call @tiles
	ld hl,chariot_misc
	ld c,:chariot_misc
	ld de,$8000
	call @tiles
	ld hl,chariot_lynels
	ld c,:chariot_lynels
	ld de,$8001
	call @tiles

	; Link, au départ, dans la première partie du quai
	ld hl,chPos+1
	ld (hl),<CHARIOT_START
	inc l
	ld (hl),>CHARIOT_START
	ld a,$ff
	ld (chBodyImage),a
	ld (chCartImage),a
	ld (chSwordImage),a
	ld (chHudRank),a
	ld a,$01
	ld (chRank),a
	ld a,$3f
	ld (chCap),a
	ld a,$02
	ld (chDir),a
	call readLink
	; la carte, à partir de la caméra
	call cameraColumn
	ld a,l
	ld (chNextCol),a
	ld a,h
	ld (chNextCol+1),a
	ld b,28
-
	push bc
	call loadColumn
	pop bc
	dec b
	jr nz,-
	xor a
	ld (chNewCols),a
	call sendAttributes
	call sendTiles
	; la meute, déjà là
	ld b,5
-
	push bc
	call newLynel
	pop bc
	dec b
	jr nz,-
	ld a,90
	ld (chAttack),a
	ld (chSpawn),a

	call buildWindow
	call loadPalettes
	ld a,$15
	call loadGfxRegisterStateIndex
	ld a,VIEW_H_CHARIOT
	ld (wGfxRegs1.WINY),a
	ld (wGfxRegs2.WINY),a
	ld a,$07
	ld (wGfxRegs1.WINX),a
	ld (wGfxRegs2.WINX),a
	call setCamera
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld a,CHARIOT_MUSIC
	ld (wActiveMusic),a
	call playSound
	ld a,200
	ld (chTimer),a
	call draw
	jp fastFadeinFromWhite

@tiles:
	push hl
	push bc
	ld b,$7f
	call queueDmaTransfer
	pop bc
	pop hl
	ld a,h
	add $08
	ld h,a
	ret

.define VIEW_H_CHARIOT $80

;;
loadPalettes:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,chariotBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,$80	; (puis celles des sprites)
	call copyMemory
	; la tunique
	call balladeTunicColor
	ld hl,w2TilesetSprPalettes+4
	ld a,c
	ldi (hl),a
	ld (hl),b
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	ret

; ==================================================================================================
; Le chemin et la carte

;;
; @param	hl	Une place sur le chemin (en pas)
; @param	de	Où copier ses 8 octets
readPath:
	push de
	ld a,h
	srl a
	srl a
	ld c,a
	add a
	add c
	ld c,a			; 3 octets par morceau de 1024
	ld a,h
	and $03
	ld h,a
	add hl,hl
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	ld a,(chRide)
	or a
	ld hl,chariot_path1
	jr z,+
	ld hl,chariot_path2
+
	ld a,c
	rst_addAToHl
	ld b,(hl)
	inc hl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	add hl,de
	pop de
	ld c,$08
	jp copyBytesFromBank

readLink:
	ld hl,chPos+1
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld de,chX
	jp readPath

;;
; @param[out]	hl	La première colonne à l'écran
cameraColumn:
	ld hl,chCamX
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	srl h
	rr l
	srl h
	rr l
	srl h
	rr l
	ret

;;
; La prochaine colonne, dans la carte (rien au bout du circuit)
loadColumn:
	ld a,(chRide)
	ld hl,chariotColumns
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	ld hl,chNextCol
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	push hl
	ld a,l
	sub c
	ld a,h
	sbc b
	pop de
	ret nc

	; son morceau (de 128 colonnes), et où elle est dedans
	ld a,e
	add a
	ld a,d
	rla
	ld c,a
	add a
	add c
	ld c,a
	ld a,e
	and $7f
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	push de
	ld d,h
	ld e,l
	ld a,(chRide)
	or a
	ld hl,chariot_map1
	jr z,+
	ld hl,chariot_map2
+
	ld a,c
	rst_addAToHl
	ld b,(hl)
	inc hl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	add hl,de
	ld de,chColBuffer
	ld c,$40
	call copyBytesFromBank

	pop hl
	ld a,l
	and $1f
	ld c,a
	inc hl
	ld a,l
	ld (chNextCol),a
	ld a,h
	ld (chNextCol+1),a
	ld hl,chNewCols
	inc (hl)
	; de haut en bas : les tuiles ($d000), puis les attributs ($d400)
	ld h,>w5NameEntryCharacterGfx
	ld l,c
	ld bc,$0020
	ld de,chColBuffer
-
	ld a,(de)
	ld (hl),a
	add hl,bc
	inc e
	bit 6,e
	jr z,-
	ret

;;
; Les colonnes qui arrivent, à droite de l'écran ; la carte part à l'écran en deux images
scrollMap:
	ld a,(chFlush)
	or a
	jr z,+
	dec a
	ld (chFlush),a
	jr z,sendTiles
	jr sendAttributes
+
	; en avance de moins de 28 colonnes ?
	call cameraColumn
	ld a,(chNextCol)
	sub l
	push af
	cp 28
	call c,loadColumn
	pop af
	ld b,a
	ld a,(chNewCols)
	or a
	ret z
	cp $04
	jr nc,+
	ld a,b
	cp 23
	ret nc
+
	xor a
	ld (chNewCols),a
	ld a,$02
	ld (chFlush),a
	ret

sendAttributes:
	ld hl,w5NameEntryCharacterGfx+$400
	ld de,$9801
	jr ++
sendTiles:
	ld hl,w5NameEntryCharacterGfx
	ld de,$9800
++
	ldbc $3f, :w5NameEntryCharacterGfx
	jp queueDmaTransfer

; ==================================================================================================
; Les images

;;
; @param	a	Une rangée de chariotOffsets
; @param	hl	Une place sur le chemin, lue (chX ou chPoint)
; @param[out]	b,c	Où dessiner (pour sprite16)
; @param[out]	cflag	c : à l'écran
place:
	; la rangée (64 octets), l'angle (2)
	rrca
	rrca
	ld e,a
	and $01
	ld d,a
	ld a,e
	and $c0
	ld e,a
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	add a
	or e
	ld e,a
	push hl
	ld hl,chariotOffsets
	add hl,de
	ldi a,(hl)
	ld c,a			; x
	ld a,(hl)
	pop hl
	dec hl
	; y : y + décalage - caméra + 8
	add (hl)
	ld b,a
	ld a,(chCamY)
	cpl
	inc a
	add b
	add $08
	ld b,a
	dec hl
	; x : sur 16 bits
	ld a,c
	add a
	sbc a
	ld d,a			; (le signe)
	ld a,(hl)
	dec hl
	ld l,(hl)
	ld h,a
	ld e,c
	add hl,de
	ld a,(chCamX)
	ld e,a
	ld a,l
	sub e
	ld c,a
	ld a,(chCamX+1)
	ld e,a
	ld a,h
	sbc e
	ld d,a
	; -7 à 167
	ld a,c
	add $08
	ld e,a
	ld a,d
	adc $00
	jr nz,@no
	ld a,e
	cp $b0
	ret nc
	ld a,b
	cp $88
	ret
@no:
	or a
	ret

;;
; Une image de 16 x 16
; @param	b,c	Où
; @param	d	Sa première tuile
; @param	e	Ses attributs ($60 : tête en bas)
sprite16:
	ldh a,(<hOamTail)
	cp $a0-4
	ret nc
	ld l,a
	ld h,>wOam
	ld a,b
	ldi (hl),a
	ld a,c
	ldi (hl),a
	ld a,d
	bit 6,e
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
	bit 6,e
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
; Tout ce qui bouge ; les premiers dessinés sont devant
draw:
	call drawHudMarker
	call drawImpact
	call drawLink
	ld a,<chLynels
-
	ld (chCur),a
	call drawLynel
	ld a,(chCur)
	add $10
	cp <chLynels+CHARIOT_MAX*16
	jr c,-
	ret

drawImpact:
	ld hl,chImpact
	ld a,(hl)
	or a
	ret z
	dec (hl)
	cp $07
	ld d,$0c
	jr nc,+
	ld d,$10
+
	inc l
	ld c,(hl)
	inc l
	ld b,(hl)
	ld e,$07
	jp sprite16

drawLink:
	; Son corps, son chariot : où
	ld a,$04
	ld hl,chX
	call place
	ld a,c
	ld (chBodyX),a
	ld a,b
	ld (chBodyY),a
	call swordAngle
	jr nz,+
	; L'épée
	push af
	call loadSword
	pop af
	ld hl,chariotSwordOffsets
	rst_addDoubleIndex
	ld a,(chBodyX)
	add (hl)
	ld c,a
	inc hl
	ld a,(chBodyY)
	add (hl)
	ld b,a
	ld de,$0803
	call sprite16
+
	call loadBody
	; (touché : il clignote)
	ld a,(chSafe)
	bit 2,a
	jr nz,+
	ld a,(chBodyX)
	ld c,a
	ld a,(chBodyY)
	ld b,a
	ld de,$0000
	call sprite16
+
	call loadCart
	ld a,$03
	ld hl,chX
	call place
	ld de,$0401
	jp sprite16

;;
; @param[out]	a	L'angle de l'épée
; @param[out]	zflag	nz : elle n'est pas sortie
swordAngle:
	ld a,(chSpin)
	or a
	jr z,+
	; un tour complet et demi, vers l'arrière
	add a
	jr @here
+
	ld a,(chSwing)
	or a
	jr nz,+
	ld a,(chCharge)
	cp CHARIOT_CHARGE
	jr nc,@charged
	or $01
	ret
@charged:
	xor a
	jr @here
+
	ld hl,@arc
	rst_addAToHl
	ld a,(hl)
@here:
	ld b,a
	ld a,(chDir)
	add a
	add a
	add a
	add b
	ld b,a
	ld a,(chAngle)
	add b
	and $1f
	ld b,a
	xor a
	ld a,b
	ret
; (chSwing descend)
@arc:
	.db 0 0 0 0 0 0 0 0 0 1 3 5 6 7 8

;;
; Les images de Link, tournées comme les rails : envoyées seulement si elles changent
loadBody:
	; la pose : où il regarde, + 4 s'il frappe
	ld a,(chSwing)
	ld b,a
	ld a,(chSpin)
	or b
	ld a,(chDir)
	jr z,+
	add $04
+
	; (le coup tournoyant : il tourne)
	ld b,a
	ld a,(chSpin)
	or a
	jr z,+
	srl a
	srl a
	and $03
	add $04
	ld b,a
+
	ld a,b
	rrca
	rrca
	rrca
	ld b,a			; la pose x 32
	ld a,(chAngle)
	add b
	ld hl,chBodyImage
	cp (hl)
	ret z
	ld (hl),a
	; 128 images de 64 octets par morceau
	ld b,a
	ld hl,chariot_link
	bit 7,a
	jr z,+
	ld hl,chariot_link+3
+
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,b
	and $7f
	call imageAddress
	ld de,$8000
	ld b,$03
	jp queueDmaTransfer
loadCart:
	ld a,(chAngle)
	ld hl,chCartImage
	cp (hl)
	ret z
	ld (hl),a
	ld hl,chariot_cart
	call imageAddress
	ld c,:chariot_cart
	ld de,$8040
	ld b,$03
	jp queueDmaTransfer
loadSword:
	ld hl,chSwordImage
	cp (hl)
	ret z
	ld (hl),a
	ld hl,chariot_sword
	call imageAddress
	ld c,:chariot_sword
	ld de,$8080
	ld b,$03
	jp queueDmaTransfer

; hl += a * 64 (c, de gardé)
imageAddress:
	ld e,a
	srl a
	srl a
	ld d,a
	ld a,e
	rrca
	rrca
	and $c0
	ld e,a
	add hl,de
	ret

;;
; Le Lynel en cours : où il est (gardé dans LY_X+1, LY_Y+1), et son image
drawLynel:
	m_Lynel LY_ON
	ld a,(hl)
	or a
	ret z
	dec a
	jr nz,@off
	; sa place sur le chemin
	call lynelPoint
	m_Lynel LY_RAIL
	ld a,(hl)
	ld hl,chPoint
	call place
	push af
	m_Lynel LY_X+1
	ld (hl),c
	inc l
	inc l
	ld (hl),b
	pop af
	ret nc
	; l'image : l'épée levée ou non, l'angle (au-delà d'un demi-tour : la même, tête en bas)
	m_Lynel LY_MODE
	ld a,(hl)
	cp LYMODE_STRIKE
	ld d,$00
	jr nz,+
	ld d,$40
+
	ld a,(chPoint+3)
@image:
	ld e,$08
	bit 4,a
	jr z,+
	ld e,$68
+
	and $0f
	add a
	add a
	add d
	ld d,a
	; sa couleur : les coups qui lui restent ; touché, ou sur le point de frapper : il clignote
	m_Lynel LY_FLASH
	ld a,(hl)
	bit 1,a
	jr nz,@white
	m_Lynel LY_MODE
	ldi a,(hl)
	cp LYMODE_STRIKE
	jr nz,+
	ld a,(hl)
	cp 20
	jr nc,+
	bit 1,a
	jr nz,@white
+
	m_Lynel LY_HP
	ld a,$06
	sub (hl)
	jr ++
@white:
	ld a,$06
++
	or e
	ld e,a
	jp sprite16

; Il a déraillé : il tournoie
@off:
	m_Lynel LY_Y+1
	ld b,(hl)
	dec l
	dec l
	ld c,(hl)
	m_Lynel LY_HP
	ld (hl),$01
	ld d,$00
	ld a,(wFrameCounter)
	and $1f
	jr @image

;;
; La place du Lynel en cours sur le chemin -> chPoint
lynelPoint:
	m_Lynel LY_POS
	ldi a,(hl)
	ld e,a
	ld d,(hl)
	; Link + lui (24 bits ; lui : avec son signe)
	ld a,(chPos)
	add e
	ld a,(chPos+1)
	adc d
	ld l,a
	ld a,(chPos+2)
	adc $00
	bit 7,d
	jr z,+
	dec a
+
	ld h,a
	ld de,chPoint
	jp readPath

; --- La barre du bas : la place de Link (avec la couronne s'il est premier), le circuit, les Lynels déraillés
buildWindow:
	ld hl,chWindow
	ld b,$40
	ld a,CHARIOT_BLANK
	call fillMemory
	ld b,$40
	ld a,$08
	call fillMemory
	; le circuit : de 40 à 128
	ld hl,chWindow+5
	ld b,11
-
	ld (hl),CHARIOT_LINE
	set 5,l
	ld (hl),CHARIOT_LINE+1
	res 5,l
	inc l
	dec b
	jr nz,-
	dec l
	ld (hl),CHARIOT_FLAG
	set 5,l
	ld (hl),CHARIOT_FLAG+1
	; la tête de Lynel
	ld hl,chWindow+16
	ld a,CHARIOT_FACE
	call windowTile
	ld a,CHARIOT_FACE+2
	call windowTile
updateWindow:
	ld a,(chRank)
	ld hl,chHudRank
	cp (hl)
	jr nz,+
	ld a,(chKills)
	inc l
	cp (hl)
	ret z
+
	ld a,(chRank)
	ld (chHudRank),a
	ld hl,chWindow+3
	add a
	add CHARIOT_DIGITS
	call windowTile
	; premier : la couronne ; sinon le chiffre est en rose
	ld a,(chRank)
	dec a
	ld bc,CHARIOT_CROWN<<8|$08
	jr z,+
	ld bc,CHARIOT_BLANK<<8|$09
+
	ld hl,chWindow+1
	ld a,b
	call windowTile
	ld a,(chRank)
	dec a
	ld a,b
	jr nz,+
	add $02
+
	call windowTile
	ld hl,chWindow+$43
	ld (hl),c
	set 5,l
	ld (hl),c
	; les Lynels
	ld a,(chKills)
	ld (chHudKills),a
	ld b,a
	ld hl,chWindow+18
	swap a
	and $0f
	add a
	add CHARIOT_DIGITS
	call windowTile
	ld a,b
	and $0f
	add a
	add CHARIOT_DIGITS
	call windowTile
	ld hl,chWindow
	ld de,$9c00
	ldbc $03, :w5Chariot
	call queueDmaTransfer
	ld hl,chWindow+$40
	ld de,$9c01
	ldbc $03, :w5Chariot
	jp queueDmaTransfer

; Une tuile et celle d'en dessous ; hl : à droite
windowTile:
	ld (hl),a
	inc a
	set 5,l
	ldi (hl),a
	res 5,l
	ret

;;
; La tête de Link, sur le circuit ; et, au départ et à l'arrivée, un grand chiffre
drawHudMarker:
	; la place / 32 x chariotProgress / 256
	ld hl,chPos+1
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld b,$05
-
	srl h
	rr l
	dec b
	jr nz,-
	ld c,l
	ld a,(chRide)
	ld hl,chariotProgress
	rst_addAToHl
	ld e,(hl)
	ld d,$00
	ld hl,$0000
	ld b,$08
-
	add hl,hl
	sla c
	jr nc,+
	add hl,de
+
	dec b
	jr nz,-
	ld a,h
	cp 80
	jr c,+
	ld a,80
+
	add 40+4
	ld c,a
	ldh a,(<hOamTail)
	ld l,a
	ld h,>wOam
	ld (hl),VIEW_H_CHARIOT+16
	inc l
	ld (hl),c
	inc l
	ld (hl),$3c		; (la tête : après la couronne)
	inc l
	ld (hl),$00
	inc l
	ld a,l
	ldh (<hOamTail),a

	; un grand chiffre ?
	ld a,(chMode)
	or a
	jr z,@countdown
	cp $02
	ret nz
	; l'arrivée : la place, et la couronne
	ld a,(chRank)
	ldbc 60, 80
	dec a
	jr nz,@digit
	ld a,(wFrameCounter)
	and $10
	rrca
	rrca
	rrca
	ld b,a
	ld a,44
	add b
	ld b,a
	ld de,$3801
	call sprite16
	ldbc 60, 80
	xor a
	jr @digit
@countdown:
	ld a,(chTimer)
	cp 150
	ret nc
	; 3, 2, 1
	ld b,$ff
-
	inc b
	sub 50
	jr nc,-
	ld a,b
	ldbc 52, 80
@digit:
	add a
	add a
	add $14
	ld d,a
	ld e,$00
	jp sprite16

; ==================================================================================================
run:
	ld a,(chMode)
	rst_jumpTable
	.dw countdown
	.dw race
	.dw finish
	.dw leaving

; Au départ : les chariots attendent
countdown:
	ld a,(wPaletteThread_mode)
	or a
	jr nz,@draw
	call steer
	ld hl,chTimer
	dec (hl)
	ld a,(hl)
	or a
	jr z,@go
	cp 149
	jr z,@beep
	cp 99
	jr z,@beep
	cp 49
	jr nz,@draw
@beep:
	ld a,SND_DING
	call playSound
	jr @draw
@go:
	ld a,$01
	ld (chMode),a
	ld a,SND_WHISTLE
	call playSound
@draw:
	call neon
	jp draw

race:
	call checkQuit
	call advance
	call steer
	call control
	call lynels
	call rank
	call updateWindow
	call scrollMap
	call neon
	call clack
	; l'arrivée ?
	ld a,(chRide)
	ld hl,chariotFinish
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	ld hl,chPos+1
	ldi a,(hl)
	sub c
	ld a,(hl)
	sbc b
	jp c,draw
	ld a,$02
	ld (chMode),a
	ld a,170
	ld (chTimer),a
	ld a,(chRank)
	dec a
	ld bc,CHARIOT_WON<<8|SND_SOLVEPUZZLE_2
	jr z,+
	ld bc,CHARIOT_LOST<<8|SND_ERROR
+
	ld a,b
	ld (chResult),a
	ld a,c
	call playSound
	jp draw

; Passé l'arrivée : tout le monde ralentit, jusqu'au quai
finish:
	ld hl,chTimer
	ld a,(hl)
	or a
	jr z,close
	dec (hl)
	and $01
	jr nz,+
	ld hl,chCap
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
+
	xor a
	ld (chSwing),a
	ld (chSpin),a
	ld (chCharge),a
	call advance
	call derailed
	call updateWindow
	call scrollMap
	call neon
	jp draw

checkQuit:
	ld a,(wKeysJustPressed)
	bit BTN_BIT_START,a
	ret z
	pop hl
	xor a
	ld (chResult),a
close:
	ld a,(chResult)
	ld hl,wChariot
	or (hl)
	ld (hl),a
	ld a,$03
	ld (chMode),a
	xor a
	ld (wcbaa+1),a
	; la musique de la plage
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

;;
; Les chariots avancent (Link ; les autres sont comptés par rapport à lui) ; la caméra
advance:
	ld a,(chPathSpeed)
	ld hl,chCap
	cp (hl)
	jr c,+
	ld a,(hl)
+
	; 16es de point -> 256es de pas : x 8
	ld l,a
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	ld bc,$0000
	ld a,(chSlow)
	or a
	jr z,+
	dec a
	ld (chSlow),a
	; touché : la moitié seulement
	srl h
	rr l
	ld b,h
	ld c,l
+
	ld a,c
	ld (chLoss),a
	ld a,b
	ld (chLoss+1),a
	ld a,(chPos)
	add l
	ld (chPos),a
	ld a,(chPos+1)
	adc h
	ld (chPos+1),a
	jr nc,+
	ld hl,chPos+2
	inc (hl)
+
	call readLink
setCamera:
	ld a,(chCamX)
	ld (wGfxRegs1.SCX),a
	ld (wGfxRegs2.SCX),a
	ld a,(chCamY)
	ld (wGfxRegs1.SCY),a
	ld (wGfxRegs2.SCY),a
	ret

;;
; La première montée : la chaîne, clac, clac
clack:
	ld a,(chPos+2)
	cp $02
	ret nc
	ld a,(chAngle)
	or a
	ret z
	ld a,(wFrameCounter)
	and $0f
	ret nz
	ld a,SND_SWITCH
	jp playSound

;;
; Les néons : leurs trois couleurs tournent
neon:
	ld a,(wFrameCounter)
	and $07
	ret nz
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,:w2FadingBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,w2FadingBgPalettes+6*8+2
	ldi a,(hl)
	ld c,a
	ldi a,(hl)
	ld b,a
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	push de
	ldi a,(hl)
	ld e,a
	ld a,(hl)
	ld d,a
	ld a,b
	ldd (hl),a
	ld a,c
	ldd (hl),a
	ld a,d
	ldd (hl),a
	ld a,e
	ldd (hl),a
	pop de
	ld a,d
	ldd (hl),a
	ld (hl),e
	ld hl,hDirtyBgPalettes
	set 6,(hl)
	ld a,:w5Chariot
	ld ($ff00+R_SVBK),a
	ret

; ==================================================================================================
; Link

;;
; Où il regarde : la direction appuyée, vue à l'écran (dans un looping, le chariot est tourné)
steer:
	ld a,(chSwing)
	ld b,a
	ld a,(chSpin)
	or b
	ret nz
	ld a,(wKeysPressed)
	and $f0
	ret z
	ld b,$00
	bit BTN_BIT_RIGHT,a
	jr nz,+
	inc b
	bit BTN_BIT_UP,a
	jr nz,+
	inc b
	bit BTN_BIT_LEFT,a
	jr nz,+
	inc b
+
	ld a,(chAngle)
	ld hl,chariotQuarters
	rst_addAToHl
	ld a,b
	sub (hl)
	and $03
	ld (chDir),a
	ret

;;
; Son épée
control:
	ld hl,chSafe
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
+
	ld hl,chStun
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	xor a
	ld (chCharge),a
	ret
+
	ld a,(chSpin)
	or a
	jr z,+
	dec a
	ld (chSpin),a
	ld a,$02
	ld (chDamage),a
	; tout autour
	ld b,$00
	call hitRail
	ld b,$01
	call hitRail
	ld b,$02
	call hitRail
	ld b,$03
	jp hitRail
+
	ld a,(chSwing)
	or a
	jr z,+
	dec a
	ld (chSwing),a
	cp 4
	jr c,++
	cp 12
	jr nc,++
	ld a,$01
	ld (chDamage),a
	ld a,(chDir)
	ld b,a
	call hitRail
++
	ret
+
	ld a,(wKeysJustPressed)
	and BTN_A|BTN_B
	jr nz,@swing
	ld a,(wKeysPressed)
	and BTN_A|BTN_B
	ld hl,chCharge
	jr z,@released
	ld a,(hl)
	cp CHARIOT_CHARGE
	ret nc
	inc (hl)
	ld a,(hl)
	cp CHARIOT_CHARGE
	ret nz
	ld a,SND_CHARGE_SWORD
	jp playSound
@released:
	ld a,(hl)
	ld (hl),$00
	cp CHARIOT_CHARGE
	ret c
	ld a,CHARIOT_SPIN
	ld (chSpin),a
	ld a,SND_SWORDSPIN
	jp playSound
@swing:
	xor a
	ld (chCharge),a
	ld a,CHARIOT_SWING
	ld (chSwing),a
	ld a,SND_SWORDSLASH
	jp playSound

;;
; Son épée touche les Lynels à portée
; @param	b	De quel côté : 1 en haut, 2 derrière, 3 en bas ; 0 devant (en haut et en bas)
hitRail:
	dec b
	ld a,<chLynels
@next:
	ld (chCur),a
	push bc
	call @check
	pop bc
	ld a,(chCur)
	add $10
	cp <chLynels+CHARIOT_MAX*16
	jr c,@next
	ret
@check:
	m_Lynel LY_ON
	ldi a,(hl)
	dec a
	ret nz
	ld a,(hl)
	bit 7,b
	jr z,+
	; devant : sur les rails de côté
	dec a
	ret z
	jr ++
+
	cp b
	ret nz
++
	inc l
	inc l
	ld c,(hl)		; ses pas
	m_Lynel LY_FLASH
	ld a,(hl)
	or a
	ret nz
	ld a,c
	bit 7,b
	jr z,+
	cp CHARIOT_REACH_FRONT+1
	ret nc
	jr @hit
+
	dec b
	jr z,@behind
	add CHARIOT_REACH
	cp 2*CHARIOT_REACH+1
	ret nc
	jr @hit
@behind:
	add 24
	cp 23
	ret nc

@hit:
	ld (hl),16
	; l'étoile du choc
	m_Lynel LY_X+1
	ld c,(hl)
	inc l
	inc l
	ld b,(hl)
	call impact
	m_Lynel LY_HP
	ld a,(chDamage)
	ld c,a
	ld a,(hl)
	sub c
	jr z,@derail
	jr c,@derail
	ld (hl),a
	inc l
	ld (hl),LYMODE_HIT
	inc l
	ld (hl),18
	m_Lynel LY_SPEED
	ld (hl),-68
	ld a,SND_DAMAGE_ENEMY
	jp playSound
@derail:
	; il s'envole, en arrière
	m_Lynel LY_ON
	ld (hl),$02
	m_Lynel LY_VX
	ld (hl),-36
	inc l
	ld (hl),-58
	ld hl,chKills
	ld a,(hl)
	add $01
	daa
	jr c,+
	ld (hl),a
+
	ld a,SND_KILLENEMY
	jp playSound

; @param	b,c	Un choc, à cet endroit de l'écran
impact:
	ld hl,chImpact
	ld (hl),12
	inc l
	ld (hl),c
	inc l
	ld (hl),b
	ret

; ==================================================================================================
; Les Lynels

lynels:
	; combien sont là, combien ont quitté la meute
	ld bc,$0000
	ld hl,chLynels
	ld de,$0010
-
	ld a,(hl)
	dec a
	jr nz,+
	inc b
	ld a,l
	add LY_MODE
	ld l,a
	ld a,(hl)
	or a
	jr z,++
	inc c
++
	ld a,l
	sub LY_MODE
	ld l,a
+
	add hl,de
	ld a,l
	cp <chLynels+CHARIOT_MAX*16
	jr c,-
	ld a,b
	ld (chAlive),a
	ld a,c
	ld (chBusy),a

	call isSprint
	call recruit
	call spawn

	ld a,<chLynels
-
	ld (chCur),a
	call updateLynel
	ld a,(chCur)
	add $10
	cp <chLynels+CHARIOT_MAX*16
	jr c,-
	ret

;;
; Les réglages du circuit : Lynels à la fois, hors de la meute à la fois, entre deux départs, avant de frapper,
; vitesse pour venir, vitesse pour doubler, entre deux arrivées
; @param	a	Lequel
; @param[out]	a	Sa valeur (bc, de gardés)
setting:
	ld hl,@settings
	rst_addAToHl
	ld a,(chRide)
	or a
	jr z,+
	ld a,$07
	rst_addAToHl
+
	ld a,(hl)
	ret
@settings:
	.db 8 4 64 50 34 20 60
	.db 9 4 44 40 42 25 40

; Les derniers 240 pas : tout le monde double
isSprint:
	ld a,(chRide)
	ld hl,chariotFinish
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,(hl)
	sub 240
	ld c,a
	jr nc,+
	dec b
+
	ld hl,chPos+1
	ldi a,(hl)
	sub c
	ld a,(hl)
	sbc b
	ld a,$01
	jr nc,+
	dec a
+
	ld (chSprint),a
	ret

;;
; De temps en temps, un Lynel quitte la meute
recruit:
	ld hl,chAttack
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	ld a,(chSprint)
	or a
	jr nz,+
	ld a,$01
	call setting
	ld b,a
	ld a,(chBusy)
	cp b
	ret nc
+
	; un rail au hasard (ou le suivant) : le premier de sa file (celui de derrière serait bloqué), s'il n'arrive pas
	; de loin
	call getRandomNumber
	and $03
	ld e,a
	ld d,$03
@rail:
	ld a,e
	cp $03
	jr c,+
	ld e,$00
+
	ldbc $00, 128-70
	ld hl,chLynels
@one:
	ld a,(hl)
	dec a
	jr nz,@next
	inc l
	ld a,(hl)
	cp e
	jr nz,@next
	ld a,l
	add LY_MODE-LY_RAIL
	ld l,a
	ld a,(hl)
	or a
	jr nz,@next
	ld a,l
	sub LY_MODE-LY_POS-1
	ld l,a
	ld a,(hl)
	add 128
	cp c
	jr c,@next
	ld c,a
	ld a,l
	and $f0
	inc a
	ld b,a
@next:
	ld a,l
	and $f0
	add $10
	ld l,a
	cp <chLynels+CHARIOT_MAX*16
	jr c,@one
	ld a,b
	or a
	jr nz,@found
	inc e
	dec d
	jr nz,@rail
	ret
@found:
	dec a
	ld (chCur),a
	m_Lynel LY_MODE
	; sur les côtés, un sur deux double sans frapper (à la fin, tous)
	ld (hl),LYMODE_CHASE
	ld a,e
	dec a
	jr z,+
	ld a,(chSprint)
	or a
	jr nz,@pass
	push hl
	call getRandomNumber
	pop hl
	rrca
	jr c,+
@pass:
	ld (hl),LYMODE_PASS
	inc l
	ld (hl),220
+
	ld a,$02
	call setting
	ld b,a
	ld a,(chSprint)
	or a
	ld a,b
	jr z,+
	ld a,24
+
	ld (chAttack),a
	ret

;;
; D'autres arrivent, par derrière, tant qu'on n'est pas à la fin
spawn:
	ld hl,chSpawn
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	ld a,(chSprint)
	or a
	ret nz
	xor a
	call setting
	ld b,a
	ld a,(chAlive)
	cp b
	ret nc
	call newLynel
	ret c
	ld a,$06
	call setting
	ld (chSpawn),a
	ret

;;
; Un Lynel de plus (sur le rail où il y en a le moins)
; @param[out]	cflag	c : pas maintenant
newLynel:
	ld hl,chLynels
	ld bc,CHARIOT_MAX<<8
-
	ld a,(hl)
	or a
	jr z,+
	ld a,l
	add $10
	ld l,a
	dec b
	jr nz,-
	scf
	ret
+
	ld a,l
	ld (chCur),a
	; sa place : la meute au départ, sinon loin derrière, hors de l'écran
	ld a,(chMode)
	or a
	ld a,-26
	jr z,+
	ld a,-100
+
	ld (chTmp),a
	call countRails
	; (hors de l'écran ?)
	push bc
	m_Lynel LY_RAIL
	ld (hl),b
	inc l
	ld (hl),$00
	inc l
	ld a,(chTmp)
	ld (hl),a
	ld a,(chMode)
	or a
	jr z,+
	call lynelPoint
	ld a,(chPoint)
	ld l,a
	ld a,(chPoint+1)
	ld h,a
	ld de,12
	add hl,de
	ld a,(chCamX)
	ld e,a
	ld a,(chCamX+1)
	ld d,a
	ld a,l
	sub e
	ld a,h
	sbc d
	ccf
	jr nc,+
	pop bc
	ret			; (à l'écran : plus tard)
+
	pop bc
	; dans la meute : l'un derrière l'autre
	ld a,c
	add a
	add a
	ld e,a
	add a
	add e			; 12 par Lynel déjà sur ce rail
	ld e,a
	call getRandomNumber
	and $03
	add e
	add 19
	cpl
	inc a
	ld e,a
	m_Lynel LY_GOAL
	ld (hl),e
	ld a,(chMode)
	or a
	jr nz,+
	m_Lynel LY_POS+1
	ld (hl),e
+
	m_Lynel LY_SPEED
	xor a
	ldi (hl),a
	ld (hl),$04		; quatre coups
	inc l
	ldi (hl),a		; la meute
	ldi (hl),a
	ld (hl),a
	m_Lynel LY_ON
	ld (hl),$01
	or a
	ret

;;
; @param[out]	b	Le rail où il y a le moins de Lynels
; @param[out]	c	Combien
countRails:
	ld hl,chTmp+4
	xor a
	ldi (hl),a
	ldi (hl),a
	ld (hl),a
	ld hl,chLynels
-
	ld a,(hl)
	dec a
	jr nz,+
	push hl
	inc l
	ld a,(hl)
	ld hl,chTmp+4
	add l
	ld l,a
	inc (hl)
	pop hl
+
	ld a,l
	add $10
	ld l,a
	cp <chLynels+CHARIOT_MAX*16
	jr c,-
	; en haut, en bas, puis au milieu
	ld hl,chTmp+4
	ld c,(hl)
	ld b,$00
	inc l
	inc l
	ldd a,(hl)
	cp c
	jr nc,+
	ld c,a
	ld b,$02
+
	ld a,(hl)
	cp c
	ret nc
	ld c,a
	ld b,$01
	ret

;;
; (passé l'arrivée : il n'y a plus que ceux qui ont déraillé qui bougent)
derailed:
	ld a,<chLynels
-
	ld (chCur),a
	m_Lynel LY_ON
	ld a,(hl)
	cp $02
	call z,updateLynel@off
	ld a,(chCur)
	add $10
	cp <chLynels+CHARIOT_MAX*16
	jr c,-
	ret

updateLynel:
	m_Lynel LY_ON
	ld a,(hl)
	or a
	ret z
	dec a
	jr nz,@off
	m_Lynel LY_FLASH
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
+
	m_Lynel LY_MODE
	ld a,(hl)
	rst_jumpTable
	.dw @pack
	.dw @chase
	.dw @strike
	.dw @pass
	.dw @hit

@off:
	; il vole : x, y (256es puis points) + sa vitesse (16es) ; il retombe
	m_Lynel LY_VX
	ld b,(hl)
	inc l
	inc (hl)
	inc (hl)
	inc (hl)
	ld c,(hl)
	push bc
	m_Lynel LY_X
	ld a,b
	call @@add
	inc l
	pop bc
	ld a,c
	call @@add
	; hors de l'écran : il n'est plus là (au-dessus : il va retomber)
	ld a,(hl)
	cp 160
	jr c,++
	cp 216
	jr c,+
++
	dec l
	dec l
	ld a,(hl)
	cp 176
	ret c
	cp 246
	ret nc
+
	m_Lynel LY_ON
	ld (hl),$00
	ret
; hl (16 bits) += a * 16 (hl : l'octet haut)
@@add:
	ld b,a
	swap a
	and $f0
	add (hl)
	ldi (hl),a
	push af
	ld a,b
	add a
	sbc a
	and $f0
	ld c,a
	ld a,b
	swap a
	and $0f
	or c
	ld b,a
	pop af
	ld a,(hl)
	adc b
	ld (hl),a
	ret

; Dans la meute
@pack:
	m_Lynel LY_GOAL
	ld b,(hl)
	ld c,24
	jp @move

; Il vient à la hauteur de Link (derrière lui, sur son rail) ; quand il y est, il lève son épée
@chase:
	call @besideGoal
	ld a,$04
	call setting
	ld c,a
	call @move
	call @besideGoal
	m_Lynel LY_POS+1
	ld a,(hl)
	sub b
	add $02
	cp $05
	ret nc
	ld a,$03
	call setting
	ld b,a
	m_Lynel LY_MODE
	ld (hl),LYMODE_STRIKE
	inc l
	ld (hl),b
	ret

; b = sa place pour frapper
@besideGoal:
	m_Lynel LY_RAIL
	ld a,(hl)
	ld b,$01
	dec a
	ret nz
	ld b,-10
	ret

@strike:
	call @besideGoal
	ld c,30
	call @move
	m_Lynel LY_TIMER
	dec (hl)
	ret nz
	; Le coup
	dec l
	ld (hl),LYMODE_PASS
	inc l
	ld (hl),200
	m_Lynel LY_RAIL
	ld a,(hl)
	dec a
	jr nz,+
	; (derrière Link : il retourne dans la meute)
	m_Lynel LY_MODE
	ld (hl),LYMODE_PACK
+
	ld a,(chSafe)
	or a
	ld a,SND_SWORDSLASH
	jp nz,playSound
	ld hl,chSafe
	ld (hl),80
	ld a,22
	ld (chStun),a
	ld a,14
	ld (chSlow),a
	xor a
	ld (chSwing),a
	ld (chSpin),a
	ld (chCharge),a
	ld a,(chBodyX)
	ld c,a
	ld a,(chBodyY)
	ld b,a
	call impact
	ld a,SND_DAMAGE_LINK
	jp playSound

; Il double, puis reste devant un moment ; ensuite il revient sur Link (sauf à la fin)
@pass:
	ld a,$05
	call setting
	ld c,a
	; (deux places, pour que deux tiennent sur un rail)
	ld a,(chCur)
	bit 4,a
	ld b,CHARIOT_LEAD
	jr z,+
	ld b,2*CHARIOT_LEAD
+
	call @move
	ld a,(chSprint)
	or a
	ret nz
	m_Lynel LY_TIMER
	ld a,(wFrameCounter)
	rrca
	ret c
	dec (hl)
	ret nz
	dec l
	ld (hl),LYMODE_CHASE
	ret

; Touché : il recule, de moins en moins vite
@hit:
	m_Lynel LY_SPEED
	inc (hl)
	inc (hl)
	call @slide
	m_Lynel LY_TIMER
	dec (hl)
	ret nz
	dec l
	ld (hl),LYMODE_CHASE
	ld a,(chSprint)
	or a
	ret z
	m_Lynel LY_RAIL
	ld a,(hl)
	dec a
	ret z
	m_Lynel LY_MODE
	ld (hl),LYMODE_PASS
	ret

;;
; Vers sa place
; @param	b	Où (en pas)
; @param	c	À quelle vitesse, au plus
@move:
	m_Lynel LY_POS+1
	ld a,b
	sub (hl)
	; la vitesse voulue : 4 x la distance, au plus c
	bit 7,a
	jr nz,@@back
	cp 31
	jr c,+
	ld a,31
+
	add a
	add a
	cp c
	jr c,@@wanted
	ld a,c
	jr @@wanted
@@back:
	cpl
	inc a
	cp 31
	jr c,+
	ld a,31
+
	add a
	add a
	cp c
	jr c,+
	ld a,c
+
	cpl
	inc a
@@wanted:
	; il y vient petit à petit
	inc l
	sub (hl)
	jr z,@slide
	bit 7,a
	jr nz,+
	inc (hl)
	dec a
	jr z,@slide
	inc (hl)
	jr @slide
+
	dec (hl)
	inc a
	jr z,@slide
	dec (hl)
	; fall through

; Il avance (sa vitesse, et ce que Link a perdu) ; il ne traverse pas celui de devant, ni Link
@slide:
	m_Lynel LY_SPEED
	ld a,(hl)
	ld e,a
	add a
	sbc a
	ld d,a
	; x 4
	sla e
	rl d
	sla e
	rl d
	ld a,(chLoss)
	add e
	ld e,a
	ld a,(chLoss+1)
	adc d
	ld d,a
	dec l
	dec l
	ld a,(hl)
	add e
	ldi (hl),a
	ld a,(hl)
	adc d
	ld (hl),a
	; pas trop loin derrière, ni devant
	ld b,a
	add 112
	cp 112+60
	jr c,+
	bit 7,b
	ld (hl),-110
	jr nz,+
	ld (hl),50
+
	ld b,(hl)
	dec l
	dec l
	ld a,(hl)
	ld c,a			; son rail
	dec a
	jr nz,+
	ld a,b
	add 9
	bit 7,a
	jr nz,+
	inc l
	inc l
	ld (hl),-9
	ld b,-9
+
	; ceux du même rail, juste devant lui
	ld a,<chLynels
@@other:
	ld l,a
	ld h,>w5Chariot
	ld a,(chCur)
	cp l
	jr z,@@next
	ldi a,(hl)
	dec a
	jr nz,@@next
	ldi a,(hl)
	cp c
	jr nz,@@next
	inc l
	ld a,(hl)
	sub b
	jr nz,+
	; (au même endroit : le premier de la liste est devant)
	ld a,(chCur)
	cp l
	ld a,$00
	jr c,@@next
+
	cp 9
	jr nc,@@next
	; trop près : il freine
	m_Lynel LY_POS
	ld a,(hl)
	sub $a0
	ldi (hl),a
	jr nc,+
	dec (hl)
+
	inc l
	bit 7,(hl)
	ret nz
	ld (hl),$00
	ret
@@next:
	ld a,l
	and $f0
	add $10
	cp <chLynels+CHARIOT_MAX*16
	jr c,@@other
	ret

;;
; La place de Link : combien sont devant
rank:
	ld b,$01
	ld hl,chLynels
-
	ld a,(hl)
	dec a
	jr nz,+
	push hl
	ld a,l
	add LY_POS+1
	ld l,a
	ld a,(hl)
	pop hl
	bit 7,a
	jr nz,+
	cp $04
	jr c,+
	inc b
+
	ld a,l
	add $10
	ld l,a
	cp <chLynels+CHARIOT_MAX*16
	jr c,-
	ld a,b
	cp $0a
	jr c,+
	ld a,$09
+
	ld (chRank),a
	ret

.include "code/ages/balladeChariotData.s"
