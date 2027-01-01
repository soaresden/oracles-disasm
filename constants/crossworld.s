.define SRAMBANK_OTHERGAME_BACKUP	$00
.define SRAMBANK_BOOTSTRAP		$01
.define SRAMBANK_AGES			$02
.define SRAMBANK_SEASONS		$03

; SRAMBANK_OTHERGAME_BACKUP
.define AGES_BACKUP			$a000
.define SEASONS_BACKUP			$a550
.define CURRENT_SAVED_GAME_START	$aaa0 ; $0 for ages, $1 for seasons

; FR: Ages-only wram used by the shared bank 0 code (must stay identical in both games)
.define AGES_wPirateShipY		$c6ed
.define AGES_wPirateShipX		$c6ee

; FR: option switches, one byte each in bank 0 (shared by both games), set by
; the web patcher (fr/options.json must match). 0 = off, anything else = on.
.define OPTIONS_SIGNATURE_ADDR		$3fe0
.define OPT_TITLE_COMBINED		$3ff0
.define OPT_VASU_SHORTCUT		$3ff1
.define OPT_DOOR_ICONS			$3ff2
.define OPT_HUD_GAME_ICON		$3ff3
.define OPT_LINKED_WARNING		$3ff4
.define OPT_AUTO_SECRETS		$3ff5
.define OPT_HUD_BOTTOM			$3ff6	; until it is chosen in the game (wFrHudAtBottom)
.define OPT_REWARD_MARKERS		$3ff7
.define OPT_US_ROOMS			$3ff8	; 0 = rooms of the European version, 1 = of the American one
.define OPT_GBA_SHOP			$3ff9
.define OPT_MAP_HEARTS			$3ffa
.define OPT_COMPLETION			$3ffb	; progress screen after the pages of the inventory
.define OPT_DOORS_PLACE			$3ffc	; 0 = Vasu's shop, 1 = Farore's library (Maku Tree), 2 = both
.define OPT_DOORS_LATER			$3ffd	; 0 = open from the start, 1 = once the first game is finished
					; (always open in the linked game). Original games: 0, then 1.

.define OPT_FULL_COMPLETION		$3ffe
.define OPT_LESS_GRIND			$3fff
.define OPT_TIGHT_TEXT			$3fef	; the table grows downwards from here
.define OPT_NO_BEEP			$3fee	; no low health beep
.define OPT_HOLD_SWIM			$3fed	; mermaid suit: hold the d-pad instead of tapping it
.define OPT_SHORT_SCENES		$3fec	; shorter harp / flute / time travel / season change
.define OPT_SOFT_SOIL			$3feb	; soft soil (gasha spots) marked on the map
.define OPT_GALE_DUNGEON		$3fea	; gale seeds in a dungeon: back to the entrance
.define OPT_GORON_TREE			$3fe9	; seed tree in Goron Mountain (Seasons)
; Second table, below the signature
.define OPTIONS2_ADDR			$3fd8
.define OPT_BOMBCHUS			$3fdf	; bombchus dropped by enemies, 20 at most
.define OPT_THREE_RINGS			$3fde	; three rings at once
.define OPT_RING_ATTACKS		$3fdd	; transformed Link attacks like the enemy
.define OPT_BOSS_CAVE			$3fdc	; cave of the bosses
.define OPT_REMOTE_GASHA		$3fdb	; gasha seeds planted and harvested from the map
.define OPT_REMOTE_APPRAISAL		$3fd9	; new rings appraised without going to Vasu's
.define OPT_MAP_COORDS			$3fda	; letters and numbers around the map
.define OPT_LANGUAGE			$3fd8	; 8 MiB rom, until it is chosen in the game (wFrLanguage): 0 = the
					; game asks at the first start; 1-5 = English, French, German,
					; Italian, Spanish, without asking

; FR: wSubmenuState value marking Farore's secret list (menu $0a) as the
; secrets tracker opened from the progress screen (openMenu clears it otherwise)
.define MENU_FR_SECRET_LIST		$0a
.define FR_TRACKER_MARK			$ff
; FR: same for the completion menu (OPT_COMPLETION), opened after the inventory
.define FR_COMPLETION_MARK		$fe

