; ==================================================================================================
; BALLADE: l'énigme du Palais Givré dans le Songe (0:b2 ; INTERAC_BALLADE_CREUSE $08). Trois gestes, dans l'ordre que
; donne le roi (0:d2) : la terre (creuser au pied du buisson de gauche), la glace (le cristal sur son îlot, d'une
; graine en biais), le feu (brûler le buisson de droite). Dans le désordre : le cristal s'éteint, le buisson repousse.
; Ce qui est fait le reste d'un rêve à l'autre (le noctambule réveille Link au bout de 7 secondes) : drapeaux de 0:b2.
; À la fin, la porte du Réel dégèle : drapeau $80 de 1:b2 (balladeObjects.frozenGate).
;
; var30 : les gestes déjà salués ; counter1 : avant d'effacer une erreur
; ==================================================================================================
.define CRISTAL_FLAG_DUG	$01
.define CRISTAL_BIT_LIT		6	; mis par PART_SWITCH, qui dessine la brique allumée et s'en va
.define CRISTAL_DIG_POS		$31
.define CRISTAL_POS		$54
.define CRISTAL_BUSH_POS	$29
.define CRISTAL_BUSH		$ce
.define CRISTAL_DUG		$1c

main:
	ld a,(wGroup1RoomFlags+$b2)
	bit 7,a
	jp nz,interactionDelete
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run

	; Ce qui a été fait dans un rêve d'avant
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	and $01
	ret z
	call interactionIncState
	call getThisRoomFlags
	ld b,a
	bit 0,b
	ret z
	push bc
	ld c,CRISTAL_DIG_POS
	ld a,CRISTAL_DUG
	call setTile
	pop bc
	ld a,$01
	bit CRISTAL_BIT_LIT,b
	jr z,+
	ld c,CRISTAL_POS
	ld a,TILEINDEX_OVERWORLD_SWITCH_ON
	call setTile
	ld a,$02
+
	ld e,Interaction.var30
	ld (de),a
	ret

@run:
	ld h,d
	ld l,Interaction.counter1
	ld a,(hl)
	or a
	jr z,@look
	dec (hl)
	ret nz
	jr @undo

@look:
	call getThisRoomFlags
	ld b,a
	bit 0,b
	jr nz,@dug
	ld a,(wRoomLayout+CRISTAL_DIG_POS)
	cp CRISTAL_DUG
	jr nz,@notYet
	set 0,(hl)
	jr @praise

	; Rien encore : ni le cristal ni le feu
@notYet:
	bit CRISTAL_BIT_LIT,b
	jr nz,@wrong
	jr @noFire

@dug:
	bit CRISTAL_BIT_LIT,b
	jr z,@noFire
	ld e,Interaction.var30
	ld a,(de)
	cp $02
	jr nz,@praise

	; Il ne manque que le feu
	ld a,(wRoomLayout+CRISTAL_BUSH_POS)
	cp CRISTAL_BUSH
	ret z
	ld hl,wGroup1RoomFlags+$b2
	set 7,(hl)
	ld a,SND_SOLVEPUZZLE
	call playSound
	ld bc,TX_5acc
	call showText
	jp interactionDelete

@noFire:
	ld a,(wRoomLayout+CRISTAL_BUSH_POS)
	cp CRISTAL_BUSH
	ret z
@wrong:
	ld h,d
	ld l,Interaction.counter1
	ld (hl),40
	ld a,SND_ERROR
	jp playSound

@praise:
	ld h,d
	ld l,Interaction.var30
	inc (hl)
	ld a,SND_SOLVEPUZZLE_2
	jp playSound

	; L'erreur s'efface : le buisson repousse, le cristal s'éteint s'il est allumé trop tôt
@undo:
	ld a,(wRoomLayout+CRISTAL_BUSH_POS)
	cp CRISTAL_BUSH
	ld c,CRISTAL_BUSH_POS
	ld a,CRISTAL_BUSH
	call nz,setTile
	call getThisRoomFlags
	bit 0,(hl)
	ret nz
	bit CRISTAL_BIT_LIT,(hl)
	ret z
	res CRISTAL_BIT_LIT,(hl)
	ld c,CRISTAL_POS
	ld a,TILEINDEX_OVERWORLD_SWITCH_OFF
	call setTile
	call getFreePartSlot
	ret nz
	ld (hl),PART_SWITCH
	inc l
	ld (hl),$40
	ld l,Part.yh
	ld (hl),(CRISTAL_POS&$f0)+$08
	ld l,Part.xh
	ld (hl),((CRISTAL_POS&$0f)<<4)+$08
	ret
