; FR: settings chosen in the game, the same for both games and all the files:
; - the language (8 MiB rom: wFrLanguage), on five flags;
; - the status bar at the top or at the bottom of the screen (wFrHudAtBottom), on two small
;   pictures of the game.
; They are kept in the save data of the cartridge, in the 16 bytes that nothing uses after the
; files of Ages (SRAMBANK_AGES, $bff0).
;
; The page is opened by Select after the last page of the inventory (menu MENU_FR_SETTINGS,
; code/bank2.s), and at the first start, after the logos (8 MiB rom only: code/bank3.s), or
; when Select is held at the end of the logos.
; Up / Down: other row; Left / Right: change (at once); Select: first page of the inventory;
; A, B or Start: back to the game.
;
; Pictures: fr/make_settings.py. Same bank and address in both games (called from bank 0).

.define FR_SETTINGS_SRAM	$bff0	; "ZOC1", language, status bar, sum of those two + $5a
.define FR_SETTINGS_ROW		wTmpcbb3	; 0 = language, 1 = status bar
.define FR_SETTINGS_NUM_LANGS	5

.include "code/crossworldSettingsGfx.s"

;;
; Reads the settings when the game starts (init, code/bank3.s).
; @param[out]	b	$00 if they were never chosen
frSettings_load:
	ld a,SRAMBANK_AGES
	ld ($4444),a
	ld hl,FR_SETTINGS_SRAM
	ld de,@magic
	ld b,$04
-
	ld a,(de)
	cp (hl)
	jr nz,@none
	inc de
	inc l
	dec b
	jr nz,-
	ldi a,(hl)
	ld c,a
	cp FR_SETTINGS_NUM_LANGS
	jr nc,@none
	ldi a,(hl)
	ld d,a
	add c
	add $5a
	cp (hl)
	jr nz,@none
	ld b,$01
	jr @set

@none:
	; Default settings of the rom (bytes written by the web page or the tests)
	ld a,(OPT_LANGUAGE)
	ld b,a
	dec a
	ld c,a
	cp FR_SETTINGS_NUM_LANGS
	jr c,+
	ld c,$00
+
	ld a,(OPT_HUD_BOTTOM)
	ld d,a
@set:
	ld a,SRAMBANK_BOOTSTRAP
	ld ($4444),a
.ifndef CART_MBC3
	ld a,c
	ld (wFrLanguage),a
.endif
	ld a,d
	ld (wFrHudAtBottom),a
	ret

@magic:
	.db $5a $4f $43 $31

;;
frSettings_save:
	ld a,SRAMBANK_AGES
	ld ($4444),a
	ld hl,FR_SETTINGS_SRAM
	ld de,frSettings_load@magic
	ld b,$04
-
	ld a,(de)
	ldi (hl),a
	inc de
	dec b
	jr nz,-
	ld a,(wFrLanguage)
	ldi (hl),a
	ld b,a
	ld a,(wFrHudAtBottom)
	ldi (hl),a
	add b
	add $5a
	ld (hl),a
	ld a,SRAMBANK_BOOTSTRAP
	ld ($4444),a
	ret

;;
; End of the logos (intro, code/bank3.s): the page is shown if the language was never chosen,
; or if Select is held.
frSettings_afterLogos:
.ifndef CART_MBC3
	call frSettings_load
	ld a,b
	or a
	jr z,+
	ld a,(wKeysPressed)
	cp BTN_SELECT
	ret nz
+
	ld a,FR_INTRO_STAGE_SETTINGS
	ld (wIntroStage),a
	xor a
	; Start would go straight to the titlescreen
	ldh (<hIntroInputsEnabled),a
	inc a
	ld (wMenuActiveState),a
.endif
	ret

;;
; Page shown during the intro. A or Start: go on with the film.
frSettings_intro:
.ifndef CART_MBC3
	ld a,(wMenuActiveState)
	rst_jumpTable
	.dw @leave
	.dw frSettings_loadPage
	.dw @choose

@choose:
	call frSettings_drawFrames
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call frSettings_changeSettings
	ld a,(wKeysJustPressed)
	and BTN_A | BTN_START
	ret z
	call frSettings_save
	ld a,SND_SELECTITEM
	call playSound
	xor a
	ld (wMenuActiveState),a
	jp fadeoutToWhite

