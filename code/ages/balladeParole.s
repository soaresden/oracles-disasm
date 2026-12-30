; ==================================================================================================
; BALLADE: ce que dit Marine en plus de l'histoire.
; - joke : Select gardé enfoncé, sa vanne au hasard (balladeObjects.marineChat ; l'indice du chapitre suit) ; humaine,
;   après la fin, elle a les siennes. Dans un donjon, devant des torches éteintes : la Lanterne les allume sans graine ;
; - alone : humaine, quand elle suit Link, elle parle toute seule de temps en temps, au calme ; et quand il ne lui reste
;   que deux cœurs. Les pages tournent et la bulle se ferme toutes seules (duringText) ;
; - wink : A devant un meuble de sa maison ; de loin, elle entend Link fouiller sa chambre.
; ==================================================================================================
.define PAROLE_FIRST	40	; (une unité : 64 images, une seconde) avant sa première phrase
.define PAROLE_BETWEEN	60	; entre deux phrases, plus 0 à 63
.define PAROLE_AGAIN	2	; pas au calme : on réessaie
.define PAROLE_PAGE	50	; le temps de lire une page (images)
.define PAROLE_LOW	$08	; deux cœurs (en quarts)
.define PAROLE_FINE	$10

;;
; @param	d	L'objet (INTERAC_BALLADE_OBJECT $5e) : son state est déjà celui de l'indice (1)
joke:
	; Dans un donjon, une torche éteinte, et la Lanterne dans le sac (au Palais Givré, les torches sont trop loin)
	ld a,(wDungeonIndex)
	cp $07
	jr z,@vinegar
	cp $10
	jr nc,@vinegar
	ld a,TREASURE_HARP
	call checkTreasureObtained
	jr nc,@vinegar
	ld a,TILEINDEX_UNLIT_TORCH
	call findTileInRoom
	jr nz,@vinegar
	; (pas d'indice du chapitre après)
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	ld bc,TX_5a52
	jp showText

@vinegar:
	; Une fois sur deux, tant que l'épée est rouillée et que Brasia a encore son vinaigre
	; (le bit 7 du hasard : le bit 0 ne change pas à chaque tirage)
	call getRandomNumber
	rlca
	jr c,@random
	ld a,(wSwordLevel)
	dec a
	jr nz,@random
	ld a,TREASURE_BRACELET
	call checkTreasureObtained
	jr nc,@random
	ld a,TREASURE_10
	call checkTreasureObtained
	ld bc,TX_5ccf
	jp nc,showText

@random:
	call isHuman
	ld hl,@gull
	ld b,10
	jr z,+
	ld hl,@human
	ld b,11
+
	call randomBelow
	rst_addAToHl
	ld c,(hl)
	ld b,>TX_5b00
	jp showText

@gull:
	.db <TX_5beb, <TX_5bec, <TX_5bed, <TX_5bee, <TX_5bef, <TX_5bf0, <TX_5bf1, <TX_5bf2, <TX_5bf3, <TX_5bf4
@human:
	.db <TX_5b0a, <TX_5b0b, <TX_5b0c, <TX_5b0d, <TX_5b0e, <TX_5b0f, <TX_5bed, <TX_5bee, <TX_5bf0, <TX_5bf2, <TX_5bf4

; @param[out]	zflag	nz : le jeu est fini, Marine est humaine
isHuman:
	ld a,GLOBALFLAG_BALLADE_FIN
	jp checkGlobalFlag

; @param	b	Combien de choix
; @param[out]	a	Un nombre au hasard, de 0 à b - 1 (garde hl)
randomBelow:
	push hl
	call getRandomNumber
	pop hl
	and $7f
-
	cp b
	ret c
	sub b
	jr -

;;
; Appelé à chaque image par Marine, quand elle suit Link (balladeFin.follower)
alone:
	ld a,(wBalladeTalkLast)
	res 6,a
	ld (wBalladeTalkLast),a
	ld a,(wFrameCounter)
	and $3f
	ret nz
	ld hl,wBalladeTalkTimer
	; ses cœurs d'abord : une fois, jusqu'à ce qu'il aille mieux (bit 7 de wBalladeTalkLast)
	ld a,(wLinkHealth)
	cp PAROLE_FINE
	jr c,+
	ld a,(wBalladeTalkLast)
	res 7,a
	ld (wBalladeTalkLast),a
	jr @timer
+
	cp PAROLE_LOW+1
	jr nc,@timer
	ld a,(wBalladeTalkLast)
	rlca
	jr c,@timer
	push hl
	call calm
	call z,place
	pop hl
	jr nz,@timer
	ld a,(wBalladeTalkLast)
	set 7,a
	ld (wBalladeTalkLast),a
	call @restart
	ld bc,TX_5b18
	jr @say

@timer:
	ld a,(hl)
	or a
	jr nz,+
	ld (hl),PAROLE_FIRST
	ret
+
	dec (hl)
	ret nz
	ld (hl),PAROLE_AGAIN
	push hl
	call quiet
	pop hl
	ret nz
	call @restart

	; Une phrase au hasard, jamais deux fois la même de suite
	ld hl,@outside
	ld b,8
	ld a,(wActiveGroup)
	cp $02
	jr c,+
	ld hl,@dungeon
	ld b,4
+
	ld a,(wBalladeTalkLast)
	and $3f
	ld c,a
-
	call randomBelow
	cp c
	jr z,-
	ld c,a
	ld a,(wBalladeTalkLast)
	and $80
	or c
	ld (wBalladeTalkLast),a
	ld a,c
	rst_addDoubleIndex
	ldi a,(hl)
	ld b,(hl)
	ld c,a

; La bulle ne cache pas Link : en haut quand il est en bas ; ses pages tournent toutes seules (duringText)
@say:
	ld a,(wBalladeTalkLast)
	set 6,a
	ld (wBalladeTalkLast),a
	xor a
	ld (wBalladeTalkPage),a
	ldh a,(<hCameraY)
	ld e,a
	ld a,(w1Link.yh)
	sub e
	cp $50
	ld a,$02
	jr c,+
	xor a
+
	ld (wTextboxPosition),a
	ld a,TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a
	jp showText

@restart:
	push hl
	call getRandomNumber
	pop hl
	and $3f
	add PAROLE_BETWEEN
	ld (hl),a
	ret

@outside:
	.dw TX_5b4b, TX_5b4c, TX_5b4d, TX_5b7e, TX_5b7f, TX_5c71, TX_5cc0, TX_5cc1
@dungeon:
	.dw TX_5cc2, TX_5cc3, TX_5cc4, TX_5cc5

;;
; Appelé à chaque image d'une bulle (code/textbox.s updateTextbox, par balladeChante.duringText). Quand elle parle toute seule
; (bit 6 de wBalladeTalkLast), une page pleine n'attend pas de bouton : au bout de PAROLE_PAGE images, A est pressé pour Link
duringText:
	ld a,(wBalladeTalkLast)
	bit 6,a
	ret z
	ld a,:w7TextDisplayState
	ld ($ff00+R_SVBK),a
	ld hl,wBalladeTalkPage
	ld a,(w7TextDisplayState)
	cp $05
	jr z,+
	ld (hl),$00
	ret
+
	inc (hl)
	ld a,(hl)
	cp PAROLE_PAGE
	ret c
	ld (hl),$00
	ld hl,wKeysJustPressed
	set BTN_BIT_A,(hl)
	ret

;;
; Dehors, ou dans un vrai donjon (pas la Fosse), et pas pendant un jeu du forain
; @param[out]	zflag	z : oui
place:
	ld a,(wBalladeLoadout)
	or a
	ret nz
	ld a,(wActiveGroup)
	cp $02
	jr c,@yes
	ld a,(wDungeonIndex)
	or a
	jr z,@no
	cp $0b
	ret z
	cp $09
	jr c,@yes
	or a
	ret
@yes:
	xor a
	ret
@no:
	inc a
	ret

;;
; Le bon moment pour bavarder : au calme, pas d'ennemi, pas dans l'eau, pas en vue de côté ; et pas quand elle chante, ni au
; Palais Givré, où elle pense à sa chanson
; @param	d	Marine
; @param[out]	zflag	z : oui
quiet:
	call calm
	ret nz
	call place
	ret nz
	ld a,(wNumEnemies)
	ld b,a
	ld a,(wLinkSwimmingState)
	or b
	ld hl,wLinkGrabState
	or (hl)
	ld hl,wBalladeChanteVoice
	or (hl)
	ret nz
	ld a,(wTilesetFlags)
	and TILESETFLAG_SIDESCROLL
	ret nz
	; (elle chante la Ballade : var36, balladeFin.startSinging)
	ld e,Interaction.var36
	ld a,(de)
	or a
	ret nz
	ld a,(wDungeonIndex)
	cp $07
	jr z,@no
	xor a
	ret
@no:
	or a
	ret

; @param[out]	zflag	z : ni fondu, ni défilement, ni texte, ni menu, ni scène ; Link a les pieds par terre
calm:
	ld a,(wPaletteThread_mode)
	ld b,a
	ld a,(wScrollMode)
	cpl
	and $01
	or b
	ld hl,wTextIsActive
	or (hl)
	ld hl,wDisabledObjects
	or (hl)
	ld hl,wMenuDisabled
	or (hl)
	ld hl,wOpenedMenuType
	or (hl)
	ld hl,wLinkInAir
	or (hl)
	ld hl,w1Link.zh
	or (hl)
	ret

; ==================================================================================================
; Les clins d'œil des maisons de l'île de Marine (INTERAC_BALLADE_OBJECT) : A devant un meuble.
; Chez elle (3:2a) : $59 la commode (sa robe de Cocolint), $5b la caisse (les coquillages secrets), $5c la table (l'œuf, la
; Ballade du Poisson-Rêve), $53 son lit, $2e une peluche ; après le texte du meuble, elle râle, de loin, ou dans la pièce si
; elle est là : une phrase après l'autre (var30 de la commode dit laquelle).
; Chez Tarkin (3:2b) : $5a la jarre (le champignon qui l'a changé en raton laveur).
; ==================================================================================================
wink:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @voice

@init:
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$08
	inc l
	ld (hl),$08
	ld e,Interaction.pressedAButton
	jp objectAddToAButtonSensitiveObjectList

@idle:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	ld e,Interaction.subid
	ld a,(de)
	cp $5a
	call nz,interactionIncState
	ld e,Interaction.subid
	ld a,(de)
	ld b,a
	ld hl,@texts
-
	ldi a,(hl)
	cp b
	jr z,+
	inc hl
	inc hl
	jr -
+
	ldi a,(hl)
	ld b,(hl)
	ld c,a
	jp showText

@texts:
	.db $59
	.dw TX_5be7
	.db $5a
	.dw TX_5be8
	.db $5b
	.dw TX_5be9
	.db $5c
	.dw TX_5bea
	.db $53
	.dw TX_5cc6
	.db $2e
	.dw TX_5cc7

; Le texte du meuble refermé, elle râle
@voice:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	; où elle en est
	ld bc,(INTERAC_BALLADE_OBJECT<<8)|$59
	call @find
	ret nz
	ld l,Interaction.var30
	ld a,(hl)
	inc (hl)
	cp 5
	jr c,+
	ld (hl),$03
	ld a,$02
+
	push af
	ld bc,(INTERAC_BALLADE_CREUSE<<8)|$19
	call @find
	ld b,>TX_5cb9
	jr z,@here
	pop af
	add <TX_5cb9
	ld c,a
	jp showText
; elle est dans la pièce
@here:
	pop af
	ld c,<TX_5cbe
	or a
	jp z,showText
	and $03
	add <TX_5cb9
	ld c,a
	jp showText

; @param	bc	Un objet, son sous-type
; @param[out]	h	Le premier de cette salle
; @param[out]	zflag	z : trouvé
@find:
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ldi a,(hl)
	or a
	jr z,+
	ldi a,(hl)
	cp b
	jr nz,+
	ld a,(hl)
	cp c
	ret z
+
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	or a
	ret
