; ==================================================================================================
; BALLADE: le sol de l'Ombre de Marine (4:54 ; le Swoop : object_code/ages/enemies/swoop.s)
; Un trou ordinaire ($f3 : Link revient à l'entrée ; le $48 d'Ages ferait tomber à l'étage du dessous, et il n'y en a pas).
; ==================================================================================================
.define OMBRE_HOLE $f3
.define OMBRE_FLOOR $a0

;;
; Il s'écrase : la case sous lui devient un trou
; @param	d	L'ennemi
breakFloor:
	ld bc,$0500
	call objectGetRelativeTile
	ld c,l
	ld h,>wRoomCollisions
	ld a,(hl)
	cp $0f
	ret z

	; Jamais dans les deux colonnes de l'entrée : c'est là que Link revient
	ld a,c
	and $0f
	cp $03
	ret c

	ld h,>wRoomLayout
	ld a,(hl)
	cp OMBRE_HOLE
	ret z

	ld a,OMBRE_HOLE
	call setTile
	ld b,INTERAC_ROCKDEBRIS
	jp objectCreateInteractionWithSubid00

;;
; Il est vaincu : un trou se rebouche (appelée à chaque image ; l'essence attend au milieu de la salle)
fillHole:
	ld hl,wRoomLayout
	ld b,LARGE_ROOM_HEIGHT<<4
-
	ld a,(hl)
	cp OMBRE_HOLE
	jr z,+
	inc l
	dec b
	jr nz,-
	ret
+
	ld c,l
	ld a,OMBRE_FLOOR
	jp setTile
