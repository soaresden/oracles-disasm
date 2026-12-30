; ==================================================================================================
; BALLADE : les cinq langues du jeu. wActiveLanguage : 0 l'anglais, 1 le français, 2 le portugais du Brésil,
; 3 l'allemand, 4 l'espagnol (le même ordre dans tools/langue.py).
; ==================================================================================================

;;
; L'adresse d'un texte, dans la langue du jeu : la fin de getTextAddress (code/textbox.s).
; Chaque langue a sa table, et son propre découpage (TEXT_OFFSET_1, 2 et 3 : tools/build/parseText.py)
;
; @param	wTextIndexH/L	Le numéro du texte
; @param[out]	bc		Son adresse
; @param[out]	w7ActiveBank	Sa banque
getTextAddress:
	ld a,(wActiveLanguage)
	swap a
	ld hl,@languages
	rst_addAToHl
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld d,a
	ldi a,(hl)
	ld (w7TextTableBank),a
	push hl
	ld h,d
	ld l,e
	ld a,(wTextIndexH)
	rst_addDoubleIndex
	call readByteFromW7TextTableBank
	ld c,a
	call readByteFromW7TextTableBank
	ld b,a
	ld h,d
	ld l,e
	add hl,bc
	ld a,(wTextIndexL)
	rst_addDoubleIndex
	call readByteFromW7TextTableBank
	ld c,a
	call readByteFromW7TextTableBank
	ld b,a
	pop hl

	; Le découpage : le premier groupe du 2e morceau, celui du 3e
	ld a,(wTextIndexH)
	cp (hl)
	inc hl
	ld e,$01
	jr c,@part
	cp (hl)
	ld e,$04
	jr c,@part
	ld e,$07
@part:
	ld d,$00
	add hl,de
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,e
	add $04
	add hl,bc
	jr c,+

	ld a,h
	and $c0
	rlca
	rlca
	add e
+
	ld (w7ActiveBank),a
	ld a,h
	and $3f
	or $40
	ld b,a
	ld c,l
	ret

.macro m_TextLanguage ; la table, le découpage, les trois morceaux
	.dw \1
	.db :\1, \2, \3
	.db :\4
	.dw \4&$3fff
	.db :\5
	.dw \5&$3fff
	.db :\6
	.dw \6&$3fff
	.dsb 2 $00
.endm

; (16 octets par langue)
@languages:
	m_TextLanguage textTableENG, TEXT_OFFSET_SPLIT_INDEX, TEXT_OFFSET_SPLIT_INDEX2, TEXT_OFFSET_1, TEXT_OFFSET_2, TEXT_OFFSET_3
	m_TextLanguage textTableFR, TEXT_OFFSET_SPLIT_INDEX_FR, TEXT_OFFSET_SPLIT_INDEX2_FR, TEXT_OFFSET_1_FR, TEXT_OFFSET_2_FR, TEXT_OFFSET_3_FR
	m_TextLanguage textTablePT, TEXT_OFFSET_SPLIT_INDEX_PT, TEXT_OFFSET_SPLIT_INDEX2_PT, TEXT_OFFSET_1_PT, TEXT_OFFSET_2_PT, TEXT_OFFSET_3_PT
	m_TextLanguage textTableDE, TEXT_OFFSET_SPLIT_INDEX_DE, TEXT_OFFSET_SPLIT_INDEX2_DE, TEXT_OFFSET_1_DE, TEXT_OFFSET_2_DE, TEXT_OFFSET_3_DE
	m_TextLanguage textTableES, TEXT_OFFSET_SPLIT_INDEX_ES, TEXT_OFFSET_SPLIT_INDEX2_ES, TEXT_OFFSET_1_ES, TEXT_OFFSET_2_ES, TEXT_OFFSET_3_ES

; ==================================================================================================
; La langue est celle du jeu, pas celle d'un fichier : SRAM $bff0 (après les six copies des fichiers). $bff3 dit
; qu'elle a été choisie avec cet écran (sa valeur + LANGUE_CHOSEN) : une sauvegarde d'une version d'avant n'a que
; $bff0, l'écran s'affiche donc une fois, placé sur sa langue.
; ==================================================================================================
.define LANGUE_COUNT		5
.define LANGUE_CHOSEN		$4c

