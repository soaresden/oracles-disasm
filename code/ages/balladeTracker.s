; ==================================================================================================
; BALLADE: les nombres de l'écran de la progression (MENU_BALLADE_PROGRESS, cutscenes/generique.s :
; la 4e page du menu).
; - les couplets (les essences, 7, + le 8e, chanté à Zelda à la fin : GLOBALFLAG_BALLADE_FIN) ;
; - les cœurs (12 au plus : 3 + 6 réceptacles + 12 quarts) et les quarts trouvés, sur les 12 du jeu
;   (progressTrackerHearts) ;
; - les objets (@items, 15, et 3 améliorations : la Cape, la Master Sword, le Bracelet des Âmes) ;
; - les anneaux (les 5 de la Ballade) ;
; - les coffres (balladeTrackerChests.s, tools/make_tracker.py : le drapeau $20 de leur salle, ou
;   wBalladeChestsSeen : ouvert avant de refaire son donjon).
; - la chanson que Marine chante au Palais Givré (GLOBALFLAG_BALLADE_CHANTE, code/ages/balladeChante.s).
; Le pour cent : 20 points par sorte, au prorata (la chanson compte avec les couplets, sur 9 ; les cœurs : les quarts gagnés depuis les 3 du
; départ, sur 36 : 6 réceptacles et 12 quarts). Une salle de boss doit
; porter le mot « boss » dans son plan : sinon il revient après la fin et redonne son réceptacle.
; var30-37 : couplets, cœurs, quarts, objets, anneaux, coffres, chanson, pour cent.
; ==================================================================================================
.include "code/ages/balladeTrackerChests.s"