; FR: wFrHudPhase values (see frHudBottomVblank)
.define FRHUD_PHASE_GAME		1
.define FRHUD_PHASE_LCDC_A7		2
.define FRHUD_PHASE_RING_TEXT		3
.define FRHUD_PHASE_RING_END		4
.define FRHUD_PHASE_STATUS		5

; FR: Ages' GLOBALFLAG_RETURNED_DOG, also read from Seasons: Mamamu (exchange 6
; of the secrets that begin in Seasons) never sets her DONE flag
.define FR_AGES_GLOBALFLAG_RETURNED_DOG	$3b

; FR: original Ages titlescreen, used when OPT_TITLE_COMBINED is off
.define FR_GFXH_TITLE_ORIG		$bb
.define FR_PALH_TITLE_ORIG		$cb

; FR: BG palette of the icons above Vasu's doors
.define FR_DOOR_ICON_PALETTE		$03
.define FR_FARORE_ICON_PALETTE		$04	; Farore's library
.ifdef ROM_AGES
.define FR_OTHER_GAME_ICON		$3c	; sun
.else
.define FR_OTHER_GAME_ICON		$3a	; hourglass
.endif

; FR: Vasu's shop, where the door to the other game is
.ifdef ROM_AGES
.define VASU_MAP_ROOM			$58
.define VASU_GROUP			$02
.define VASU_ROOM			$ee
.define VASU_OTHER_GAME_DOOR_POS	$57	; a bit in front of the right door
.define FARORE_GROUP			$05
.define FARORE_ROOM			$cf
.else
.define VASU_MAP_ROOM			$e8
.define VASU_GROUP			$03
.define VASU_ROOM			$91
.define VASU_OTHER_GAME_DOOR_POS	$53	; a bit in front of the left door
.define FARORE_GROUP			$04
.define FARORE_ROOM			$e8
.endif
.define VASU_POS			$55	; map shortcut destination
.define FARORE_DOOR_POS			$95	; above the door to the other game (OPT_DOORS_PLACE)

; FR: set once the player agreed to enter the linked game before finishing the
; first one (OPT_LINKED_WARNING)
.define GLOBALFLAG_FR_LINKED_WARNING_OK	GLOBALFLAG_7f

; FR: the other game's global flags, in its save copy (SRAMBANK_OTHERGAME_BACKUP).
; wFileStart is $c5b0 in both games; wGlobalFlags is $c6d0 (Ages) / $c6ca (Seasons).
.ifdef ROM_AGES
.define FR_OTHER_GAME_GLOBALFLAGS	SEASONS_BACKUP + $c6ca - $c5b0
.else
.define FR_OTHER_GAME_GLOBALFLAGS	AGES_BACKUP + $c6d0 - $c5b0
.endif

; FR: Farore's square on the overworld map (reward markers)
.ifdef ROM_AGES
.define FR_FARORE_MAP_GROUP		$00
.define FR_FARORE_MAP_ROOM		$38
.else
.define FR_FARORE_MAP_GROUP		$00
.define FR_FARORE_MAP_ROOM		$c9
.endif

; FR: body of a function: does Link have this ring already, appraised or not? There is one
; copy in each bank that needs it. bc, de and hl are preserved.
; @param	a	Ring
; @param[out]	zflag	nz if he does
.macro m_FrCheckHasRing
	push hl
	push bc
	ld b,a
	ld hl,wRingsObtained
	call checkFlag
	jr nz,++
	ld hl,wUnappraisedRings
	ld c,$40
-
	ldi a,(hl)
	xor b
	and $bf ; bit 6: not appraised; bit 7: empty slot
	jr z,+
	dec c
	jr nz,-
	jr ++
+
	inc a
++
	pop bc
	pop hl
	ret
.endm

; 8 MiB rom: first bank of code/crossworldLangMenus.s (one per language)
.define FR_MENUS_BANK	$71

; Settings of the game (code/crossworldSettings.s)
.define MENU_FR_SETTINGS	$0b	; wOpenedMenuType
.define FR_INTRO_STAGE_SETTINGS	$05	; wIntroStage