@leave:
	call frSettings_drawFrames
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call clearOam
	ld a,$02
	ld (wIntroStage),a
	xor a
	ld (wIntroVar),a
	ld (wIntro.cinematicState),a
	ld (FR_SETTINGS_ROW),a
	jp enableIntroInputs
.else
	ret
.endif

;;
; Page of the inventory (wOpenedMenuType = MENU_FR_SETTINGS)
frSettings_menu:
	ld a,(wMenuActiveState)
	rst_jumpTable
	.dw @fadeOut
	.dw frSettings_loadPage
	.dw @choose
	.dw @firstPage

@fadeOut:
	ld hl,wMenuActiveState
	inc (hl)
	ld a,SND_OPENMENU
	call playSound
	jp fastFadeoutToWhite

@choose:
	call frSettings_drawFrames
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call frSettings_changeSettings
	ld a,(wKeysJustPressed)
	bit BTN_BIT_SELECT,a
	jr nz,@select
	and BTN_A | BTN_B | BTN_START
	ret z
	call frSettings_fixSavedItems
	jpab bank2.frCloseMenu

@select:
	ld hl,wMenuActiveState
	inc (hl)
	ld a,SND_OPENMENU
	call playSound
	jp fastFadeoutToWhite

@firstPage:
	call frSettings_drawFrames
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	call frSettings_fixSavedItems
	call clearOam
	; As when the inventory opens (_saveGraphicsOnEnterMenu). It turns the lcd off itself, on
	; the next frame: with the lcd off, the main loop would wait for the vblank forever.
	ld hl,wMenuUnionStart
	ld b,wMenuUnionEnd-wMenuUnionStart
	call clearMemory
	ld (wMenuActiveState),a
	ld (wSubmenuState),a
	inc a
	ld (wOpenedMenuType),a ; the inventory
	ret

;;
frSettings_loadPage:
	ld a,(wPaletteThread_mode)
	or a
	ret nz

	call clearOam
	call disableLcd
	ld hl,frSettingsSprites
	ld de,$8000
	call frSettings_decompress
	ld hl,frSettingsTiles
	ld de,$8800+FR_SETTINGS_TITLE_SIZE
	call frSettings_decompress
	ld hl,frSettingsMap
	ld de,$9800
	call frSettings_decompress
	ld hl,frSettingsAttributes
	ld de,$9801
	call frSettings_decompress
	call frSettings_loadTitle

	; Base palettes: the fade starts from them
	ld a,:w2TilesetBgPalettes
	ld ($ff00+R_SVBK),a
	ld hl,frSettingsBgPalettes
	ld de,w2TilesetBgPalettes
	ld b,frSettingsBgPalettesEnd-frSettingsBgPalettes
	call copyMemory
	ld hl,frSettingsSpritePalettes
	ld de,w2TilesetSprPalettes
	ld b,$10
	call copyMemory
	xor a
	ld ($ff00+R_SVBK),a
	ld ($ff00+R_VBK),a

	ldh (<hCameraX),a
	ldh (<hCameraY),a
	ld (wScreenOffsetX),a
	ld (wScreenOffsetY),a
.ifdef CART_MBC3
	inc a
.endif
	ld (FR_SETTINGS_ROW),a
	ld a,$07
	call loadGfxRegisterStateIndex
	ld a,-FR_SETTINGS_SHIFT
	ld (wGfxRegs1.SCX),a
	ld a,$02
	ld (wMenuActiveState),a
	call frSettings_drawFrames
	jp fastFadeinFromWhite

;;
; @param	hl	Compression mode, size, data
; @param	de	Vram destination
frSettings_decompress:
	ldi a,(hl)
	or :frSettingsTiles
	ld c,a
	ldi a,(hl)
	ld b,a
	jp decompressGraphics

;;
; Title of the page, in the language of the game (only with the lcd off)
frSettings_loadTitle:
	ld hl,frSettingsTitles
.ifndef CART_MBC3
	ld a,(wFrLanguage)
	rst_addDoubleIndex
