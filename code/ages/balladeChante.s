; ==================================================================================================
; BALLADE: Marine s'emballe dans le Palais Givré. Au refrain (music/palais.txt), elle chante sur les notes de la mélodie, et
; des bulles écrivent des bouts de phrases au même moment (TX_5cd4, TX_5cd9, TX_5cda : @phrases) ; après le refrain, elle
; s'excuse (TX_5cd5). Les bulles se ferment toutes seules (\wait).
; Une fois par visite (wBalladeChante, remis à 0 hors du donjon). Quand Link revient dans le palais fini
; (GLOBALFLAG_BALLADE_CHANTE et la 7e essence ; avant, il ne fait que reprendre sa partie : elle se tait), elle
; demande d'abord à l'entrée (TX_5cd6) : « oui », la musique passe au refrain et elle chante la mélodie de la chanson
; entière, jusqu'au refrain suivant ; « non », elle se tait.
; Sa voix : en mouette, dans la tunique (MUS_BALLADE_PALAIS_MOUETTE) ; après la fin, humaine, si elle suit Link (voice) ;
; humaine, elle se met aussi à chanter quand Link ne fait rien, jusqu'à la fin du refrain suivant (hum).
; Elle suit les notes (mood) : la bouche s'ouvre à chacune ; quand la mélodie se tait, elle s'arrête ; au refrain, elle saute à
; chaque temps et tourne sur elle-même aux longues notes (pose, hop) ; en mouette, c'est Link qui saute, pendant les bulles.
; Où en est la musique : l'adresse que lit le canal de la mélodie, comparée aux [repere] de la partition.
;
; Appelé à chaque image (balladeMarine.kissCheck), sauf pendant un texte (duringText)
; ==================================================================================================
.define CHANTE_MUSIC	$16
.define CHANTE_REST	$05	; images de silence qui restent dans la mélodie quand la bulle s'ouvre (et au début du chant)
.define CHANTE_ENTRANCE	$55	; 4:55, l'entrée
.define CHANTE_WAIT	60	; images de calme avant sa question
.define CHANTE_SINGING	$ff	; (wBalladeChanteWait) la bulle de la chanson est là
.define CHANTE_VIB	$32	; sa voix humaine : le vibrato, le volume (tools/make_music.py, CHANT_VOIX)
.define CHANTE_VOL	$0a
.define CHANTE_BEAT	26	; un temps : deux croches (music/palais.txt, tempo)
.define CHANTE_LONG	60	; images d'une longue note
.define CHANTE_SPIN	40	; elle tourne, puis il lui reste ça à tenir

update:
	ld a,(wDungeonIndex)
	cp $07
	jr z,+
	xor a
	ld (wBalladeChante),a
	ld (wBalladeChanteWait),a
	ld (wBalladeChanteVoice),a
	ld (wBalladeChanteMood),a
	ret
+
	call voice
	call mood
	ld a,(wTextIsActive)
	or a
	ret nz
	ld hl,wBalladeChanteWait
	ld a,(hl)
	inc a
	jr nz,+
	; (la bulle vient de se fermer : Link, porté par la mouette, retombe)
	ld (hl),a
	ld (w1Link.zh),a
+
	ld a,(wBalladeChante)
	cp $02
	ret z
	cp $05
	ret z
	cp $03
	jp z,@answer
	; Elle est avec Link : dans la tunique, ou derrière lui après la fin
	call isHuman
	jr z,+
	ld a,(wBalladeMarineFollow)
	or a
	ret z
+
	ld a,(wBalladeChante)
	or a
	jr nz,@listen
	ld a,GLOBALFLAG_BALLADE_CHANTE
	call checkGlobalFlag
	jp nz,@ask

@listen:
	call melody
	ret nz
	ld a,(wBalladeChante)
	dec a
	jr z,@again
	ld de,musBalladePalaisMouetteRepereChant
	call compareHlToDe
	jr z,+
	ld de,musBalladePalaisRepereChant
	call compareHlToDe
	ret nz
+
	call @onTime
	ret nz
	ld a,GLOBALFLAG_BALLADE_CHANTE
	call setGlobalFlag
	ld bc,TX_5cd4
	ld a,(wBalladeChante)
	or a
	jr z,@first
	; Avec la permission : la chanson entière. En mouette, c'est déjà la musique qui chante
	ld a,$02
	ld (wBalladeChante),a
	call isHuman
	jr z,@bubble
	ld hl,wBalladeChanteVoice
	set 0,(hl)
	push bc
	call voice
	pop bc
	jr @bubble
