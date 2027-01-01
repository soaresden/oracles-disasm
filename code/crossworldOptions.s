; FR: option switches read by the game, written by the web patcher.
; Bank 0 is shared by both games (and must stay identical in both builds), so
; one copy serves Ages and Seasons. See constants/crossworld.s and fr/options.json.

.BANK $00 SLOT 0
.ORGA OPTIONS2_ADDR

.SECTION "FR_Options2" FORCE

	.db $00	; OPT_LANGUAGE
	.db $01	; OPT_REMOTE_APPRAISAL
	.db $01	; OPT_MAP_COORDS
	.db $00	; OPT_REMOTE_GASHA
	.db $01	; OPT_BOSS_CAVE
	.db $01	; OPT_RING_ATTACKS
	.db $00	; OPT_THREE_RINGS
	.db $00	; OPT_BOMBCHUS

.ENDS

.ORGA OPTIONS_SIGNATURE_ADDR

.SECTION "FR_Options" FORCE

	.ASC "ZOCFROPT"		; signature the patcher looks for
	.db $01			; table version
	.db $00	; OPT_GORON_TREE
	.db $01	; OPT_GALE_DUNGEON
	.db $00	; OPT_SOFT_SOIL
	.db $00	; OPT_SHORT_SCENES
	.db $01	; OPT_HOLD_SWIM
	.db $00	; OPT_NO_BEEP
	.db $00	; OPT_TIGHT_TEXT (original letters)

; Default values (all on, except: bottom status bar (top by default), map
; markers and map hearts (no spoilers), Advance shop on)
	.db $01	; OPT_TITLE_COMBINED
	.db $01	; OPT_VASU_SHORTCUT
	.db $01	; OPT_DOOR_ICONS
	.db $01	; OPT_HUD_GAME_ICON
	.db $01	; OPT_LINKED_WARNING
	.db $01	; OPT_AUTO_SECRETS
	.db $00	; OPT_HUD_BOTTOM
	.db $00	; OPT_REWARD_MARKERS
	.db $00	; OPT_US_ROOMS (European rooms)
	.db $01	; OPT_GBA_SHOP
	.db $00	; OPT_MAP_HEARTS
	.db $01	; OPT_COMPLETION
	.db $00	; OPT_DOORS_PLACE (Vasu's shop)
	.db $00	; OPT_DOORS_LATER (open from the start)
	.db $01	; OPT_FULL_COMPLETION
	.db $00	; OPT_LESS_GRIND

.ENDS
