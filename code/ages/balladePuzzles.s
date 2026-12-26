; ==================================================================================================
; BALLADE: les énigmes de blocs de nos donjons.
;
; pattern (INTERAC_BALLADE_CREUSE $2a, invisible) : le coffre apparaît quand chaque bloc est à sa place
;   (@patterns). Y = la case du coffre (courte), X = le numéro de l'énigme. Les blocs reviennent à leur
;   place quand on sort de la salle : jamais de blocage.
;
; Les autres énigmes se servent d'objets d'Ages : le cube qui roule (4:3b : INTERAC_COLORED_CUBE), les
; dalles à chauffer d'un seul trait (4:b2 : INTERAC_TILE_FILLER), le bouton et le diamant (5:7c).
; ==================================================================================================

;;
; $2b, $2c (invisibles, posés sur un pot ou un buisson) : casser la brique donne toujours des bombes ($2b)
; ou des graines de feu ($2c). À mettre dans chaque salle dont l'énigme en demande : à court de
; bombes, on ne dépend jamais du hasard. (L'ENEMY_ITEM_DROP_PRODUCER d'Ages fait pareil, mais il ne
; revient qu'après huit autres salles ; ici, sortir et revenir suffit.)
refill:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@wait
	ld a,$01
	ld (de),a
	call objectGetTileAtPosition
	ld e,Interaction.var30
	ld (de),a
	ret
@wait:
	call objectGetTileAtPosition
	ld h,d
	ld l,Interaction.var30
	cp (hl)
	ret z
	; Rien si Link n'a pas encore l'objet
	call @getDrop
	call checkItemDropAvailable
	jp z,interactionDelete
	call getFreePartSlot
	ret nz
	ld (hl),PART_ITEM_DROP
	inc l
	call @getDrop
	ld (hl),a
	call objectCopyPosition
	jp interactionDelete

; @param[out]	a	ITEM_DROP_BOMBS ou ITEM_DROP_EMBER_SEEDS
@getDrop:
	ld e,Interaction.subid
	ld a,(de)
	sub $2b-ITEM_DROP_BOMBS
	ret

;;
pattern:
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	jp nz,interactionDelete
	; (un bloc en train de glisser : attendre)
	ld a,(w1ReservedInteraction1.enabled)
	or a
	ret nz
	ld e,Interaction.xh
	ld a,(de)
	ld hl,@patterns
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld b,>wRoomLayout
-
	ldi a,(hl)
	or a
	jr z,@solved
	ld c,a
	ld a,(bc)
	cp (hl)
	ret nz
	inc hl
	jr -

@solved:
	ld e,Interaction.yh
	ld a,(de)
	ld c,a
	ld a,TILEINDEX_CHEST
	call setTile
	ret z
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_PUFF
	ld l,Interaction.yh
	call setShortPosition_paramC
+
	ld a,SND_SOLVEPUZZLE
	call playSound
	jp interactionDelete

; case, brique attendue... (0 = fin)
@patterns:
	.dw @reflection

; $00 : le Récif Murmurant (5:3a), le reflet : à droite de l'eau, les trois statues de couleur comme à
; gauche (l'eau, colonne 7, est le miroir : la colonne c devient 14 - c)
@reflection:
	.db $3b, TILEINDEX_RED_PUSHABLE_BLOCK
	.db $6c, TILEINDEX_YELLOW_PUSHABLE_BLOCK
	.db $5a, TILEINDEX_BLUE_PUSHABLE_BLOCK
	.db $00
