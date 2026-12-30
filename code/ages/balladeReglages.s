; ==================================================================================================
; BALLADE: la page des options (MENU_BALLADE_REGLAGES), la 5e du menu, après la progression. Deux rangées :
; - la langue du jeu, sur les cinq drapeaux (balladeLangue.s : elle est celle du jeu, pas d'un fichier) ;
; - la barre d'état en haut ou en bas de l'écran, sur deux petits écrans du jeu (dans la sauvegarde :
;   wBalladeHudChoice, constants/common/version.s).
; Un cadre autour de ce qui est choisi : d'or sur la rangée où l'on est, gris sur l'autre.
; Haut / Bas : l'autre rangée ; Gauche / Droite : changer ; Select : la première page ; A, B ou Start : retour au jeu.
; Les images : tools/make_reglages.py (balladeReglagesGfx.s, balladeReglagesData.s), art/reglages.txt, art/drapeaux.txt.
; ==================================================================================================
; La rangée où l'on est : 0 la barre d'état, 1 la langue
.define REGLAGES_ROW wTmpcbb3

main:
	call clearOam
	ld a,(wMenuActiveState)
	or a
	jp nz,@choose

	call disableLcd
	call stopTextThread
	ld hl,reglagesTiles
	ld de,$8800
	ldbc $7f, :reglagesTiles
	call queueDmaTransfer
	ld hl,reglagesTiles+$800
	ld de,$9000
	ldbc $7f, :reglagesTiles
	call queueDmaTransfer
	ld hl,reglagesSprites
	ld de,$8000
	ldbc $01, :reglagesSprites
	call queueDmaTransfer

	ld hl,reglagesMap
	ld de,$9800
	ldbc 35, :reglagesMap
	call queueDmaTransfer
	ld hl,reglagesAttributes
	ld de,$9801
	ldbc 35, :reglagesAttributes
	call queueDmaTransfer
	call @loadTitle

	; Les couleurs, dans les palettes « de base » (le fondu part de là)
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,reglagesBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,reglagesBgPalettesEnd-reglagesBgPalettes
	call copyMemory
	ld hl,reglagesSpritePalettes
	ld de,w2TilesetSprPalettes
	ld b,$10
	call copyMemory
	ld a,$01
	ld ($ff00+R_SVBK),a

	ld a,$15
	call loadGfxRegisterStateIndex
	xor a
	ld (REGLAGES_ROW),a
	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
	ld a,-REGLAGES_SHIFT
	ld (wGfxRegs1.SCX),a
	ld hl,wMenuActiveState
	inc (hl)
	call @drawFrames
	jp fastFadeinFromWhite

@choose:
	call @drawFrames
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wKeysJustPressed)
	bit BTN_BIT_SELECT,a
	jp nz,@firstPage
	bit BTN_BIT_UP,a
	jr nz,@otherRow
	bit BTN_BIT_DOWN,a
	jr nz,@otherRow
	bit BTN_BIT_LEFT,a
	jr nz,@left
	bit BTN_BIT_RIGHT,a
	jr nz,@right
	and BTN_A | BTN_B | BTN_START
	ret z
	ld hl,wMenuLoadState
	inc (hl)
	ld a,SND_CLOSEMENU
	call playSound
	jp fastFadeoutToWhite

@otherRow:
	ld a,(REGLAGES_ROW)
	xor $01
	ld (REGLAGES_ROW),a
	ld a,SND_MENU_MOVE
	jp playSound

	; La langue d'avant, la suivante : le titre change aussitôt
@previousLanguage:
	ld a,(wActiveLanguage)
	or a
	jr nz,+
	ld a,LANGUE_COUNT
+
	dec a
	jr @setLanguage
@nextLanguage:
	ld a,(wActiveLanguage)
	inc a
	cp LANGUE_COUNT
	jr c,@setLanguage
	xor a
@setLanguage:
	ld b,a
	callab balladeLangue.setB
	ld a,SND_MENU_MOVE
	call playSound

;;
; Le titre, dans la langue du jeu
@loadTitle:
	ld a,(wActiveLanguage)
	swap a
	add a
	add a			; (64 octets par langue ; la 4e : $100)
	ld hl,reglagesTitles
	jr nc,+
	inc h
+
	rst_addAToHl
	ld de,REGLAGES_TITLE
	ldbc $03, :reglagesTitles
	jp queueDmaTransfer

@left:
	ld a,(REGLAGES_ROW)
	or a
	jr nz,@previousLanguage
	m_BalladeHudBas
	ret z
	ld b,$40
	jr @set
@right:
	ld a,(REGLAGES_ROW)
	or a
	jr nz,@nextLanguage
	m_BalladeHudBas
	ret nz
	ld b,$c0
@set:
	ld hl,wBalladeHudChoice
	ld a,(hl)
	and $3f
	or b
	ld (hl),a
	ld a,SND_MENU_MOVE
	jp playSound

@firstPage:
	call disableLcd
	ld hl,wTmpcbb3
	ld b,$10
	call clearMemory
	xor a
	ld (wMenuActiveState),a
	ld (wSubmenuState),a
	inc a			; MENU_INVENTORY
	ld (wOpenedMenuType),a
	ld a,SND_OPENMENU
	call playSound
	jpab bank2.runInventoryMenu

;;
; Les deux cadres : le petit écran choisi, le drapeau de la langue
@drawFrames:
	m_BalladeHudBas
	ld c,$00
	jr z,+
	ld c,REGLAGES_APART
+
	ld b,$00
	ld a,(REGLAGES_ROW)
	or a
	ld hl,reglagesFrame
	jr z,+
	ld hl,reglagesFrameGrey
+
	call addSpritesToOam_withOffset

	ld a,(wActiveLanguage)
	swap a
	add a			; (32 pixels d'un drapeau à l'autre)
	ld c,a
	ld b,$00
	ld a,(REGLAGES_ROW)
	or a
	ld hl,reglagesFlagFrame
	jr nz,+
	ld hl,reglagesFlagFrameGrey
+
	jp addSpritesToOam_withOffset

.include "code/ages/balladeReglagesData.s"