;;
; @param[out]	wTmpcbb3	Les huit nombres (dans le menu, les objets du jeu attendent : on compte dans les
;				var30-37 du dernier, qu'on remet en place)
count:
	push de
	ld a,$01
	ld ($ff00+R_SVBK),a
	ld d,LAST_INTERACTION_INDEX
	call @swap
	call @count
	call @swap
	pop de
	ret

@swap:
	ld e,Interaction.var30
	ld hl,wTmpcbb3
	ld b,$08
-
	ld a,(de)
	ld c,(hl)
	ldi (hl),a
	ld a,c
	ld (de),a
	inc e
	dec b
	jr nz,-
	ret

@count:
	; Les couplets
	ld a,(wEssencesObtained)
	ld c,$00
	ld b,$08
-
	rrca
	jr nc,+
	inc c
+
	dec b
	jr nz,-
	; Le 8e couplet n'est pas une essence : Marine le chante à Zelda, à la fin
	ld a,GLOBALFLAG_BALLADE_FIN
	push bc
	call checkGlobalFlag
	pop bc
	jr z,+
	ld a,c
	cp $08
	jr nc,+
	inc c
+
	ld e,Interaction.var30
	ld a,c
	ld (de),a
	; Les cœurs
	ld a,(wLinkMaxHealth)
	srl a
	srl a
	inc e
	ld (de),a
	; Les quarts trouvés
	ld hl,progressTrackerHearts
	ld c,$00
	ld b,BALLADE_TRACKER_HEARTS
-
	ldi a,(hl)
	ld e,a
	ldi a,(hl)
	push hl
	ld h,a
	ld l,e
	ld a,(hl)
	pop hl
	and (hl)
	inc hl
	jr z,+
	inc c
+
	dec b
	jr nz,-
	ld e,Interaction.var32
	ld a,c
	ld (de),a
	; Les objets
	ld hl,@items
	ld c,$00
-
	ldi a,(hl)
	or a
	jr z,+
	push hl
	push bc
	call checkTreasureObtained
	pop bc
	pop hl
	jr nc,-
	inc c
	jr -
+
	ld a,(wFeatherLevel)
	cp $02
	jr c,+
	inc c
+
	ld a,(wSwordLevel)
	cp $03
	jr c,+
	inc c
+
	ld a,(wBalladeSoulState)
	bit 1,a
	jr z,+
	inc c
+
	ld e,Interaction.var33
	ld a,c
	ld (de),a
	; Les anneaux
	ld hl,@rings
	ld c,$00
	ld b,$05
-
	ldi a,(hl)
	push hl
	push bc
	ld hl,wRingsObtained
	call checkFlag
	pop bc
	pop hl
	jr z,+
	inc c
+
	dec b
	jr nz,-
	ld e,Interaction.var34
	ld a,c
	ld (de),a
	; Les coffres
	ld hl,progressTrackerChests
	ld c,$00
	ld b,BALLADE_TRACKER_CHESTS
-
	push bc
	ldi a,(hl)
	ld b,(hl)
	inc hl
	push hl
	call getRoomFlags
	pop hl
	pop bc
	and $20
	jr nz,++
	; déjà ouvert une fois, dans un donjon refait depuis
	push hl
	ld a,BALLADE_TRACKER_CHESTS
	sub b
	ld hl,wBalladeChestsSeen
	call checkFlag
	pop hl
	jr nz,+
++
	inc c
+
	dec b
	jr nz,-
	ld e,Interaction.var35
	ld a,c
	ld (de),a
	; La chanson du Palais Givré
	ld a,GLOBALFLAG_BALLADE_CHANTE
	call checkGlobalFlag
	ld a,$00
	jr z,+
	inc a
+
	ld e,Interaction.var36
	ld (de),a

	; Le pour cent (20 points par sorte, au prorata ; la chanson, avec les couplets)
	ld b,a
	ld e,Interaction.var30
	ld a,(de)
	add b
	ld b,a
	ld c,9
	call @points
	ld e,Interaction.var37
	ld (de),a
	ld a,(wLinkMaxHealth)
	ld b,a
	ld a,(wNumHeartPieces)
	add b
	sub 12
	jr nc,+
	xor a
+
	ld b,a
	ld c,24+BALLADE_TRACKER_HEARTS
	call @points
	call @addPoints
	ld e,Interaction.var33
	ld a,(de)
	ld b,a
	ld c,18
	call @points
	call @addPoints
	ld e,Interaction.var34
	ld a,(de)
	ld b,a
	ld c,5
	call @points
	call @addPoints
	ld e,Interaction.var35
	ld a,(de)
	ld b,a
	ld c,BALLADE_TRACKER_CHESTS
	call @points
	jp @addPoints

; a = b * 20 / c (arrondi en dessous)
@points:
	push de
	ld h,$00
	ld l,b
	add hl,hl
	add hl,hl
	ld d,h
	ld e,l
	add hl,hl
	add hl,hl
	add hl,de
	ld b,$00
	ld e,c
	ld d,$00
	xor a
-
	ld a,l
	sub e
	ld l,a
	ld a,h
	sbc d
	ld h,a
	jr c,+
	inc b
	jr -
+
	ld a,b
	pop de
	ret

@addPoints:
	ld e,Interaction.var37
	ld h,a
	ld a,(de)
	add h
	ld (de),a
	ret

; Les objets : la Lanterne, l'épée, le Boomerang, les bombes, les Palmes, les Écailles de Sirène,
; la Canne, le Bracelet, le Grappin-Écho, la Pelle, la Plume, la Clochette d'Aube, le Lance-Graines,
; la sacoche, la boîte à anneaux (plus le Carnet des Rêves)
@items:
	.db TREASURE_HARP, TREASURE_SWORD, TREASURE_BOOMERANG, TREASURE_BOMBS, TREASURE_FLIPPERS
	.db TREASURE_MERMAID_SUIT, TREASURE_CANE_OF_SOMARIA, TREASURE_BRACELET, TREASURE_SWITCH_HOOK
	.db TREASURE_SHOVEL, TREASURE_FEATHER, TREASURE_FLUTE, TREASURE_SHOOTER, TREASURE_SEED_SATCHEL
	.db TREASURE_RING_BOX, $00

; Les anneaux de la Ballade
@rings:
	.db POWER_RING_L1, ARMOR_RING_L1, CHARGE_RING, BALLADE_CAMELEON_RING, BALLADE_EASTER_RING

;;
; Avant de refaire un donjon de zéro (balladeRefaire.s), noter les coffres ouverts : ils comptent toujours
; (wBalladeChestsSeen, un bit chacun ; 0 : ouvert)
remember:
	ld hl,progressTrackerChests
	ld c,$00
@next:
	push bc
	ldi a,(hl)
	ld b,(hl)
	inc hl
	push hl
	call getRoomFlags
	pop hl
	pop bc
	and $20
	jr z,+
	push hl
	ld a,c
	ld hl,wBalladeChestsSeen
	call unsetFlag
	pop hl
+
	inc c
	ld a,c
	cp BALLADE_TRACKER_CHESTS
	jr c,@next
	ret