;;
; La langue du jeu dans wActiveLanguage (au démarrage, au choix du fichier, au chargement d'un fichier).
; Change a, b et hl.
load:
	call get
	ld (wActiveLanguage),a
	ret

;;
; @param[out]	a	La langue du jeu (l'anglais si rien n'est écrit)
; @param[out]	cflag	Vrai si elle est déjà choisie (ou si la ROM n'en a qu'une : BALLADE_OPT_LANGUE)
get:
	ld a,(BALLADE_OPT_LANGUE)
	dec a
	cp LANGUE_COUNT
	ret c
	ld a,$0a
	ld ($1111),a
	ld a,($bff0)
	ld b,a
	ld a,($bff3)
	ld h,a
	xor a
	ld ($1111),a
	ld a,b
	cp LANGUE_COUNT
	jr nc,+
	add LANGUE_CHOSEN
	cp h
	ld a,b
	scf
	ret z
	or a
	ret
+
	xor a
	ret

;;
; Pour une autre banque (callab garde bc et de, pas a) : la langue dans b.
setB:
	ld a,b

;;
; Change la langue du jeu, à tout moment, et la retient : les textes et les menus suivants sont dans celle-là. Rien
; ne change à l'écran. Change a et b.
; @param	a	La langue (0 à LANGUE_COUNT-1)
set:
	ld (wActiveLanguage),a
	ld b,a
	ld a,$0a
	ld ($1111),a
	ld a,b
	ld ($bff0),a
	add LANGUE_CHOSEN
	ld ($bff3),a
	xor a
	ld ($1111),a
	ret

; ==================================================================================================
; Le choix, au tout début du jeu : après les logos, avant le film et l'écran titre. Cinq drapeaux sur une ligne
; (tools/make_drapeaux.py) : gauche et droite pour changer, A ou Start pour choisir. Marine, en mouette, vole d'un
; drapeau à l'autre.
; Il ne revient pas de lui-même ; Select tenu seul pendant les logos (dès l'allumage) le rappelle.
; ==================================================================================================
.define LANGUE_ASK		$cd3d ; bit 7 : l'écran est à montrer ; sinon, depuis combien d'images Select est tenu
.define LANGUE_ASK_FRAMES	30
; (libres pendant l'introduction)
.define LANGUE_STATE		$cbc0
.define LANGUE_CHOICE		$cbc1
.define LANGUE_GULL_X		$cbc2
.define LANGUE_TIMER		$cbc3

.enum 0
	LANGUE_GULL_PERCHED	db
	LANGUE_GULL_CROUCH	db
	LANGUE_GULL_WINGS_UP	db
	LANGUE_GULL_WINGS_DOWN	db
	LANGUE_GULL_WINK	db
.ende

;;
; L'introduction, à chaque image (introThreadStart, code/bank0.s) : les logos, le choix de la langue, puis la suite
intro:
	ld hl,LANGUE_ASK
	ld a,(wIntroStage)
	cp $02
	jr nc,@afterLogos
	bit 7,(hl)
	jr nz,@run
	push hl
	call load
	call get
	pop hl
	jr nc,@ask
	; (une ROM qui n'a qu'une langue : rien à choisir)
	ld a,(BALLADE_OPT_LANGUE)
	or a
	jr nz,@run
	ld a,(wKeysPressed)
	cp BTN_SELECT
	jr z,+
	ld (hl),$00
	jr @run
+
	inc (hl)
	ld a,(hl)
	cp LANGUE_ASK_FRAMES
	jr c,@run
@ask:
	ld (hl),$80
	xor a
	ld (LANGUE_STATE),a
	; (Start, pendant les logos, irait à l'écran titre)
	ldh (<hIntroInputsEnabled),a
	jr @run

@afterLogos:
	bit 7,(hl)
	jr nz,screen
@run:
	jpab bank3Cutscenes.runIntro

screen:
	ld a,(LANGUE_STATE)
	rst_jumpTable
	.dw @load
	.dw @choose
	.dw @leave

@load:
	call clearVram
	call get
	ld (LANGUE_CHOICE),a
	call getGullX
	ld (LANGUE_GULL_X),a
	call loadName
	ld hl,flagTiles
	ld de,$8800+FLAGS_NAME_TILES*16
	ldbc FLAGS_TILES-1, :flagTiles
	call queueDmaTransfer
	ld hl,flagSprites
	ld de,$8000
	ldbc FLAGS_SPRITE_TILES-1, :flagSprites
	call queueDmaTransfer
	ld hl,flagMap
	ld de,$9800
	ldbc 35, :flagMap
	call queueDmaTransfer
	ld hl,flagAttributes
	ld de,$9801
	ldbc 35, :flagAttributes
	call queueDmaTransfer
	call loadColors
	ld a,$04
	call loadGfxRegisterStateIndex
	; (cinq drapeaux de trois tuiles et une entre deux : 19 tuiles, au milieu des 20 de l'écran)
	ld a,-4
	ld (wGfxRegs1.SCX),a
	xor a
	ld (LANGUE_TIMER),a
	inc a
	ld (LANGUE_STATE),a
	call fadeinFromWhite
	jp draw

@choose:
	ld a,(wPaletteThread_mode)
	or a
	jp nz,draw
	ld a,(wKeysJustPressed)
	bit BTN_BIT_RIGHT,a
	jr nz,@right
	bit BTN_BIT_LEFT,a
	jr nz,@left
	and BTN_A|BTN_START
	jp z,draw

	ld a,(LANGUE_CHOICE)
	call set
	ld a,SND_SELECTITEM
	call playSound
	ld hl,LANGUE_STATE
	inc (hl)
	call fadeoutToWhite
	jp draw

@left:
	ld a,(LANGUE_CHOICE)
	or a
	jr nz,+
	ld a,LANGUE_COUNT
+
	dec a
	jr @moved
@right:
	ld a,(LANGUE_CHOICE)
	inc a
	cp LANGUE_COUNT
	jr c,@moved
	xor a
@moved:
	ld (LANGUE_CHOICE),a
	ld a,SND_MENU_MOVE
	call playSound
	call loadName
	jp draw

	; Le fondu fini : la suite de l'introduction (le film)
@leave:
	ld a,(wPaletteThread_mode)
	or a
	jp nz,draw
	ld (LANGUE_ASK),a
	jp clearOam

;;
; Le nom de la langue visée, sous les drapeaux
loadName:
	ld a,(LANGUE_CHOICE)
	ld hl,@names
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld de,$8800
	ldbc FLAGS_NAME_TILES-1, :flagNames
	jp queueDmaTransfer
@names:
	.repeat LANGUE_COUNT index N
		.dw flagNames+N*FLAGS_NAME_TILES*16
	.endr

;;
; Les couleurs : le décor, puis deux palettes de sprites (elles sont dans la banque des drapeaux)
loadColors:
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,flagColors
	ld de,w2TilesetBgPalettes
	ldbc :flagColors, 8*8
	call copyBytesFromBank
	ld hl,flagSpriteColors
	ld de,w2TilesetSprPalettes
	ldbc :flagSpriteColors, 2*8
	call copyBytesFromBank
	xor a
	ld ($ff00+R_SVBK),a
	ret

;;
; @param[out]	a	Où Marine se pose, sur le drapeau visé
getGullX:
	ld a,(LANGUE_CHOICE)
	swap a
	add a
	add 8
	ret

;;
; Le cadre du drapeau visé, et Marine dessus
draw:
	call clearOam
	ld hl,LANGUE_TIMER
	inc (hl)
	call getGullX
	ld b,a
	ld hl,LANGUE_GULL_X
	ld a,(hl)
	cp b
	jr z,@perched

	; Elle vole jusque-là, 4 pixels par image
	ld c,$00
	jr nc,+
	ld c,2*5 ; (@gulls : vers la droite)
	add 8
+
	sub 4
	ld (hl),a
	ld a,(LANGUE_TIMER)
	bit 2,a
	ld a,LANGUE_GULL_WINGS_UP
	jr z,+
	inc a
+
	ld b,FLAGS_Y-21
	jr @gull

	; Posée : elle se tasse de temps en temps, puis fait un clin d'œil
@perched:
	ld c,$00
	ld b,FLAGS_Y-16
	ld a,(LANGUE_TIMER)
	and $7f
	cp 112
	ld a,LANGUE_GULL_PERCHED
	jr c,@gull
	ld a,(LANGUE_TIMER)
	rlca
	ld a,LANGUE_GULL_CROUCH
	jr nc,@gull
	ld a,LANGUE_GULL_WINK
@gull:
	ld hl,@gulls
	add a
	add c
	rst_addAToHl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,(LANGUE_GULL_X)
	ld c,a
	call addSpritesToOam_withOffset

	ld a,(LANGUE_CHOICE)
	swap a
	add a
	ld c,a
	ld b,FLAGS_Y
	ld hl,@corners
	jp addSpritesToOam_withOffset

; Un coin (la tuile 0), en miroir : à 3 pixels du drapeau, qui commence 4 pixels plus à droite que la colonne
@corners:
	.db $04
	.db $0d $09 $00 $00
	.db $0d $1f $00 $20
	.db $13 $09 $00 $40
	.db $13 $1f $00 $60

; Marine : ses images, tournée vers la gauche, puis vers la droite (la tuile de l'image n : 2 + 4n)
@gulls:
	.dw @gull0 @gull1 @gull2 @gull3 @gull4
	.dw @gullR0 @gullR1 @gullR2 @gullR3 @gullR4
	.repeat 5 index N
@gull{N}:
	.db $02
	.db $10 $08, 2+N*4, $01
	.db $10 $10, 4+N*4, $01
@gullR{N}:
	.db $02
	.db $10 $08, 4+N*4, $21
	.db $10 $10, 2+N*4, $21
	.endr