@first:
	; Toute seule : elle s'emballe jusqu'à la fin du refrain
	inc a
	ld (wBalladeChante),a
	call isHuman
	ld a,SND_BALLADE_CHANTE
	jr z,@gull
	ld hl,wBalladeChanteVoice
	set 7,(hl)
	push bc
	call voice
	pop bc
	jr @bubble
@gull:
	push bc
	call playSound
	pop bc
@bubble:
	ld a,CHANTE_SINGING
	ld (wBalladeChanteWait),a
	; La bulle ne cache pas celui qui chante
	push bc
	call singer
	pop bc
	jr nz,+
	ld l,Object.yh
	ldh a,(<hCameraY)
	ld e,a
	ld a,(hl)
	sub e
	cp $50
	ld a,$02
	jr c,++
	xor a
++
	ld (wTextboxPosition),a
	ld a,TEXTBOXFLAG_DONTCHECKPOSITION
	ld (wTextboxFlags),a
+
	jp showText

; La première fois, la suite du refrain : deux autres bouts de phrases, puis ses excuses
@again:
	ld de,musBalladePalaisRepereDecide
	call compareHlToDe
	jr nz,+
	call @onTime
	ret nz
	ld bc,TX_5cd9
	call isHuman
	ld a,SND_BALLADE_CHANTE2
	jr z,@gull
	jr @bubble
+
	ld de,musBalladePalaisRepereVoila
	call compareHlToDe
	jr nz,+
	call @onTime
	ret nz
	ld bc,TX_5cda
	jr @bubble
