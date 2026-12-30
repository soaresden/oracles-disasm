; ==================================================================================================
; BALLADE: les picross de Zelda, en plein écran.
; Zelda, en
; visite sur l'île de Marine (balladeFin.zeldaVisit), l'ouvre comme la liste des musiques : c'est le
; menu de voyage (MENU_BALLADE_VOYAGE) qui passe la main ici (var38 de Zelda).
;
; Croix : la case ; A : noircir (ou effacer) ; B : une croix (ou l'effacer) ; bouton tenu, en marchant :
; on continue la même chose sur les cases qui étaient pareilles. Une ligne juste : ses chiffres
; pâlissent, et un chiffre seul dès que son bloc est fini, une croix ou le bord de chaque côté. Start : le
; carnet, la grille est gardée (tant que la console est allumée).
; Tout est juste : le sprite se déroule en grand, dans ses couleurs, avec son nom ; A : le carnet.
;
; Le carnet : ses 20 grilles en 5 x 4 cartes. Finie : son sprite (on peut la refaire, elle ne compte plus) ;
; la prochaine : son numéro ; les autres : « ? », fermées. Un crayon : elle est commencée. A : on y joue ; B :
; retour sur l'île. Chaque grille commencée est gardée à part (w5BalladePicrossKept) ; celle où l'on joue est
; dans w5BalladePicross.
;
; Trois cœurs :
; noircir une case qui doit rester blanche en coûte un ; une
; croix s'y met, l'écran tremble, le fond rougit, et Zelda surgit pour râler. Au troisième, elle dit ce
; qu'elle en pense (TX_5c98), et on recommence la grille (ou la leçon).
;
; Select, dans une grille : Zelda surgit et demande ce qu'on veut (TX_5300) : une de ses astuces, au hasard (TX_5301-5306), ou
; un joker : elle noircit une case de la ligne la plus facile (@hintCell), trois fois par grille. Après un joker, ou quand on
; ne pose plus rien pendant un moment, une flèche montre la rangée ou la colonne où il y a quelque chose à trouver (@arrow).
;
; Sa berceuse, en doux (MUS_BALLADE_PICROSS) ; Select, dans le carnet ou la leçon : la liste des musiques
; (balladeMusiques.s), pour en choisir une autre, puis retour (var38 de Zelda : + $80 à l'aller, + $40 au retour) ; elle
; sert aussi les fois suivantes. En partant, la musique de l'île revient.
;
; La grille : w5BalladePicross. Les grilles, les images : tools/make_picross.py.
;
; La leçon : la première fois, et chaque fois qu'on la
; demande (var38 de Zelda : 2). Une petite grille à part (w5BalladeLecon) ; Zelda, en grand à droite, explique
; une idée, montre des cases en jaune, et attend qu'on les remplisse ; ailleurs, elle râle. À la fin, la
; Triforce devient d'or, et on passe au carnet. Les étapes, ses visages : tools/make_lecon.py ; ses
; phrases : TX_5c59, TX_5c8d-5c96. Les palettes : 0 la boîte de texte, 1-4 les chiffres (et les cases que
; Zelda montre), 5 les cases, 6 et 7 le fond et Zelda ; la 7 devient celle du sprite, une fois trouvé.
; ==================================================================================================
.define picrossLevel wMenuUnionStart	; la grille (0-19) ; dans le carnet : la carte choisie
.define picrossCursor wMenuUnionStart+1	; la case choisie : y*16 + x
.define picrossW wMenuUnionStart+2	; (six octets copiés de la grille) sa largeur
.define picrossH wMenuUnionStart+3	; sa hauteur
.define picrossGx wMenuUnionStart+4	; sa place à l'écran, en tuiles
.define picrossGy wMenuUnionStart+5
.define picrossLeft wMenuUnionStart+6	; les colonnes de chiffres, à gauche
.define picrossTop wMenuUnionStart+7	; les rangées de chiffres, en haut
.define picrossData wMenuUnionStart+8	; (2 octets) son adresse
.define picrossPaint wMenuUnionStart+10	; ce qu'on pose tant que le bouton est tenu ; $ff : rien
.define picrossFrom wMenuUnionStart+11	; ... sur les cases qui sont comme ça ; une fois juste : 1, les 20 sont finies
.define picrossMode wMenuUnionStart+12	; 0 on joue, 1 juste !, 2 le dessin se déroule, 3 il est là, 4 la suivante ;
					; la leçon : 5 une étape, 6 Zelda parle, 7 à Link, 8 bien !, 9 raté, 10 fini ;
					; 11 un coup, 12 perdu, 13 on recommence, 14 vers les musiques ;
					; 15 le carnet, 16 vers la grille choisie, 17 de la grille au carnet,
					; 18 du carnet aux musiques, 19 un joker, 20 Select : lequel ?, 21 une astuce
.define picrossTimer wMenuUnionStart+13	; ... d'un coup, d'un indice... ; quand on joue : depuis quand on n'a rien posé
.define picrossLesson wMenuUnionStart+14	; la leçon : son étape (1...) ; 0 : une vraie grille
.define picrossFace wMenuUnionStart+15	; ... le visage de Zelda

.define PICROSS_SOLUTION 6		; dans une grille : la solution, les couleurs, les chiffres
.define PICROSS_COLORS PICROSS_SOLUTION+30
.define PICROSS_CLUES PICROSS_COLORS+8
.define PICROSS_SAVED $f0		; dans w5BalladePicross : le numéro de la grille gardée ;
					; $f1 : son contraire (à l'allumage d'une vraie console, la mémoire est au hasard)
.define PICROSS_LIVES $f2		; (dans w5BalladeLecon aussi) les cœurs qui restent
.define PICROSS_BACK $f3		; pendant qu'on choisit une musique : la case, l'étape de la leçon ; ou la carte, $ff
.define PICROSS_SONG $f5		; la musique choisie, et son contraire
.define PICROSS_ROSE $f7		; la couleur du fond, pendant un coup
.define PICROSS_HINTS $f9		; les jokers déjà pris
.define PICROSS_ARROW $fa		; où est la flèche (y ; x + son sens)
.define PICROSS_TIP $fc		; la dernière astuce
.define PICROSS_TIPS 6
.define PICROSS_HINT_COUNT 3		; par grille
.define PICROSS_HINT_TIME 60		; un joker : Zelda, puis la case
.define PICROSS_HINT_CELL 36
.define PICROSS_IDLE 150		; la flèche : après 20 secondes sans rien poser (en huit images)
.define PICROSS_HIT_TIME 60		; un coup : l'écran tremble, puis Zelda râle ce temps-là
.define PICROSS_HIT_ZELDA 36

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jp nz,@run
	ld hl,wMenuActiveState
	inc (hl)
	ld hl,wMenuUnionStart
	ld b,$10
	call clearMemory
	; (un menu baisse la musique : ici, on l'écoute)
	ld a,$03
	call setMusicVolume
	; les grilles (var38 de Zelda : 1), ou la leçon (2)
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var38
	ld a,(hl)
	bit 6,a
	jp nz,@backFromMusic
	dec a
	ld (picrossLesson),a
	; la musique : la berceuse, ou celle qu'on a choisie la dernière fois
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_SONG
	ldi a,(hl)
	ld b,a
	ld a,(hl)
	cpl
	cp b
	jr nz,+
	dec a
	cp SND_GETITEM-1	; (le premier bruitage, après les musiques)
	jr c,++
+
	ld b,MUS_BALLADE_PICROSS
++
	ld a,b
	call @playMusic
	ld a,(picrossLesson)
	or a
	jp z,@firstAlbum

; La grille choisie, ou la première étape de la leçon
@fresh:
	xor a
	ld (picrossFrom),a

; Une grille : l'écran éteint, tout est chargé (picrossFrom : 1 si on revient de la liste des musiques)
@begin:
	call disableLcd
	ld hl,picrossTiles
	ld de,$8800
	ldbc PICROSS_TILE_BLOCKS-1, :picrossTiles
	call queueDmaTransfer
	ld hl,picrossCursorTiles
	ld de,$8000
	ldbc $03, :picrossCursorTiles
	call queueDmaTransfer
	ld hl,picrossHeartTiles
	ld de,PICROSS_HEARTS_ADDRESS
	ldbc PICROSS_HEART_BLOCKS-1, :picrossHeartTiles
	call queueDmaTransfer
	call @loadLevel
	ld a,(picrossFrom)
	or a
	call nz,@findPlace
	call @drawAll
	call @screenOn
	ld a,(picrossLesson)
	or a
	jr nz,+
	call @drawCursor
	call @drawHearts
	jr ++
+
	call @lessonSprites
++
	jp fastFadeinFromWhite

@screenOn:
	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ret

; De retour de la liste des musiques : la chanson qui joue est la nôtre, on reprend où on en était
@backFromMusic:
	and $3f
	ld (hl),a
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(wActiveMusic)
	ld hl,w5BalladePicross+PICROSS_SONG
	ldi (hl),a
	cpl
	ld (hl),a
	ld hl,w5BalladePicross+PICROSS_BACK
	ldi a,(hl)
	ld (picrossLevel),a
	ld a,(hl)
	ld (picrossLesson),a
	inc a
	jr nz,+
	; (le carnet)
	ld (picrossLesson),a
	jp @openAlbum
+
	ld a,$01
	ld (picrossFrom),a
	jp @begin

; La leçon : la case où l'on était, et à Link de jouer (Zelda a déjà expliqué)
@findPlace:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(w5BalladePicross+PICROSS_BACK)
	ld (picrossCursor),a
	ld a,$07
	ld (picrossMode),a
	ret

;;
; @param	a	Une musique (rien si elle joue déjà)
@playMusic:
	ld hl,wActiveMusic
	cp (hl)
	ret z
	ld (hl),a
	jp playSound

@run:
	ld a,(picrossMode)
	rst_jumpTable
	.dw @play
	.dw @solved
	.dw @unroll
	.dw @shown
	.dw @next
	.dw @lessonStep
	.dw @lessonTalk
	.dw @lessonPlay
	.dw @lessonWell
	.dw @lessonWrong
	.dw @lessonLeave
	.dw @hit
	.dw @lost
	.dw @again
	.dw @toMusic
	.dw @album
	.dw @albumPlay
	.dw @toAlbum
	.dw @albumToMusic
	.dw @hint
	.dw @asking
	.dw @tip

;;
; On joue
@play:
	call @drawCursor
	; (la leçon : avec Zelda)
	ld a,(picrossLesson)
	or a
	jr nz,+
	call @drawHearts
	call @arrow
+
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wKeysJustPressed)
	ld c,a
	bit BTN_BIT_START,c
	jp nz,@askAlbum
	bit BTN_BIT_SELECT,c
	jp nz,@select
	ld b,$01
	bit BTN_BIT_A,c
	jp nz,@press
	inc b
	bit BTN_BIT_B,c
	jp nz,@press
	ld a,(wKeysPressed)
	and BTN_A | BTN_B
	jr nz,+
	ld a,$ff
	ld (picrossPaint),a
+
	; la croix : la case d'à côté ; au bord, on passe de l'autre côté (pas en noircissant)
	call getInputWithAutofire
	ld c,a
	ld a,(picrossCursor)
	ld e,a
	bit BTN_BIT_RIGHT,c
	jp nz,@right
	bit BTN_BIT_LEFT,c
	jp nz,@left
	bit BTN_BIT_DOWN,c
	jp nz,@down
	bit BTN_BIT_UP,c
	ret z

	ld a,e
	sub $10
	jr nc,@move
	ld a,(picrossH)
	dec a
	swap a
	or e
	jr @wrap
@down:
	ld a,e
	add $10
	ld b,a
	swap a
	and $0f
	ld hl,picrossH
	cp (hl)
	ld a,b
	jr c,@move
	ld a,e
	and $0f
	jr @wrap
@left:
	ld a,e
	and $0f
	jr z,+
	ld a,e
	dec a
	jr @move
+
	ld a,(picrossW)
	dec a
	or e
	jr @wrap
@right:
	ld a,e
	and $0f
	inc a
	ld hl,picrossW
	cp (hl)
	ld a,e
	inc a
	jr c,@move
	ld a,e
	and $f0
@wrap:
	ld b,a
	ld a,(picrossPaint)
	inc a
	ret nz
	ld a,b

; La case a : les chiffres de l'ancienne et de la nouvelle ; le bouton tenu : on y pose la même chose
@move:
	ld hl,picrossCursor
	ld e,(hl)
	ld (hl),a
	push af
	call @drawClues
	pop af
	ld e,a
	ld a,(picrossPaint)
	ld b,a
	inc a
	jr z,+
	call @getCell
	ld hl,picrossFrom
	cp (hl)
	jr nz,+
	; (la leçon : seulement les cases qu'elle demande)
	call @allowed
	jr z,@put
+
	call @drawClues
	jp @copyMap

; A ou B (b = 1 ou 2) : on pose, ou on efface si elle y est déjà
@press:
	ld a,(picrossCursor)
	ld e,a
	call @allowed
	jp nz,@lessonRefuse
	call @getCell
	ld c,$00
	cp b
	jr nz,+
	; (la leçon n'efface rien)
	ld a,(picrossLesson)
	or a
	ld a,b
	jr nz,++
	ld c,b
	ld b,$00
+
	ld a,b
++
	ld (picrossPaint),a
	ld a,c
	ld (picrossFrom),a

;;
; @param	b	Ce qu'on pose (0 rien, 1 noircie, 2 une croix)
; @param	e	La case
@put:
	; (la leçon : @lessonRefuse s'en est chargé)
	ld a,(picrossLesson)
	or a
	jr nz,+
	ld a,b
	dec a
	jr nz,+
	call @isBlack
	jp z,@mistake
+
	call @setCell
	ld a,b
	dec a
	ld a,SND_SELECTITEM
	jr z,+
	ld a,SND_MENU_MOVE
+
	push de
	call playSound
	pop de
	call @showCell
	ld a,(picrossLesson)
	or a
	jp nz,@lessonCheck
	ld (picrossTimer),a

; Tout est juste ?
@checkAll:
	ld a,(picrossH)
	ld d,a
-
	dec d
	call @rowRight
	ret nz
	ld a,d
	or a
	jr nz,-
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	xor a
	ld (w5BalladePicross+PICROSS_SAVED),a
	; (une grille refaite ne compte pas)
	ld b,$00
	ld hl,wBalladePicross
	ld a,(picrossLevel)
	cp (hl)
	jr nz,+
	inc (hl)
	ld a,(hl)
	cp PICROSS_COUNT
	jr nz,+
	inc b
+
	ld a,b
	ld (picrossFrom),a
	ld hl,picrossMode
	inc (hl)
	inc hl
	ld (hl),30
	ld a,SND_SOLVEPUZZLE
	jp playSound

;;
; @param	b	Ce qu'on met
; @param	e	... dans cette case (bc, de gardés)
@setCell:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,e
	ld (hl),b
	ret

;;
; @param	e	Une case qui vient de changer : à l'écran, avec les chiffres de sa rangée et de sa colonne
@showCell:
	push de
	call @drawCell
	pop de
	call @drawClues
	jp @copyMap

;;
; @param	e	Une case
; @param[out]	zflag	nz : elle est noire dans la solution (bc, de gardés)
@isBlack:
	push bc
	ld a,e
	swap a
	and $0f
	add a
	add PICROSS_SOLUTION
	call @data
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	ld a,e
	and $0f
	jr z,+
-
	srl b
	rr c
	dec a
	jr nz,-
+
	bit 0,c
	pop bc
	ret

; --- Les fautes

; Noircir une case qui doit rester blanche : une croix à la place, et un cœur en moins
@mistake:
	ld b,$02
	call @setCell
	call @showCell

; Un cœur en moins
@loseHeart:
	ld a,$ff
	ld (picrossPaint),a
	ld a,$0b
	ld (picrossMode),a
	ld a,PICROSS_HIT_TIME
	ld (picrossTimer),a
	; (le fondu ne va pas tout à fait au bout : la couleur du fond est celle de maintenant)
	ld a,:w2FadingBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,w2FadingBgPalettes+6*8
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_ROSE
	ld (hl),c
	inc l
	ld (hl),b
	call @lives
	dec (hl)
	ld a,SND_DAMAGE_LINK
	jr nz,+
	ld a,SND_LINK_DEAD
+
	jp playSound

;;
; @param[out]	a	Les cœurs qui restent
; @param[out]	hl	... où ils sont
@lives:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,PICROSS_LIVES
	ld a,(hl)
	ret

;;
; Les trois cœurs, en haut à gauche ; pendant le coup, celui qu'on perd clignote. Dessous, dans une vraie grille : les
; indices qui restent
@drawHearts:
	call @lives
	ld e,a
	ld a,(picrossMode)
	cp $0b
	jr nz,+
	ld a,(picrossTimer)
	bit 2,a
	jr z,+
	inc e
+
	ld a,(picrossLesson)
	or a
	ld b,14
	ld hl,picrossHeartSprite
	jr nz,@threeIcons
	ld b,8
	call @threeIcons
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(w5BalladePicross+PICROSS_HINTS)
	cpl
	add PICROSS_HINT_COUNT+1
	ld e,a
	ld b,17
	ld hl,picrossHintSprite

;;
; @param	b	À quelle hauteur
; @param	e	Combien sont allumées, sur trois
; @param	hl	Le sprite ; juste après : l'autre, éteint
@threeIcons:
	ld d,$00
	ld c,$01
-
	push de
	push bc
	push hl
	ld a,d
	cp e
	jr c,+
	ld bc,picrossHeartLostSprite-picrossHeartSprite
	add hl,bc
+
	pop de
	pop bc
	push bc
	push de
	call addSpritesToOam_withOffset
	pop hl
	pop bc
	pop de
	ld a,c
	add $08
	ld c,a
	inc d
	ld a,d
	cp $03
	jr c,-
	ret

;;
; Un coup : l'écran tremble, le fond clignote en rouge ; puis (dans une vraie grille) Zelda surgit et râle
@hit:
	ld a,(picrossLesson)
	or a
	jr nz,@@withZelda
	ld a,(picrossTimer)
	cp PICROSS_HIT_ZELDA+1
	jr c,+
	call @drawCursor
	call @drawHearts
	jr ++
@@withZelda:
	call @drawCursor
+
	call @lessonSprites
++
	ld hl,picrossTimer
	dec (hl)
	jr z,@@over
	ld a,(hl)
	sub PICROSS_HIT_ZELDA
	jr c,@@scold
	jr z,@@enter
	ld e,a
	and $03
	ld hl,@@shake
	rst_addAToHl
	ld a,(hl)
	call @scroll
	bit 2,e
	ld bc,LESSON_HIT
	jr nz,@backColor
	jr @backRose

@@shake:
	.db $00 $03 $00 $fd

@@enter:
	; (a = 0)
	call @scroll
	call @backRose
	; (la leçon : elle est déjà là, elle le dit tout de suite)
	ld a,(picrossLesson)
	or a
	jr nz,@@over
	jp @zeldaIn

@@scold:
	ld a,(hl)
	bit 3,a
	ld a,LESSON_RALE
	jr z,+
	ld a,LESSON_GRONDE
+
	jp @lessonFace

@@over:
	call @lives
	or a
	jr z,+
	ld a,(picrossLesson)
	or a
	jp nz,@lessonScold
	ld (picrossMode),a
	jp @zeldaOut
+
	; le dernier : perdu
	ld (picrossFrom),a
	ld a,$0c
	ld (picrossMode),a
	ret

;;
; @param	a	De combien l'écran est décalé
@scroll:
	ld (wGfxRegs1.SCX),a
	ld (wGfxRegs2.SCX),a
	ret

;;
; Le fond, comme avant le coup
@backRose:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_ROSE
	ldi a,(hl)
	ld b,(hl)
	ld c,a

;;
; @param	bc	La couleur du fond
@backColor:
	ld a,:w2FadingBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,w2FadingBgPalettes+6*8
	ld (hl),c
	inc l
	ld (hl),b
	ld hl,hDirtyBgPalettes
	set 6,(hl)
	ret

;;
; Zelda, par-dessus la grille : ce qu'il y a dessous est gardé plus à droite, hors de l'écran
@zeldaIn:
	ld a,LESSON_RALE

;;
; @param	a	Son visage
@zeldaFace:
	push af
	ld b,$00
	call @underZelda
	ld de,lessonMap
	ldbc $00, LESSON_X
	ld hl,LESSON_H<<8|LESSON_W
	call @copyBoth
	pop af
	call @drawFace
	jp @copyMap

; Elle s'en va
@zeldaOut:
	ld b,$01
	call @underZelda
	jp @copyMap

;;
; @param	b	0 : de l'écran vers la réserve ; 1 : l'inverse
@underZelda:
	ld hl,w4TileMap+LESSON_X
	call @@block
	ld hl,w4AttributeMap+LESSON_X
@@block:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld c,LESSON_H
--
	push bc
	push hl
	ld d,h
	ld a,l
	add 11
	ld e,a
	bit 0,b
	jr z,+
	ld a,l
	ld l,e
	ld e,a
+
	ld b,LESSON_W
	call copyMemory
	pop hl
	ld a,$20
	rst_addAToHl
	pop bc
	dec c
	jr nz,--
	ret

;;
; Perdu : elle le dit, puis on recommence
@lost:
	call @lessonSprites
	ld a,(wTextIsActive)
	or a
	jp nz,@lessonAngry
	ld hl,picrossFrom
	ld a,(hl)
	or a
	jr nz,+
	inc (hl)
	ld c,<TX_5c98
	jp @lessonText
+
	ld hl,picrossMode
	inc (hl)
	ld a,LESSON_RALE
	call @lessonFace
	jp fastFadeoutToWhite

@again:
	call @lessonSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	; la leçon depuis le début, ou la même grille, vide
	ld hl,picrossLesson
	ld a,(hl)
	or a
	jr z,+
	ld (hl),$01
	jp @fresh
+
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	xor a
	ld (w5BalladePicross+PICROSS_SAVED),a
	jp @fresh

; --- Select : Zelda

@select:
	ld a,(picrossLesson)
	or a
	jp nz,@askMusic
	ld a,$ff
	ld (picrossPaint),a
	ld a,$14
	ld (picrossMode),a
	ld a,SND_COMPASS
	call playSound
	ld a,LESSON_CLIN
	call @zeldaFace
	ld c,<TX_5300
@sayTip:
	ld b,>TX_5300
	jp @say

; Une astuce, un joker, ou rien
@asking:
	call @lessonSprites
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(wSelectedTextOption)
	or a
	jr z,@@tip
	dec a
	jr nz,@backToGrid
	ld hl,w5BalladePicross+PICROSS_HINTS
	ld a,(hl)
	cp PICROSS_HINT_COUNT
	jr nc,@@none
	inc (hl)
	ld a,$13
	ld (picrossMode),a
	ld a,PICROSS_HINT_TIME
	ld (picrossTimer),a
	jp @copyMap
@@none:
	ld a,SND_ERROR
	call playSound
	jr @backToGrid

	; au hasard, mais pas deux fois la même de suite
@@tip:
	ld hl,w5BalladePicross+PICROSS_TIP
-
	call getRandomNumber
	and $07
	cp PICROSS_TIPS-1
	jr nc,-
	inc a
	add (hl)
-
	cp PICROSS_TIPS
	jr c,+
	sub PICROSS_TIPS
	jr -
+
	ld (hl),a
	inc a
	ld c,a
	ld a,$15
	ld (picrossMode),a
	jr @sayTip

; Elle le dit (la bouche bouge tant que les lettres s'écrivent) ; puis on reprend la grille
@tip:
	call @lessonSprites
	ld a,(wTextIsActive)
	or a
	jr z,@backToGrid
	; (sans toucher au compte de la flèche)
	ld a,(picrossTimer)
	push af
	call @typing
	pop af
	ld (picrossTimer),a
	ld a,c
	or a
	jr z,+
	ld a,(wFrameCounter)
	and $08
	jr z,+
	ld a,LESSON_PARLE
+
	jp @lessonFace

@backToGrid:
	xor a
	ld (picrossMode),a
	jp @zeldaOut

; Elle est là ; puis elle s'en va, et sa case est noircie, le curseur dessus
@hint:
	ld hl,picrossTimer
	dec (hl)
	ld a,(hl)
	cp PICROSS_HINT_CELL
	jr z,@@cell
	jp nc,@lessonSprites
	bit 2,a
	call z,@drawCursor
	call @drawHearts
	ld a,(picrossTimer)
	or a
	ret nz
	ld (picrossMode),a
	call @checkAll
	ld a,(picrossMode)
	or a
	ret nz
	; et tout de suite, la flèche : où continuer
	ld a,PICROSS_IDLE-1
	ld (picrossTimer),a
	ret

@@cell:
	ld b,$01
	call @underZelda
	call @hintCell
	; (l'ancienne case : ses chiffres ne sont plus en jaune)
	ld hl,picrossCursor
	ld a,(hl)
	ld (hl),e
	push de
	ld e,a
	call @drawClues
	pop de
	ld b,$01
	call @setCell
	call @showCell
	ld a,SND_GETSEED
	call playSound
	jp @drawHearts

;;
; La case qui aide le plus : une noire où Link a mis une croix ; sinon, dans la ligne la plus facile à finir (celle de la
; flèche, picrossSteps), la noire dont la rangée et la colonne ont le moins de cases encore à noircir
; @param[out]	e	La case
@hintCell:
	; combien il en manque par rangée ($00-$0e), par colonne ($10-$1e) : dans la grille de la leçon, qui ne sert pas
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladeLecon
	ld b,$20
	call clearMemory
	ld e,$ef
-
	call @missing
	jr z,+
	cp $02
	ret z
	call @@counts
	inc (hl)
	ld l,c
	inc (hl)
+
	ld a,e
	dec e
	or a
	jr nz,-

	; la première étape qui a encore une noire à trouver ; hFF8C : la case choisie ; hFF8D : ce qu'il manque dans ses
	; deux lignes
	ld a,(picrossLevel)
	ld hl,picrossSteps
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,$ff
	ldh (<hFF8D),a
@@step:
	push hl
	call @stepCells
@@cell:
	srl b
	rr c
	jr nc,+
	call @missing
	jr z,+
	push bc
	call @@counts
	ld a,(hl)
	ld l,c
	add (hl)
	pop bc
	ld l,a
	ldh a,(<hFF8D)
	cp l
	jr c,+
	jr z,+
	ld a,l
	ldh (<hFF8D),a
	ld a,e
	ldh (<hFF8C),a
+
	ld a,b
	or c
	jr z,+
	ld a,e
	add d
	ld e,a
	jr @@cell
+
	pop hl
	ldh a,(<hFF8C)
	ld e,a
	ldh a,(<hFF8D)
	inc a
	ret nz
	ld a,$05
	rst_addAToHl
	ld a,(hl)
	inc a
	jr nz,@@step
	ret

; @param	e	Une case (b, de gardés)
; @param[out]	hl	Le compte de sa rangée ; c : celui de sa colonne (l)
@@counts:
	ld a,e
	and $0f
	or $10
	ld c,a
	ld a,e
	swap a
	and $0f
	ld h,>w5BalladeLecon
	ld l,a
	ret

;;
; @param	e	Une case (bc, de gardés)
; @param[out]	zflag	nz : elle doit être noire et ne l'est pas (a : ce qu'il y a dedans)
@missing:
	call @isBlack
	ret z
	call @getCell
	cp $01
	ret

; --- On ne trouve plus : une flèche

; (à chaque image, quand on joue)
@arrow:
	ld hl,picrossTimer
	ld a,(hl)
	cp PICROSS_IDLE
	jr nc,@@draw
	ld a,(wFrameCounter)
	and $07
	ret nz
	inc (hl)
	ld a,(hl)
	cp PICROSS_IDLE
	ret nz
	call @nextStep
	inc hl
	inc hl
	inc hl
	ldi a,(hl)
	ld b,a
	ld c,(hl)
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_ARROW
	ld (hl),b
	inc l
	ld (hl),c
	ret

@@draw:
	ld a,(wFrameCounter)
	and $1f
	cp $16
	ret nc
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_ARROW
	ldi a,(hl)
	ld b,a
	ld a,(hl)
	and $f8
	ld c,a
	ld a,(hl)
	and $03
	ld hl,@@sprites
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	jp addSpritesToOam_withOffset

@@sprites:
	.dw picrossArrowRightSprite
	.dw picrossArrowLeftSprite
	.dw picrossArrowDownSprite
	.dw picrossArrowUpSprite

;;
; @param[out]	hl	La première étape pas encore faite (picrossSteps : la ligne, ses cases, la place de la flèche)
@nextStep:
	ld a,(picrossLevel)
	ld hl,picrossSteps
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
--
	push hl
	call @stepCells
-
	srl b
	rr c
	call c,@unknown
	jr c,++
	ld a,b
	or c
	jr z,+
	ld a,e
	add d
	ld e,a
	jr -
+
	; elle est faite : la suivante (la dernière : on y reste)
	pop hl
	push hl
	ld a,$05
	rst_addAToHl
	ld a,(hl)
	inc a
	jr z,++
	pop de
	jr --
++
	pop hl
	ret

;;
; @param	hl	Une étape de picrossSteps
; @param[out]	e	Sa première case ; d : de l'une à l'autre ; bc : lesquelles sont à trouver (un bit par case)
@stepCells:
	ldi a,(hl)
	bit 4,a
	jr nz,+
	swap a
	ld d,$01
	jr ++
+
	and $0f
	ld d,$10
++
	ld e,a
	ldi a,(hl)
	ld c,a
	ld b,(hl)
	ret

;;
; @param	e	Une case (bc, de gardés)
; @param[out]	cflag	c : il reste à la trouver ; une blanche : sans croix, dans deux lignes pas encore justes
@unknown:
	call @isBlack
	jr z,+
	call @getCell
	cp $01
	ret z
	scf
	ret
+
	call @getCell
	or a
	ret nz
	push de
	ld a,e
	and $0f
	ld d,a
	ld a,e
	swap a
	and $0f
	ld e,a
	push bc
	call @columnRight
	jr z,+
	ld d,e
	call @rowRight
	jr z,+
	pop bc
	pop de
	scf
	ret
+
	pop bc
	pop de
	or a
	ret

; --- La liste des musiques : Select, dans le carnet ou la leçon

@askMusic:
	ld a,$0e
	jr @leaveToMusic
@albumMusic:
	ld a,$12
@leaveToMusic:
	ld (picrossMode),a
	ld a,SND_SELECTITEM
	call playSound
	jp fastFadeoutToWhite

@toMusic:
	call @lessonSprites
	call @drawCursor
	ld a,(picrossCursor)
	ld b,a
	ld a,(picrossLesson)
	jr +
@albumToMusic:
	call @albumSprites
	ld a,(picrossLevel)
	ld b,a
	ld a,$ff
+
	ld c,a
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_BACK
	ld (hl),b
	inc l
	ld (hl),c
	; (balladeVoyage.main passera la main à balladeMusiques.main, qui repart de zéro)
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld a,(wcbaa+1)
	ld h,a
	ld l,Interaction.var38
	set 7,(hl)
	xor a
	ld (wMenuActiveState),a
	ret

;;
; Juste : un instant, puis le sprite (ses couleurs, dans la palette de Zelda)
@solved:
	call @drawHearts
	ld hl,picrossTimer
	dec (hl)
	ret nz
	dec hl
	inc (hl)
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld a,PICROSS_COLORS
	call @data
	push hl
	ld de,w2TilesetBgPalettes+7*8
	ld b,$08
	call copyMemory
	pop hl
	ld de,w2FadingBgPalettes+7*8
	ld b,$08
	call copyMemory
	ld hl,hDirtyBgPalettes
	set 7,(hl)
	ret

;;
; Il se déroule, une rangée par image ; à la fin, son nom
@unroll:
	ld a,(picrossTimer)
	ld b,a
	ld c,$00
	call @mapAddress
	ld a,b
	cp $10
	jr nc,@@name
	push hl
	call @picture
	ld a,b
	swap a
	rst_addAToHl
	ld d,h
	ld e,l
	pop hl
	ld a,PICROSS_SOLID
	ldi (hl),a
	ldi (hl),a
	ld c,$10
-
	ld a,(de)
	inc de
	ldi (hl),a
	dec c
	jr nz,-
	ld a,PICROSS_SOLID
	ldi (hl),a
	ld (hl),a
	ld e,$07
	jr ++
@@name:
	; (ses 40 tuiles : banque 1)
	and $01
	ld a,LESSON_HINT
	jr z,+
	ld a,LESSON_HINT+20
+
	ld c,20
-
	ldi (hl),a
	inc a
	dec c
	jr nz,-
	ld e,$0e
++
	ld c,$00
	call @attributeAddress
	ld c,20
	ld a,e
-
	ldi (hl),a
	dec c
	jr nz,-
	ld hl,picrossTimer
	inc (hl)
	ld a,(hl)
	cp 18
	jp c,@copyMap
	dec hl
	inc (hl)
	jp @copyMap

;;
; Un bouton : le carnet ; les 20 viennent d'être finies : retour sur l'île, Zelda a quelque chose à dire
@shown:
	ld a,(wKeysJustPressed)
	and BTN_A | BTN_B | BTN_START | BTN_SELECT
	ret z
	ld a,(picrossFrom)
	or a
	jr nz,@close
	ld hl,picrossMode
	inc (hl)
	ld a,SND_SELECTITEM
	call playSound
	jp fastFadeoutToWhite

@next:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	; (la dernière grille finie : sur la prochaine)
	ld a,(picrossLevel)
	inc a
	ld hl,wBalladePicross
	cp (hl)
	jp nz,@openAlbum
	cp PICROSS_COUNT
	jp nc,@openAlbum
	ld (picrossLevel),a
	jp @openAlbum

@close:
	xor a
	ld (wcbaa+1),a
	; la musique de l'île
	ld a,(wActiveMusic2)
	call @playMusic
	ld a,SND_CLOSEMENU
	call playSound
	ld hl,wMenuLoadState
	inc (hl)
	jp fastFadeoutToWhite

;;
; La grille choisie (picrossLevel) : ses nombres, son nom, ses couleurs, ce qu'on y avait déjà fait
@loadLevel:
	ld a,(picrossLesson)
	or a
	ld a,PICROSS_COUNT	; (la dernière de la table : celle de la leçon)
	jr nz,+
	ld a,(picrossLevel)
+
	ld (picrossLevel),a
	push af
	ld hl,picrossLevels
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld (picrossData),a
	ld a,h
	ld (picrossData+1),a
	ld de,picrossW
	ld b,$06
	call copyMemory
	xor a
	ld (picrossCursor),a
	ld (picrossMode),a
	dec a
	ld (picrossPaint),a
	call @loadZelda

	pop af
	cp PICROSS_COUNT
	jp z,@lessonLoad
	push af
	ld de,LESSON_HINT_ADDRESS+1
	call @loadName

	; encore là, gardée, ou une neuve
	pop bc
	inc b
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_SAVED
	ldi a,(hl)
	cp b
	jr nz,+
	cpl
	cp (hl)
	ret z
+
	ld l,PICROSS_SAVED
	ld a,b
	ldi (hl),a
	cpl
	ldi (hl),a
	ld (hl),$03
	ld l,PICROSS_HINTS
	ld (hl),$00
	ld l,$00
	ld b,PICROSS_SAVED
	call clearMemory
	jp @takeGrid

;;
; @param	a	Un nom de grille (0-19), ou une ligne du carnet (ALBUM_NEXT...)
; @param	de	Où copier ses 40 tuiles (+ la banque)
@loadName:
	; (640 octets chacun)
	ld b,a
	ld h,a
	ld l,$00
	srl h
	rr l
	add a
	add h
	ld h,a
	push de
	push hl
	ldLanguagePointer @names
	pop de
	add hl,de
	pop de
	ld b,39
	jp queueDmaTransfer
@names:
	Pointer3Byte picrossNamesEn
	Pointer3Byte picrossNamesFr
	Pointer3Byte picrossNamesPt
	Pointer3Byte picrossNamesDe
	Pointer3Byte picrossNamesEs

; --- Les grilles commencées

;;
; @param	a	Une grille (1-20)
; @param[out]	hl	Où elle est gardée : son numéro, le contraire, ses cœurs (+ 4 par indice pris), quatre cases par octet
; @param[out]	b,c	Sa hauteur, sa largeur
; @param[out]	zflag	z : elle est commencée
@keptPlace:
	push de
	ld d,a
	ld hl,picrossLevels-2
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ldi a,(hl)
	ld c,a
	ld b,(hl)
	ld a,d
	ld hl,picrossKept-2
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,:w5BalladePicrossKept
	ld ($ff00+R_SVBK),a
	ldi a,(hl)
	cp d
	jr nz,+
	cpl
	cp (hl)
+
	dec hl
	pop de
	ret

;;
; La grille où l'on jouait, à sa place ; rien si on n'y a encore rien fait
@keepGrid:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladePicross+PICROSS_SAVED
	ldi a,(hl)
	ld e,a
	dec a
	cp PICROSS_COUNT
	ret nc
	ld a,e
	cpl
	cp (hl)
	ret nz
	dec l
	ld (hl),$00
	; une case, un indice, ou un cœur en moins ?
	ld l,PICROSS_HINTS
	ld a,(hl)
	add a
	add a
	ld l,PICROSS_LIVES
	or (hl)
	ld d,a
	xor $03
	ld l,PICROSS_SAVED
-
	dec l
	or (hl)
	inc l
	dec l
	jr nz,-
	or a
	ret z
	ld a,e
	call @keptPlace
	ld a,e
	ldi (hl),a
	cpl
	ldi (hl),a
	ld a,d
	ldi (hl),a
	ld d,h
	ld e,l
	ld hl,w5BalladePicross
	; hFF8C : les cases de l'octet en cours, après un 1 ; il est plein quand ce 1 sort
	ld a,$01
	ldh (<hFF8C),a
--
	push bc
	push hl
-
	ldh a,(<hFF8C)
	add a
	add a
	jr c,+
	or (hl)
	jr ++
+
	or (hl)
	ld (de),a
	inc de
	ld a,$01
++
	ldh (<hFF8C),a
	inc l
	dec c
	jr nz,-
	pop hl
	ld a,$10
	add l
	ld l,a
	pop bc
	dec b
	jr nz,--
	; le dernier octet
	ldh a,(<hFF8C)
	cp $01
	ret z
-
	add a
	add a
	jr nc,-
	ld (de),a
	ret

;;
; Une grille commencée : à nous (elle n'est plus gardée)
; @param	(picrossLevel)
@takeGrid:
	ld a,(picrossLevel)
	inc a
	call @keptPlace
	ret nz
	ld (hl),$00
	inc hl
	inc hl
	ldi a,(hl)
	ld d,a
	and $03
	ld (w5BalladePicross+PICROSS_LIVES),a
	ld a,d
	rrca
	rrca
	and $03
	ld (w5BalladePicross+PICROSS_HINTS),a
	ld d,h
	ld e,l
	ld hl,w5BalladePicross
	; hFF8C : les cases qui restent dans l'octet hFF8D
	xor a
	ldh (<hFF8C),a
--
	push bc
	push hl
-
	ldh a,(<hFF8C)
	or a
	jr nz,+
	ld a,(de)
	inc de
	ldh (<hFF8D),a
	ld a,$04
+
	dec a
	ldh (<hFF8C),a
	ldh a,(<hFF8D)
	rlca
	rlca
	ldh (<hFF8D),a
	and $03
	ldi (hl),a
	dec c
	jr nz,-
	pop hl
	ld a,$10
	add l
	ld l,a
	pop bc
	dec b
	jr nz,--
	ret

; --- Le carnet

; On l'ouvre : sur la prochaine grille
@firstAlbum:
	ld a,(wBalladePicross)
	cp PICROSS_COUNT
	jr c,+
	xor a
+
	ld (picrossLevel),a

; ... sur la carte picrossLevel
@openAlbum:
	call disableLcd
	call @keepGrid
	ld a,$0f
	ld (picrossMode),a
	ld hl,picrossCursorTiles
	ld de,$8000
	ldbc $03, :picrossCursorTiles
	call queueDmaTransfer
	ld hl,picrossHeartTiles
	ld de,PICROSS_HEARTS_ADDRESS
	ldbc PICROSS_HEART_BLOCKS-1, :picrossHeartTiles
	call queueDmaTransfer
	ld hl,albumSides
	ld de,$9000+ALBUM_SIDE*16+1
	ldbc $08, :albumSides
	call queueDmaTransfer
	ld a,ALBUM_TITLE
	ld de,ALBUM_TITLE_ADDRESS
	call @loadName
	ld a,ALBUM_HELP
	ld de,ALBUM_HELP_ADDRESS
	call @loadName
	call @albumName

	; les trois lignes
	ld hl,w4TileMap
	ldbc ALBUM_TITLE_FLAGS, ALBUM_TITLE_TILE
	call @albumLine
	ld hl,w4TileMap+14*$20
	ldbc ALBUM_NAME_FLAGS, ALBUM_NAME_TILE
	call @albumLine
	ld hl,w4TileMap+16*$20
	ldbc ALBUM_HELP_FLAGS, ALBUM_HELP_TILE
	call @albumLine
	; les cartes
	ld e,PICROSS_COUNT
-
	dec e
	push de
	call @albumCard
	pop de
	ld a,e
	or a
	jr nz,-
	call @copyMap

	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,albumPalettes
	ld de,w2TilesetBgPalettes
	ld b,$40
	call copyMemory
	call @loadSpritePalettes
	call @screenOn
	call @albumSprites
	jp fastFadeinFromWhite

;;
; Une ligne de texte : deux rangées de 20 tuiles
; @param	b,c	Sa banque et sa palette, sa première tuile
; @param	hl	Où, dans la carte
@albumLine:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	call @@row
	ld a,$0c
	rst_addAToHl
@@row:
	ld d,20
-
	set 2,h
	ld (hl),b
	res 2,h
	ld (hl),c
	inc l
	inc c
	dec d
	jr nz,-
	ret

;;
; Ce qui est écrit sous les cartes : le nom d'une grille finie, ou « à résoudre », ou « fermée »
@albumName:
	ld a,(picrossLevel)
	call @cardState
	jr z,+
	ld a,ALBUM_NEXT-1
	add b
	jr ++
+
	ld a,(picrossLevel)
++
	ld de,ALBUM_NAME_ADDRESS
	jp @loadName

;;
; @param	a	Une grille (0-19)
; @param[out]	b	0 : finie (zflag) ; 1 : la prochaine ; 2 : fermée (a, c, de gardés)
@cardState:
	ld hl,wBalladePicross
	ld b,$00
	cp (hl)
	jr c,+
	ld b,$01
	jr z,+
	inc b
+
	inc b
	dec b
	ret

;;
; @param	a	Une grille (0-19)
; @param[out]	b,c	Où est sa carte à l'écran, en tuiles (y, x)
@cardPlace:
	ld b,$02
-
	cp $05
	jr c,+
	sub $05
	inc b
	inc b
	inc b
	jr -
+
	add a
	add a
	ld c,a
	ret

;;
; Une carte : son milieu (six tuiles) dans la mémoire vidéo, puis ses 4 x 3 tuiles dans la carte
; @param	e	La grille (0-19)
@albumCard:
	ld a,e
	call @cardState
	push bc
	; de : 96 octets par grille
	ld h,$00
	ld l,e
	ld b,h
	ld c,l
	add hl,hl
	add hl,bc
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	pop bc
	push bc
	push de
	ld d,h
	ld e,l
	ld hl,albumPictures
	ld a,b
	or a
	jr z,+
	ld hl,albumNumbers
	dec a
	jr z,+
	ld hl,albumMark
	jr ++
+
	add hl,de
++
	push hl
	ld hl,$8000+ALBUM_CARD*16+1
	add hl,de
	ld d,h
	ld e,l
	pop hl
	ldbc $05, :albumPictures
	call queueDmaTransfer
	pop de
	pop bc

	; b : son état -> c : sa banque et sa palette, d : la tuile de ses côtés
	ld a,b
	add a
	add b
	add ALBUM_SIDE
	ld d,a
	dec b
	ld c,ALBUM_NEXT_FLAGS
	jr z,+
	dec b
	ld c,ALBUM_LOCKED_FLAGS
	jr z,+
	ld a,e
	ld hl,albumColors
	rst_addAToHl
	ld c,(hl)
+
	push bc
	ld a,e
	call @cardPlace
	call @mapAddress
	pop bc
	; b : la tuile de son milieu
	ld a,e
	add a
	add e
	add a
	add ALBUM_CARD
	ld b,a
	ld e,$03
-
	ld a,d
	call @@tile
	call @@middle
	call @@middle
	set 5,c
	ld a,d
	call @@tile
	res 5,c
	inc d
	ld a,$1c
	rst_addAToHl
	dec e
	jr nz,-
	ret
@@middle:
	ld a,b
	inc b
@@tile:
	ld (hl),a
	set 2,h
	ld (hl),c
	res 2,h
	inc l
	ret

;;
; Le cadre rouge autour de la carte choisie, les crayons des grilles commencées
@albumSprites:
	ld a,(picrossLevel)
	ld hl,albumCursorSprites0
	ld e,a
	ld a,(wFrameCounter)
	and $10
	ld a,e
	jr z,+
	ld hl,albumCursorSprites1
+
	call @@sprites
	ld e,PICROSS_COUNT
-
	ld a,e
	call @keptPlace
	jr nz,+
	ld a,e
	dec a
	ld hl,albumPencilSprite
	call @@sprites
+
	dec e
	jr nz,-
	ret

; @param	a	La carte (0-19 ; de gardés)
; @param	hl	Des sprites
@@sprites:
	push de
	call @cardPlace
	ld a,b
	add a
	add a
	add a
	ld b,a
	ld a,c
	add a
	add a
	add a
	ld c,a
	call addSpritesToOam_withOffset
	pop de
	ret

;;
; Le carnet : on choisit
@album:
	call @albumSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call getInputWithAutofire
	ld c,a
	ld a,(wKeysJustPressed)
	ld b,a
	and BTN_B | BTN_START
	jp nz,@close
	bit BTN_BIT_SELECT,b
	jp nz,@albumMusic
	bit BTN_BIT_A,b
	jr nz,@@open
	; Gauche, Droite : la carte d'avant, d'après ; Haut, Bas : la rangée ; le carnet fait le tour
	ld b,$01
	bit BTN_BIT_RIGHT,c
	jr nz,+
	ld b,PICROSS_COUNT-1
	bit BTN_BIT_LEFT,c
	jr nz,+
	ld b,$05
	bit BTN_BIT_DOWN,c
	jr nz,+
	ld b,PICROSS_COUNT-5
	bit BTN_BIT_UP,c
	ret z
+
	ld hl,picrossLevel
	ld a,(hl)
	add b
	cp PICROSS_COUNT
	jr c,+
	sub PICROSS_COUNT
+
	ld (hl),a
	ld a,SND_MENU_MOVE
	call playSound
	jp @albumName

@@open:
	ld a,(picrossLevel)
	call @cardState
	dec b
	dec b
	ld a,SND_ERROR
	jp z,playSound
	ld hl,picrossMode
	inc (hl)
	ld a,SND_SELECTITEM
	call playSound
	jp fastFadeoutToWhite

@albumPlay:
	call @albumSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	jp @fresh

; Start, dans une grille : le carnet (dans la leçon : l'île)
@askAlbum:
	ld a,(picrossLesson)
	or a
	jp nz,@close
	ld a,$11
	ld (picrossMode),a
	ld a,SND_CLOSEMENU
	call playSound
	jp fastFadeoutToWhite

@toAlbum:
	call @drawCursor
	call @drawHearts
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	jp @openAlbum

;;
; Zelda (elle explique, ou elle râle) : ses tuiles ; et toutes les couleurs, dans les palettes « de base »
; (le fondu part de là)
@loadZelda:
	xor a
	ld (picrossFace),a
	ld (picrossTimer),a
	ld hl,lessonTiles
	ld de,$8801
	ldbc LESSON_TILE_BLOCKS-1, :lessonTiles
	call queueDmaTransfer
	ld hl,lessonTiles+LESSON_TILE_BLOCKS*16
	ld de,$9001
	ldbc LESSON_TILE_BLOCKS_2-1, :lessonTiles
	call queueDmaTransfer
	ld hl,lessonSpriteTiles
	ld de,$8040
	ldbc LESSON_SPRITE_BLOCKS-1, :lessonSpriteTiles
	call queueDmaTransfer

	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,lessonTextPalette
	ld de,w2TilesetBgPalettes
	ld b,$08
	call copyMemory
	ld hl,picrossBgPalettes
	ld b,$20
	call copyMemory
	ld hl,lessonPalettes
	ld b,$18
	call copyMemory

@loadSpritePalettes:
	ld hl,picrossSpritePalette
	ld de,w2TilesetSprPalettes
	ld b,$08
	call copyMemory
	ld hl,lessonSpritePalettes
	ld b,$10
	call copyMemory
	ld hl,picrossHeartPalette
	ld b,$08
	jp copyMemory

;;
; Toute la carte
@drawAll:
	ld a,(picrossLesson)
	or a
	jr z,+
	call @lessonScreen
	jr @drawNumbers
+
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap
	ld bc,$0240
	ld a,PICROSS_BLANK
	call fillMemoryBc
	ld hl,w4AttributeMap
	ld bc,$0240
	ld a,$06
	call fillMemoryBc
	; « 7/20 »
	ld hl,w4TileMap
	ld a,(picrossLevel)
	add PICROSS_NUMBER+1
	ldi (hl),a
	ld a,PICROSS_SLASH
	ldi (hl),a
	ld (hl),PICROSS_NUMBER+PICROSS_COUNT

	; les chiffres des rangées, puis des colonnes
@drawNumbers:
	ld a,PICROSS_CLUES
	call @data
	ld d,h
	ld e,l
	ld a,(picrossGy)
	ld b,a
	ld a,(picrossLeft)
	ld c,a
	ld a,(picrossGx)
	sub c
	ld c,a
	ld a,(picrossH)
	ld h,a
	ld a,(picrossLeft)
	ld l,a
	call @copyBlock
	ld a,(picrossTop)
	ld c,a
	ld a,(picrossGy)
	sub c
	ld b,a
	ld a,(picrossTop)
	ld h,a
	ld a,(picrossW)
	ld l,a
	ld a,(picrossGx)
	ld c,a
	call @copyBlock

	; les cases, et les couleurs des chiffres
@drawCells:
	ld a,(picrossH)
	dec a
	swap a
	ld e,a
--
	ld a,(picrossW)
	dec a
	or e
	ld e,a
-
	push de
	call @drawCell
	pop de
	ld a,e
	and $0f
	jr z,+
	dec e
	jr -
+
	ld a,e
	sub $10
	ld e,a
	jr nc,--
	; (une case par rangée et par colonne : la diagonale)
	ld b,$0f
-
	dec b
	ld a,(picrossH)
	call @@limit
	swap a
	ld e,a
	ld a,(picrossW)
	call @@limit
	or e
	ld e,a
	push bc
	call @drawClues
	pop bc
	ld a,b
	or a
	jr nz,-
	jr @copyMap

; Le plus petit de b et a - 1
@@limit:
	dec a
	cp b
	ret c
	ld a,b
	ret

@copyMap:
	ld a,UNCMP_GFXH_12
	jp loadUncompressedGfxHeader

;;
; @param	b,c	La place à l'écran (y, x)
; @param	de	Des tuiles, dans la grille (de avance)
; @param	h,l	Combien de rangées, de colonnes
@copyBlock:
	push hl
	push bc
	push hl
	call @mapAddress
	pop bc
-
	ld a,(de)
	inc de
	ldi (hl),a
	dec c
	jr nz,-
	pop bc
	pop hl
	inc b
	dec h
	jr nz,@copyBlock
	ret

;;
; @param	a	Un endroit dans les données de la grille
; @param[out]	hl	Son adresse
@data:
	ld hl,picrossData
	push af
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	pop af
	rst_addAToHl
	ret

;;
; @param[out]	hl	Le sprite, après les chiffres des rangées et des colonnes (bc, de gardés)
@picture:
	ld a,PICROSS_CLUES
	call @data
	push bc
	ld a,(picrossLeft)
	ld c,a
	ld a,(picrossH)
	call @@skip
	ld a,(picrossW)
	ld c,a
	ld a,(picrossTop)
	call @@skip
	pop bc
	ret
@@skip:
	ld b,$00
-
	add hl,bc
	dec a
	jr nz,-
	ret

;;
; @param	e	Une case
; @param[out]	a	Ce qu'il y a dedans
@getCell:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld l,e
	ld a,(hl)
	ret

;;
; @param[out]	h	Où est la grille : la vraie, ou celle de la leçon
@page:
	ld a,(picrossLesson)
	or a
	ld h,>w5BalladePicross
	ret z
	ld h,>w5BalladeLecon
	ret

;;
; @param	e	La case à dessiner, dans la carte
@drawCell:
	call @getCell
	add a
	add a
	add PICROSS_CELL
	ld d,a
	; un trait plus fort toutes les cinq cases
	ld a,e
	and $0f
	call @@fifth
	jr nz,+
	inc d
+
	ld a,e
	swap a
	and $0f
	call @@fifth
	jr nz,+
	inc d
	inc d
+
	ld a,(picrossGy)
	ld b,a
	ld a,e
	swap a
	and $0f
	add b
	ld b,a
	ld a,(picrossGx)
	ld c,a
	ld a,e
	and $0f
	add c
	ld c,a
	call @mapAddress
	ld (hl),d
	call @cellPalette
	push af
	call @attributeAddress
	pop af
	ld (hl),a
	ret
@@fifth:
	cp $04
	ret z
	cp $09
	ret z
	cp $0e
	ret

;;
; @param	b,c	Une tuile de l'écran (y, x)
; @param[out]	hl	Sa place dans la carte, ou dans celle des palettes (bc, de gardés)
@mapAddress:
	ld hl,w4TileMap
	jr +
@attributeAddress:
	ld hl,w4AttributeMap
+
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	push bc
	push hl
	ld l,b
	ld h,$00
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	add hl,hl
	ld b,h
	ld a,l
	add c
	ld c,a
	pop hl
	add hl,bc
	pop bc
	ret

;;
; Les couleurs des chiffres de la rangée et de la colonne d'une case : pâle, un chiffre dont le bloc est
; fini et fermé (@finishedRuns), et tous si la ligne est juste ; sur fond jaune pour celles du curseur
; @param	e	La case
@drawClues:
	push de
	ld a,e
	swap a
	and $0f
	ld d,a
	; b : un bit par chiffre, le dernier dans le bit 0
	call @rowRight
	ld b,$ff
	call nz,@rowRuns
	ld a,(picrossCursor)
	xor e
	and $f0
	ld e,$01
	jr nz,+
	ld e,$03
+
	push bc
	ld a,(picrossGy)
	add d
	ld b,a
	ld a,(picrossGx)
	dec a
	ld c,a
	call @attributeAddress
	pop af
	ld bc,$ffff
	ld d,a
	ld a,(picrossLeft)
	call @clueColors

	pop de
	push de
	ld a,e
	and $0f
	ld d,a
	call @columnRight
	ld b,$ff
	call nz,@columnRuns
	ld a,(picrossCursor)
	xor e
	and $0f
	ld e,$01
	jr nz,+
	ld e,$03
+
	push bc
	ld a,(picrossGx)
	add d
	ld c,a
	ld a,(picrossGy)
	dec a
	ld b,a
	call @attributeAddress
	pop af
	ld bc,$ffe0
	ld d,a
	ld a,(picrossTop)
	call @clueColors
	pop de
	ret

;;
; Les chiffres d'une ligne, du plus près de la grille au plus loin
; @param	a	Combien de tuiles
; @param	bc	De l'une à l'autre
; @param	d	Ceux qui sont pâles (@finishedRuns)
; @param	e	La palette des autres (les pâles : + 1)
; @param	hl	Où est la palette du dernier
@clueColors:
-
	push af
	ld a,e
	rrc d
	adc $00
	ld (hl),a
	add hl,bc
	pop af
	dec a
	jr nz,-
	ret

;;
; @param	d	Une rangée, ou une colonne
; @param[out]	b	Ses blocs finis (@finishedRuns ; de gardés)
@rowRuns:
	push de
	ld a,d
	add a
	add PICROSS_SOLUTION
	call @data
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	ld a,d
	swap a
	ld l,a
	ld a,(picrossW)
	ld d,a
	ld e,$01
	jr @finishedRuns
@columnRuns:
	push de
	; bc : sa solution (le bit d du mot de chaque rangée, en partant du bas)
	ld a,(picrossH)
	ld e,a
	add a
	add PICROSS_SOLUTION-2
	call @data
	ld bc,$0000
-
	push de
	push hl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	inc d
--
	srl h
	rr l
	dec d
	jr nz,--
	rl c
	rl b
	pop hl
	pop de
	dec hl
	dec hl
	dec e
	jr nz,-
	ld l,d
	ld a,(picrossH)
	ld d,a
	ld e,$10

;;
; Les blocs finis d'une ligne : toutes leurs cases noircies, une croix ou le bord de chaque côté
; (sur la pile : de, à rendre)
; @param	bc	Sa solution, la première case dans le bit 0
; @param	d	Combien de cases
; @param	e	De l'une à l'autre ($01 ou $10)
; @param	l	La première
; @param[out]	b	Un bit par bloc, le dernier dans le bit 0
@finishedRuns:
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	call @page
	ld a,e
	ldh (<hFF8D),a
	xor a
	ldh (<hFF8C),a
	; e : bit 0, le bloc est bon jusqu'ici (avant lui : une croix, ou le bord) ; bit 7 : on est dedans
	ld e,$01
-
	srl b
	rr c
	ld a,(hl)
	jr c,@@black
	; blanche : a = 1 s'il y a une croix
	srl a
	call @@endRun
	ld e,a
	jr +
@@black:
	set 7,e
	dec a
	jr z,+
	res 0,e
+
	ldh a,(<hFF8D)
	add l
	ld l,a
	dec d
	jr nz,-
	ld a,$01
	call @@endRun
	ldh a,(<hFF8C)
	ld b,a
	pop de
	ret

; @param	a	1 : ce qui suit le bloc le ferme ; 0 : non (gardé)
@@endRun:
	bit 7,e
	ret z
	push af
	and e
	rrca
	ldh a,(<hFF8C)
	rla
	ldh (<hFF8C),a
	pop af
	ret

;;
; @param	d	Une rangée
; @param[out]	zflag	z : elle est juste (de, de gardés)
@rowRight:
	push de
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	; bc : ses cases noircies, celle de gauche dans le bit 0
	ld a,(picrossW)
	ld e,a
	ld a,d
	swap a
	add e
	dec a
	ld l,a
	call @page
	ld bc,$0000
-
	ld a,(hl)
	dec l
	xor $01
	sub $01		; (retenue : noircie)
	rl c
	rl b
	dec e
	jr nz,-
	ld a,d
	add a
	add PICROSS_SOLUTION
	call @data
	pop de
	ldi a,(hl)
	cp c
	ret nz
	ld a,(hl)
	cp b
	ret

;;
; @param	d	Une colonne
; @param[out]	zflag	z : elle est juste (de, de gardés)
@columnRight:
	push de
	ld a,:w5BalladePicross
	ld ($ff00+R_SVBK),a
	ld a,(picrossH)
	ld b,a
	ld e,d
	ld a,PICROSS_SOLUTION
	call @data
-
	; c : la case voulue (le bit d du mot de cette rangée)
	push hl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,d
	or a
	jr z,+
--
	srl h
	rr l
	dec a
	jr nz,--
+
	ld a,l
	and $01
	ld c,a
	call @page
	ld l,e
	ld a,(hl)
	cp $01
	jr z,+
	xor a
+
	cp c
	pop hl
	jr nz,+
	inc hl
	inc hl
	ld a,e
	add $10
	ld e,a
	dec b
	jr nz,-
+
	pop de
	ret

;;
; Le cadre rouge, autour de la case choisie
@drawCursor:
	ld a,(picrossCursor)
	ld d,a
	swap a
	and $0f
	ld b,a
	ld a,(picrossGy)
	add b
	add a
	add a
	add a
	ld b,a
	ld a,d
	and $0f
	ld c,a
	ld a,(picrossGx)
	add c
	add a
	add a
	add a
	ld c,a
	ld hl,picrossCursorSprites
	jp addSpritesToOam_withOffset

; --- La leçon

;;
; @param[out]	hl	L'étape : son texte, celui d'une erreur, ce qu'on pose (+ $80 : à trouver), les cases, $ff
@step:
	ld a,(picrossLesson)
	dec a
	ld hl,lessonSteps
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ret

;;
; @param	e	Une case
; @param[out]	a	Ce que l'étape y veut (+ $80 : à trouver) ; 0 : rien (bc, de gardés)
@wanted:
	push bc
	call @step
	inc hl
	inc hl
	ldi a,(hl)
	ld b,a
-
	ldi a,(hl)
	cp e
	jr z,+
	inc a
	jr nz,-
	ld b,a
+
	ld a,b
	pop bc
	ret

;;
; @param	b	Ce qu'on veut poser
; @param	e	La case
; @param[out]	zflag	z : on peut (toujours, hors de la leçon ; bc, de gardés)
@allowed:
	ld a,(picrossLesson)
	or a
	ret z
	call @wanted
	and $7f
	cp b
	ret

;;
; @param	e	Une case
; @param[out]	a	Sa palette : dans la leçon, jaune si Zelda la montre (bc, de gardés)
@cellPalette:
	ld a,(picrossLesson)
	or a
	ld a,$05
	ret z
	push bc
	call @wanted
	ld b,$05
	or a
	jr z,+
	bit 7,a
	jr nz,+
	ld c,a
	call @getCell
	cp c
	jr z,+
	dec b
+
	ld a,b
	pop bc
	ret

; La fin de @loadLevel : l'aide, sa grille vide (sauf si on revient de la liste des musiques)
@lessonLoad:
	ld a,$05
	ld (picrossMode),a
	; (5 pages par langue)
	ld a,(wActiveLanguage)
	ld b,a
	add a
	add a
	add b
	ld b,a
	ld c,$00
	ld hl,lessonHints
	add hl,bc
	ld de,LESSON_HINT_ADDRESS+1
	ldbc 79, :lessonHints
	call queueDmaTransfer
	ld a,(picrossFrom)
	or a
	ret nz
	ld a,:w5BalladeLecon
	ld ($ff00+R_SVBK),a
	ld hl,w5BalladeLecon
	ld b,$00
	call clearMemory
	ld a,$03
	ld (w5BalladeLecon+PICROSS_LIVES),a
	ret

; Le fond, Zelda, et l'aide sous la grille (la place de la boîte de texte)
@lessonScreen:
	ld a,:w4TileMap
	ld ($ff00+R_SVBK),a
	ld hl,w4TileMap
	ld bc,LESSON_H*$20
	ld a,PICROSS_BLANK
	call fillMemoryBc
	ld bc,$0240-LESSON_H*$20
	ld a,PICROSS_SOLID+3
	call fillMemoryBc
	ld hl,w4AttributeMap
	ld bc,LESSON_H*$20
	ld a,$06
	call fillMemoryBc
	ld bc,$0240-LESSON_H*$20
	xor a
	call fillMemoryBc

	ld d,LESSON_HINT
	ld b,LESSON_H+1
--
	ld c,$00
	call @mapAddress
-
	ld (hl),d
	inc d
	set 2,h
	ld (hl),$08
	res 2,h
	inc l
	inc c
	ld a,c
	cp 20
	jr c,-
	inc b
	ld a,b
	cp LESSON_H+5
	jr c,--

	ld de,lessonMap
	ldbc $00, LESSON_X
	ld hl,LESSON_H<<8|LESSON_W
	jr @copyBoth

;;
; @param	a	Le visage de Zelda (LESSON_SOURIT...) ; l'écran : seulement s'il change
@lessonFace:
	ld hl,picrossFace
	cp (hl)
	ret z
	call @drawFace
	; seulement ces rangées : la boîte de texte n'est pas dans notre carte
	ld hl,w4TileMap+LESSON_FACE_Y*$20
	ld de,$9800+LESSON_FACE_Y*$20
	ldbc LESSON_FACE_H*2-1, :w4TileMap
	call queueDmaTransfer
	ld hl,w4AttributeMap+LESSON_FACE_Y*$20
	ld de,$9801+LESSON_FACE_Y*$20
	ldbc LESSON_FACE_H*2-1, :w4AttributeMap
	jp queueDmaTransfer

; (dans la carte seulement)
@drawFace:
	ld (picrossFace),a
	ld hl,lessonFaces
	rst_addDoubleIndex
	ldi a,(hl)
	ld d,(hl)
	ld e,a
	ldbc LESSON_FACE_Y, LESSON_FACE_X
	ld hl,LESSON_FACE_H<<8|LESSON_FACE_W
	jr @copyBoth

;;
; Des tuiles, puis leurs palettes (paramètres : @copyBlock)
@copyBoth:
	push bc
	push hl
	call @copyBlock
	pop hl
	pop bc
--
	push hl
	push bc
	push hl
	call @attributeAddress
	pop bc
-
	ld a,(de)
	inc de
	ldi (hl),a
	dec c
	jr nz,-
	pop bc
	pop hl
	inc b
	dec h
	jr nz,--
	ret

; Ce qui est en sprites : ses yeux, ses bijoux ; sa colère ; les cœurs
@lessonSprites:
	ld a,(picrossFace)
	ld hl,lessonFaceSprites
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	call addSpritesToOam
	ld a,(picrossFace)
	cp LESSON_RALE
	jr z,+
	cp LESSON_GRONDE
	jr nz,++
+
	ld a,(wFrameCounter)
	and $08
	rrca
	rrca
	rrca
	add 4
	ld b,a
	ld c,LESSON_X*8+70
	ld hl,picrossAngerSprite
	call addSpritesToOam_withOffset
++
	jp @drawHearts

;;
; @param	c	Ce que dit Zelda (TX_5cxx) : sans couleurs, la boîte en bas
@lessonText:
	ld b,>TX_5c59
@say:
	ld a,TEXTBOXFLAG_NOCOLORS | TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a
	ld a,$03
	ld (wTextboxPosition),a
	jp showText

;;
; Une étape commence : la croix rouge sur sa première case, les cases en jaune, et Zelda explique
@lessonStep:
	call @lessonSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld hl,picrossMode
	inc (hl)
	ld a,$ff
	ld (picrossPaint),a
	call @step
	ld c,(hl)
	push bc
	inc hl
	inc hl
	ldi a,(hl)
	or a
	jr nz,+
	; (rien à poser : elle présente, ou c'est la fin)
	ld a,(picrossLesson)
	cp LESSON_STEPS
	call z,@lessonGold
	jr ++
+
	bit 7,a
	jr nz,++
	ld a,(hl)
	ld (picrossCursor),a
++
	call @drawCells
	pop bc
	jr @lessonText

; Tout est juste : l'encre devient de l'or
@lessonGold:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld bc,LESSON_GOLD
	ld hl,w2TilesetBgPalettes+5*8+6
	ld (hl),c
	inc l
	ld (hl),b
	ld hl,w2FadingBgPalettes+5*8+6
	ld (hl),c
	inc l
	ld (hl),b
	ld hl,hDirtyBgPalettes
	set 5,(hl)
	ld a,SND_SOLVEPUZZLE
	jp playSound

;;
; Elle parle : sa bouche bouge tant que les lettres s'écrivent
@lessonTalk:
	call @lessonSprites
	ld a,(wTextIsActive)
	or a
	jr z,@@over
	call @typing
	ld a,(picrossLesson)
	cp LESSON_STEPS
	jr z,@@laugh
	bit 3,c
	ld a,LESSON_PARLE
	jr nz,+
	xor a
+
	jp @lessonFace
@@laugh:
	bit 3,c
	ld a,LESSON_RIT
	jr nz,+
	ld a,LESSON_FERME
+
	jp @lessonFace

@@over:
	xor a
	ld (picrossTimer),a
	call @step
	inc hl
	inc hl
	ld a,(hl)
	or a
	jr z,@lessonNext
	ld hl,picrossMode
	inc (hl)
	xor a
	jp @lessonFace

;;
; @param[out]	c	(bit 3) ouvrir la bouche ? Seulement tant qu'une ligne s'écrit
@typing:
	ld hl,picrossTimer
	inc (hl)
	ld c,(hl)
	ld a,:w7TextDisplayState
	ld ($ff00+R_SVBK),a
	ld a,(w7TextDisplayState)
	; (2, 4 et $0a : une ligne s'écrit)
	cp $02
	ret z
	cp $04
	ret z
	cp $0a
	ret z
	ld c,$00
	ret

; L'étape d'après ; après la dernière : les vraies grilles
@lessonNext:
	ld hl,picrossLesson
	ld a,(hl)
	cp LESSON_STEPS
	jr nc,+
	inc (hl)
	ld a,$05
	ld (picrossMode),a
	ret
+
	ld a,$0a
	ld (picrossMode),a
	ld a,LESSON_CLIN
	call @lessonFace
	ld a,SND_SELECTITEM
	call playSound
	jp fastFadeoutToWhite

;;
; À Link de jouer ; de temps en temps, elle ferme les yeux
@lessonPlay:
	ld hl,picrossTimer
	inc (hl)
	ld a,(hl)
	cp $f4
	ld a,$00
	jr c,+
	ld a,LESSON_FERME
+
	call @lessonFace
	call @lessonSprites
	jp @play

; Une case posée : est-ce la dernière de l'étape ?
@lessonCheck:
	call @step
	inc hl
	inc hl
	ldi a,(hl)
	and $7f
	ld b,a
-
	ldi a,(hl)
	cp $ff
	jr z,+
	ld e,a
	push hl
	call @getCell
	pop hl
	cp b
	jr z,-
	ret
+
	ld a,$08
	ld (picrossMode),a
	ld a,40
	ld (picrossTimer),a
	ld a,LESSON_CLIN
	call @lessonFace
	ld a,SND_GETSEED
	jp playSound

; Bien ! Un clin d'œil, puis l'étape d'après
@lessonWell:
	call @lessonSprites
	ld hl,picrossTimer
	dec (hl)
	ret nz
	xor a
	call @lessonFace
	jr @lessonNext

;;
; Pas cette case, ou pas ce bouton ; noircir une case blanche coûte un cœur, comme dans les vraies grilles
; @param	b	Ce qu'on voulait poser
; @param	e	... où
@lessonRefuse:
	push bc
	push de
	ld a,LESSON_RALE
	call @lessonFace
	pop de
	pop bc
	ld a,b
	dec a
	jr nz,+
	call @isBlack
	jp z,@loseHeart
+
	ld a,SND_ERROR
	call playSound

; Elle râle
@lessonScold:
	ld a,$ff
	ld (picrossPaint),a
	ld a,$09
	ld (picrossMode),a
	call @step
	inc hl
	ld c,(hl)
	jp @lessonText

@lessonWrong:
	call @lessonSprites
	call @drawCursor
	ld a,(wTextIsActive)
	or a
	jr nz,@lessonAngry
	ld (picrossTimer),a
	ld a,$07
	ld (picrossMode),a
	xor a
	jp @lessonFace

; Elle gronde, tant que les lettres s'écrivent
@lessonAngry:
	call @typing
	bit 3,c
	ld a,LESSON_GRONDE
	jr nz,+
	ld a,LESSON_RALE
+
	jp @lessonFace

@lessonLeave:
	call @lessonSprites
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld (picrossLesson),a
	jp @firstAlbum

.include "code/ages/balladePicrossData.s"
.include "code/ages/balladeLeconData.s"
