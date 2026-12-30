; ==================================================================================================
; BALLADE: l'entrée d'un donjon (INTERAC_BALLADE_OBJECT $09, code/ages/balladeObjects.s).
; Son nom, ses blocs et ses cristaux à zéro, le point de retour. Après la fin, si Link y a déjà fait
; quelque chose, on demande d'abord : continuer, ou le refaire de zéro (les monstres, les énigmes, les
; clés et les coffres reviennent ; les coffres déjà ouverts une fois comptent toujours dans le pour cent :
; balladeTracker.remember). La Fosse de Bulle ($09) et la Tour ($08, son escalier descend refaire les
; étages) n'en font pas partie.
; ==================================================================================================

;;
; @param	d	L'objet
entrance:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@answer

	; Attendre la fin de l'arrivée dans la salle
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	and $01
	ret z
	ld a,(wTextIsActive)
	or a
	ret nz
	; Par l'arche du bas seulement (toujours la colonne 7)
	ld a,(w1Link.yh)
	cp $80
	jp c,interactionDelete
	ld a,(w1Link.xh)
	sub $60
	cp $30
	jp nc,interactionDelete
	call somethingToRedo
	jr z,@enter
	call interactionIncState
	ld bc,TX_5a17
	jp showText

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,(de)
	dec a
	jr nz,@again
	ld a,(wSelectedTextOption)
	or a
	jr z,@enter
	call interactionIncState
	ld bc,TX_5a51
	jp showText

; De zéro : le donjon est remis à neuf, et Link y entre de nouveau
@again:
	callab balladeTracker.remember
	call reset
	call clearEnemiesKilledList
	ld a,(wActiveGroup)
	or $80
	ld (wWarpDestGroup),a
	ld a,(wActiveRoom)
	ld (wWarpDestRoom),a
	call linkPosition
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld a,$03
	ld (wWarpTransition2),a
	jp interactionDelete

@enter:
	call initializeDungeonStuff
	call setDeathRespawnPoint
	ld a,(wDungeonIndex)
	add <TX_0200
	ld c,a
	ld b,>TX_0200
	call showText
	jp interactionDelete

; @param[out]	a	La case de Link
linkPosition:
	ld a,(w1Link.xh)
	swap a
	and $0f
	ld b,a
	ld a,(w1Link.yh)
	and $f0
	or b
	ret

;;
; Un donjon qui se refait, où quelque chose est fait (une clé, une porte, un coffre, un boss...) ?
; La salle de l'entrée ne compte pas.
; @param[out]	zflag	nz : oui
somethingToRedo:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	ret z
	ld a,(wDungeonIndex)
	cp $08
	jr z,@no
	cp $09
	jr z,@no
	cp $0f
	jr nc,@no
	ld hl,wDungeonSmallKeys
	rst_addAToHl
	ld a,(hl)
	or a
	ret nz
	ld a,(wDungeonIndex)
	ld hl,wDungeonBossKeys
	call checkFlag
	ret nz
	ld c,$00
@nextRoom:
	call dungeonRoom
	jr z,@skip
	ld a,(wActiveRoom)
	cp b
	jr z,@skip
	call keptFlags
	cpl
	and (hl)
	ret nz
@skip:
	inc c
	jr nz,@nextRoom
@no:
	xor a
	ret

;;
; Les petites clés, la clé du boss et les drapeaux des salles repartent à zéro
reset:
	ld a,(wDungeonIndex)
	ld hl,wDungeonSmallKeys
	rst_addAToHl
	ld (hl),$00
	ld a,(wDungeonIndex)
	ld hl,wDungeonBossKeys
	call unsetFlag
	ld c,$00
@nextRoom:
	call dungeonRoom
	jr z,@skip
	call keptFlags
	and (hl)
	ld (hl),a
@skip:
	inc c
	jr nz,@nextRoom
	ret

;;
; @param	c	Une place du plan du donjon (w2DungeonLayout, banque 2 de la WRAM)
; @param[out]	b	Sa salle
; @param[out]	zflag	z : pas de salle
dungeonRoom:
	ld a,($ff00+R_SVBK)
	push af
	ld a,:w2DungeonLayout
	ld ($ff00+R_SVBK),a
	ld b,>w2DungeonLayout
	ld a,(bc)
	ld b,a
	pop af
	ld ($ff00+R_SVBK),a
	ld a,b
	or a
	ret

;;
; Les drapeaux qu'une salle garde : visitée ; et dans la salle du boss ou de l'essence, l'objet pris (le
; réceptacle, l'essence : ils ne se gagnent qu'une fois)
; @param	b	La salle
; @param[out]	a	Le masque de ce qui reste
; @param[out]	hl	L'adresse de ses drapeaux
keptFlags:
	push bc
	call getRoomDungeonProperties
	ld a,b
	pop bc
	push bc
	and DUNGEONROOMPROPERTY_BOSS
	jr nz,@kept
	; l'essence du Phare (4:11), du Coffre à Jouets (4:2e), de la Cathédrale (5:7b) ; ailleurs, elle est chez le boss
	ld a,(wDungeonIndex)
	ld c,a
	cp $01
	ld a,$11
	jr z,+
	ld a,c
	cp $02
	ld a,$2e
	jr z,+
	ld a,c
	cp $05
	ld a,$7b
	jr nz,@room
+
	cp b
	jr nz,@room
@kept:
	ld a,$30
	jr @address
@room:
	ld a,$10
@address:
	push af
	ld a,(wDungeonFlagsAddressH)
	ld h,a
	ld l,b
	pop af
	pop bc
	ret
