; FR: 100% possible (OPT_FULL_COMPLETION): in the combined game, everything can be
; done without starting a new game in the other order. Thanks to d0k3 for the list
; of what was missing:
;
; - Hero's Cave (first game too) and both Seas of Storms:
;   code/ages/tileSubstitutions.s (@frCheckOpen) and
;   object_code/seasons/interactionCode/bank15.s (_frCheckLinkedHerosCave; in Seasons,
;   the second cave takes the place of the first one, once its chests are open).
; - Rings #20, #22, #34, #48: each one of them is the reward of a secret that
;   exists only in one order. The characters now give two rings:
;   Mamamu Yan and the master diver #22 + #34, Plen and the temple fairy #20 + #48
;   (frGiveTwinRing in scripts/common/scriptHelper.s).
; - Victory ring: given by Vasu after Ganon's defeat (the original game has the
;   text, but forgets the victory).

;;
; Called at the end of both games, after the credits. The first game asks to save (then
; gameCompleteDialog_markGameAsComplete), but the linked one never saves: writes only its
; end in the last save. wFileIsCompleted: $01 for the first game (original
; code), $02 for the linked one, which must keep its companions' scenes
; (_companionScript_genericState0). It's what shows the hero button and the boss cave.
frMarkGanonBeaten:
	call checkIsLinkedGame
	ret z
.ifdef ROM_AGES
	ld a,SRAMBANK_AGES
.else
	ld a,SRAMBANK_SEASONS
.endif
	ld ($4444),a
	ld c,$02
	call fileManagement_caller ; load

	ld a,$02
	ld (wFileIsCompleted),a
	ld a,(OPT_FULL_COMPLETION)
	or a
	jr z,+
	ld a,GLOBALFLAG_BEAT_GANON
	call setGlobalFlag
+
	jp saveFileInGame