+
	ld de,musBalladePalaisRepereChant
	call compareHlToDe
	; (la musique est repartie du début : trop tard pour s'excuser)
	jr c,@done
	ld de,musBalladePalaisRepereExcuse
	call compareHlToDe
	ret c
	call calm
	ret nz
	ld bc,TX_5cd5
	call showText
@done:
	ld a,$02
	ld (wBalladeChante),a
	ret

; @param	c	Les images de silence avant la note du repère
; @param[out]	zflag	z : c'est le moment d'ouvrir la bulle (à la fin du silence : sinon, au prochain refrain)
@onTime:
	ld a,c
	cp CHANTE_REST+1
	jp c,calm
	or h
	ret

; À l'entrée du palais fini, une fois tout calme : la question
@ask:
	ld a,(wEssencesObtained)
	bit 6,a
	ret z
	ld a,(wActiveRoom)
	cp CHANTE_ENTRANCE
	ret nz
	ld hl,wBalladeChanteWait
	push hl
	call calm
	pop hl
	jr z,+
	ld (hl),$00
	ret
+
	inc (hl)
	ld a,(hl)
	cp CHANTE_WAIT
	ret c
	ld a,$03
	ld (wBalladeChante),a
	ld bc,TX_5cd6
	jp showText

@answer:
	ld a,(wSelectedTextOption)
	or a
	jr nz,@no
	; Oui : la musique passe au refrain (wActiveMusic ne change pas : c'est le même morceau)
	ld a,$04
	ld (wBalladeChante),a
	call isHuman
	ld a,MUS_BALLADE_PALAIS_MOUETTE
	jr z,+
	ld a,MUS_BALLADE_PALAIS_REFRAIN
+
	jp playSound
@no:
	ld a,$05
	ld (wBalladeChante),a
	ld bc,TX_5cd7
	jp showText

;;
; Où en est la mélodie du palais (canal 1 ; le son tourne sous interruption)
; @param[out]	hl	Sa prochaine donnée
; @param[out]	c	Les images qui restent à sa note, ou à son silence
; @param[out]	zflag	z : c'est bien elle qu'on entend
melody:
	ld a,(wActiveMusic)
	cp CHANTE_MUSIC
	ret nz
	di
	ldh a,(<hSoundChannelAddresses+2)
	ld l,a
	ldh a,(<hSoundChannelAddresses+3)
	ld h,a
	ld a,(wChannelWaitCounters+1)
	ld c,a
	ei
	ldh a,(<hSoundChannelBanks+1)
	cp :musBalladePalaisRepereChant
	ret

;;
; Marine humaine chante la mélodie : le canal garde ses notes et prend sa voix (wBalladeChanteVoice). Quand la partition
; change le vibrato ou le volume, on retient les siens pour les rendre.
voice:
	ld a,(wBalladeChanteVoice)
	or a
	ret z
	ld b,a
	call melody
	ret nz
	; La chanson entière : du refrain à la fin, puis du début jusqu'au refrain suivant
	bit 0,b
	jr z,+
	ld de,musBalladePalaisRepereChant
	call compareHlToDe
	jr nc,@set
	ld a,b
	xor $03
	ld (wBalladeChanteVoice),a
	jr @set
+
	bit 1,b
	jr z,+
	ld de,musBalladePalaisChannel1Depart
	call compareHlToDe
	jr c,@set
	ld hl,wBalladeChanteVoice
	res 1,(hl)
	jr @restore
+
	; Jusqu'à la fin du refrain, celui-ci ou le prochain
	call inChorus
	ld hl,wBalladeChanteVoice
	jr nc,+
	set 6,(hl)
	jr @set
+
	bit 6,(hl)
	jr z,@set
	ld (hl),$00
	jr @restore
@set:
	ld hl,wChannelVibratos+1
	ld a,(hl)
	cp CHANTE_VIB
	jr z,+
	ld (wBalladeChanteVib),a
	ld (hl),CHANTE_VIB
+
	ld hl,wChannelVolumes+1
	ld a,(hl)
	cp CHANTE_VOL
	ret z
	ld (wBalladeChanteVol),a
	ld (hl),CHANTE_VOL
	ret

; @param	hl	wBalladeChanteVoice : à 0, l'instrument revient
@restore:
	ld a,(hl)
	or a
	ret nz
	call melody
	ret nz
	ld hl,wChannelVibratos+1
	ld a,(hl)
	cp CHANTE_VIB
	jr nz,+
	ld a,(wBalladeChanteVib)
	ld (hl),a
+
	ld hl,wChannelVolumes+1
	ld a,(hl)
	cp CHANTE_VOL
	ret nz
	ld a,(wBalladeChanteVol)
	ld (hl),a
	ret

;;
; Link ne fait rien (balladeFin.follower) : elle chante la mélodie, là où en est la musique, jusqu'à la fin du refrain ; Link
; peut repartir. Pas avant son premier refrain, ni si on lui a refusé
hum:
	ld a,(wBalladeChante)
	cp $02
	ret nz
	ld a,(wActiveMusic)
	cp CHANTE_MUSIC
	ret nz
	ld hl,wBalladeChanteVoice
	ld a,(hl)
	or a
	ret nz
	set 7,(hl)
	ret

;;
; @param	hl	Où en est la mélodie (melody)
; @param[out]	cflag	c : c'est le refrain
inChorus:
	ld de,musBalladePalaisMouetteRepereChant
	call compareHlToDe
	jr c,+
	ld de,musBalladePalaisMouetteRepereExcuse
	jp compareHlToDe
+
	ld de,musBalladePalaisChannel1Depart
	call compareHlToDe
	ccf
	ret nc
	ld de,musBalladePalaisRepereExcuse
	jp compareHlToDe

;;
; À chaque image : ce que fait sa voix (wBalladeChanteMood), le temps de la mesure (wBalladeChanteBeat), et une note de musique
; qui s'envole à chaque temps où elle chante
mood:
	call isSinging
	jr z,+
@silent:
	xor a
	ld (wBalladeChanteMood),a
	ret
+
	call melody
	jr nz,@silent
	push hl
	call inChorus
	pop hl
	ld a,$00
	jr nc,+
	set 2,a
+
	push af
	; La dernière note lue : un silence ? Sa bouche se ferme aux dernières images de chaque note (la mouette : des notes d'une
	; image, le silence suffit)
	ld d,c
	ld b,h
	ld c,l
	callab musBalladePalaisLit
	pop hl
	ld l,h			; l = le refrain
	ld a,c
	cp $60
	jr z,@rest
	ld a,b
	cp CHANTE_LONG
	jr c,+
	set 3,l
+
	cp 9
	jr c,@open
	ld a,d
	cp 3
	jr c,@store
@open:
	set 0,l
	jr @store
@rest:
	ld a,(wBalladeChanteMood)
	and $f0
	cp $f0
	jr z,+
	add $10
+
	or l
	ld l,a
	cp $f0
	jr nc,+
@store:
	set 1,l
+
	ld a,l
	ld (wBalladeChanteMood),a

	; Le temps : les notes de la basse (canal 4) tombent dessus
	ld a,(wChannelWaitCounters+4)
-
	sub CHANTE_BEAT
	jr nc,-
	cpl
	ld e,a
	ld hl,wBalladeChanteBeat
	ld a,(hl)
	ld d,a
	and $1f
	cp e
	ld a,d
	jr z,+
	jr c,+
	add $20
	and $e0
	or e
	ld (hl),a
	jr @note
+
	and $e0
	or e
	ld (hl),a
	ret

; Un nouveau temps : une note de musique, à gauche ou à droite ; hors du refrain, une fois sur deux
@note:
	ld a,(wBalladeChanteMood)
	ld b,a
	and $f2
	cp $02
	ret nz
	bit 2,b
	jr nz,+
	bit 5,(hl)
	ret nz
+
	ld a,(hl)
	swap a
	rrca
	bit 2,b
	jr nz,+
	rrca
+
	and $01
	ld e,a
	call singer
	ret nz
	ld l,Object.yh
	ld a,(hl)
	ld l,Object.zh
	add (hl)
	sub $08
	ld b,a
	ld l,Object.xh
	ld c,(hl)
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_FLOATING_IMAGE
	inc l
	ld (hl),$01
	inc l
	ld (hl),e
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	; (même pendant une bulle)
	ld l,Interaction.enabled
	set 7,(hl)
	ret

;;
; @param[out]	zflag	z : elle chante (humaine : wBalladeChanteVoice ; en mouette : la bulle, ou la musique chantée)
isSinging:
	call isHuman
	jr z,+
	ld a,(wBalladeChanteVoice)
	or a
	jr z,@no
	xor a
	ret
+
	ld a,(wBalladeChanteWait)
	inc a
	ret z
	call melody
	ret nz
	ld de,musBalladePalaisMouetteChannel1
	call compareHlToDe
	jr c,@no
	xor a
	ret
@no:
	or $01
	ret

;;
; @param[out]	h	Celui qui chante : Marine qui suit Link (INTERAC_BALLADE_CREUSE $19 ; $3f : elle nage), ou Link, dans la
;			tunique
; @param[out]	zflag	nz : personne
singer:
	call isHuman
	ld h,LINK_OBJECT_INDEX
	jr nz,+
	xor a
	ret
+
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ldi a,(hl)
	or a
	jr z,+
	ldi a,(hl)
	cp INTERAC_BALLADE_CREUSE
	jr nz,+
	ld a,(hl)
	cp $19
	ret z
	cp $3f
	ret z
+
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	or a
	ret

;;
; Appelé à chaque image d'une bulle (code/textbox.s updateTextbox). Pendant celles de sa chanson (les boutons ne les ferment
; pas : @checkShouldExit), les objets sont figés : elle, elle bouge ; en mouette, elle fait sauter Link
duringText:
	ld a,(wBalladeChanteWait)
	inc a
	jr z,+
	jpab balladeParole.duringText
+
	inc a
	ld ($ff00+R_SVBK),a
	call voice
	call mood
	call singer
	ret nz
	ld d,h
	call isHuman
	jr z,+
	call pose
	jr hop@marine
+
	ld h,d
	ld l,<w1Link.zh
	jr hop@object

;;
; Sa hauteur : au refrain, un saut à chaque temps
; @param	d	Marine
hop:
	; (elle a les pieds par terre pour donner un coup d'épée)
	ld e,Interaction.var30
	ld a,(de)
	cp 12
	jr c,@marine
	ld e,Interaction.zh
	xor a
	ld (de),a
	ret
@marine:
	ld h,d
	ld l,Interaction.zh
; @param	hl	La hauteur d'un objet
@object:
	ld a,(wBalladeChanteMood)
	and $f6
	cp $06
	jr nz,@land
	push hl
	ld a,(wBalladeChanteBeat)
	and $1f
	ld hl,@heights
	rst_addAToHl
	ld a,(hl)
	pop hl
	ld (hl),a
	ret
@land:
	ld a,(hl)
	or a
	ret z
	inc (hl)
	ret

@heights:
	.db $00 $ff $fe $fd $fc $fb $fb $fa $fa $fa $fb $fb $fc
	.db $fd $fe $ff $00 $00 $00 $00 $00 $00 $00 $00 $00 $00

;;
; Sa pose pendant qu'elle chante
; @param	d	Marine
pose:
	ld a,(wBalladeChanteMood)
	ld b,a
	bit 1,b
	jr nz,+
	; la mélodie se tait : de face, debout
	ld bc,$0000
	jr showPose
+
	; Une longue note du refrain : elle tourne sur elle-même, 32 images
	and $0d
	cp $0d
	jr nz,+
	push bc
	call melody
	ld a,c
	pop bc
	sub CHANTE_SPIN
	jr c,+
	cp $20
	jr nc,+
	add a
	swap a
	and $0f
	add $08
	ld c,a
	jr stance
+
	; Elle se penche d'un côté, de l'autre, à chaque temps ; hors du refrain, plus doucement
	ld a,(wBalladeChanteBeat)
	swap a
	rrca
	bit 2,b
	jr z,+
	add a
+
	and $03
	add a
	ld c,a
	bit 0,b
	jr z,stance
	inc c
;;
; @param	c	0 penchée, 2 droite, 4 penchée de l'autre côté, 6 droite, + 1 la bouche ouverte ; 11 à 8 : elle tourne
stance:
	ld a,c
	ld hl,stances
	add a
	rst_addAToHl
	ldi a,(hl)
	ld b,(hl)
	ld c,a

; Montre l'image c (spr_marine_human) avec la disposition b (0, 1 : comme balladeFin.humanShow, var3e et var3f ; 2 et plus :
; @layouts)
showPose:
	ld h,d
	ld l,Interaction.var3e
	ld a,c
	add a
	add a
	ld c,(hl)
	ld (hl),a
	sub c
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ld l,Interaction.var3f
	ld a,(hl)
	cp b
	ret z
	ld (hl),b
	ld a,b
	sub $02
	jr nc,+
	; (1 : l'animation 5, l'image retournée)
	xor a
	bit 0,b
	jp z,interactionSetAnimation
	ld a,$05
	jp interactionSetAnimation
+
	ld hl,@layouts
	rst_addDoubleIndex
	ld e,Interaction.oamDataAddress
	ldi a,(hl)
	ld (de),a
	inc e
	ld a,(hl)
	ld (de),a
	ret

; Interaction.oamDataAddress (bits 14-15 : la banque, 0 pour $13) : droite, la bouche fermée ; la bouche ouverte, penchée,
; penchée de l'autre côté, droite
@layouts:
	.dw interactionOamData50205
	.dw interactionOamDataBalladeChante1
	.dw interactionOamDataBalladeChante2
	.dw interactionOamDataBalladeChante3+$4000

; (image, disposition)
stances:
	.db $04 $00, $04 $03
	.db $05 $02, $05 $05
	.db $04 $01, $04 $04
	.db $05 $02, $05 $05
	.db $02 $00, $01 $00, $02 $01, $05 $05	; (de profil à gauche, de dos, de profil à droite, de face)

;;
; Select, Marine reprend son sérieux (balladeObjects.marineChat) : l'indice du chapitre (TX_5bf5 et la suite ; après la
; fin, TX_5bfd puis TX_5b17). Tant qu'on n'a pas entendu sa chanson (elle compte dans les 100 %), le palais fini : une fois sur deux, elle en
; parle (TX_5cd8) ; après la fin, à chaque fois.
hint:
	ld a,GLOBALFLAG_BALLADE_CHANTE
	call checkGlobalFlag
	jr nz,@chapter
	call isHuman
	jr nz,@song
	ld a,(wEssencesObtained)
	bit 6,a
	jr z,@chapter
	call getRandomNumber
	rlca
	jr nc,@chapter
@song:
	ld bc,TX_5cd8
	jp showText
@chapter:
	call isHuman
	jr z,@gull
	; Après la fin : « Viens sur mon île ! », puis, une fois l'île vue, ce qui clignote sur la carte
	ld a,(wGroup1RoomFlags+$5c)
	and ROOMFLAG_VISITED
	ld bc,TX_5bfd
	jp z,showText
	ld bc,TX_5b17
	jp showText
@gull:
	ld a,(wEssencesObtained)
	call getNumSetBits
	cp $08
	jr c,+
	ld a,$07
+
	add <TX_5bf5
	ld c,a
	ld b,>TX_5bf5
	jp showText

; @param[out]	zflag	nz : le jeu est fini, Marine est humaine
isHuman:
	ld a,GLOBALFLAG_BALLADE_FIN
	jp checkGlobalFlag

; @param[out]	flags	comme « cp » : c si hl < de, z si hl = de
compareHlToDe:
	ld a,h
	cp d
	ret nz
	ld a,l
	cp e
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