.endif
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld de,$8800
	jr frSettings_decompress

;;
; Up / Down / Left / Right
frSettings_changeSettings:
	ld a,(wKeysJustPressed)
	ld b,a
.ifndef CART_MBC3
	and BTN_UP | BTN_DOWN
	jr z,+
	ld hl,FR_SETTINGS_ROW
	ld a,(hl)
	xor $01
	ld (hl),a
	jr @sound
+
.endif
	ld a,b
	and BTN_LEFT | BTN_RIGHT
	ret z
	ld a,(FR_SETTINGS_ROW)
	or a
	jr nz,@statusBar

.ifndef CART_MBC3
	ld hl,wFrLanguage
	ld a,(hl)
	bit BTN_BIT_LEFT,b
	jr nz,@left
	inc a
	cp FR_SETTINGS_NUM_LANGS
	jr c,@setLanguage
	xor a
	jr @setLanguage
@left:
	or a
	jr nz,+
	ld a,FR_SETTINGS_NUM_LANGS
+
	dec a
@setLanguage:
	ld (hl),a
	call frSettings_queueTitle
	jr @changed
.endif

@statusBar:
	; Left = at the top, right = at the bottom
	ld c,$00
	bit BTN_BIT_LEFT,b
	jr nz,+
	inc c
+
	ld hl,wFrHudAtBottom
	ld a,(hl)
	or a
	jr z,+
	ld a,$01
+
	cp c
	ret z
	ld (hl),c
@changed:
	; (At the first start, the settings are only saved with A or Start)
	ld a,(wOpenedMenuType)
	or a
	call nz,frSettings_save
@sound:
	ld a,SND_MENU_MOVE
	jp playSound

.ifndef CART_MBC3
;;
; Title in the new language, while the page is shown: decompressed in wram, then copied during
; the vblank.
frSettings_queueTitle:
	ld a,($ff00+R_SVBK)
	push af
	ld hl,frSettingsTitles
	ld a,(wFrLanguage)
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld de,w7d800|$07
	call frSettings_decompress
	xor a
	ld ($ff00+R_VBK),a
	pop af
	ld ($ff00+R_SVBK),a
	ld hl,w7d800
	ld de,$8800
	ldbc FR_SETTINGS_TITLE_SIZE/16-1, $07
	jp queueDmaTransfer
.endif

;;
; Frames around the choice of each row: gold in the current row, grey in the other one
frSettings_drawFrames:
	call clearOam
	ld a,(wFrHudAtBottom)
	or a
	ld c,$00
	jr z,+
	ld c,FR_SETTINGS_APART
+
	ld b,$00
.ifdef CART_MBC3
	ld hl,frSettingsBarFrame
	jp addSpritesToOam_withOffset
.else
	ld a,(FR_SETTINGS_ROW)
	or a
	ld hl,frSettingsBarFrame
	jr nz,+
	ld hl,frSettingsBarFrameGrey
+
	call addSpritesToOam_withOffset

	ld a,(wFrLanguage)
	swap a
	add a ; 32 pixels from one flag to the next
	ld c,a
	ld b,$00
	ld a,(FR_SETTINGS_ROW)
	or a
	ld hl,frSettingsFlagFrame
	jr z,+
	ld hl,frSettingsFlagFrameGrey
+
	jp addSpritesToOam_withOffset
.endif

;;
; The sprites that come back when the menu closes (w4SavedOam) have the A/B items where the
; status bar was: put them where it is now.
frSettings_fixSavedItems:
	ld a,($ff00+R_SVBK)
	push af
	ld a,:w4SavedOam
	ld ($ff00+R_SVBK),a
	ld a,(wFrHudAtBottom)
	or a
	ld b,$10
	jr z,+
	ld b,$90
+
	ld hl,w4SavedOam
	ld c,$04
@next:
	ld a,(hl)
	and $7f
	cp $10
	jr nz,+
	inc l
	ldd a,(hl)
	cp $50
	jr nc,+
	ld (hl),b
+
	ld a,l
	add $04
	ld l,a
	dec c
	jr nz,@next
	pop af
	ld ($ff00+R_SVBK),a
	ret
