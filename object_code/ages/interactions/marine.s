; ==================================================================================================
; INTERAC_MARINE (BALLADE)
;
; Marine, changée en mouette. Tout son comportement est dans son script (scripts/ages/ballade.s) ;
; ce code se contente de l'afficher et de l'animer.
; ==================================================================================================
interactionCodee7:
	; Sous-type $06 : elle emporte une bombe (code/ages/balladeMarine.s)
	ld e,Interaction.subid
	ld a,(de)
	cp $06
	jr nz,+
	jpab balladeMarine.bombCarrier
+
	; Sous-type $07 : le Sifflet de Marine, elle rattrape Link qui tombe (code/ages/balladeMarine.s)
	cp $07
	jr nz,+
	jpab balladeMarine.catcher
+
	; Sous-type $08 : elle félicite Link quand le boss est battu (code/ages/balladeMarine.s)
	cp $08
	jr nz,+
	jpab balladeMarine.praise
+
	; Sous-type $09 : le coup de grâce sur l'Insomnis (code/ages/balladeMarine.s)
	cp $09
	jr nz,+
	jpab balladeMarine.finale
+
	; Sous-type $0a : en cage, dans la salle de Dark Link (code/ages/balladePrison.s)
	cp $0a
	jr nz,+
	jpab balladePrison.cagedMarine
+
	; Sous-type $0b : prise au piège, à l'entrée de la Tour (code/ages/balladePrison.s)
	cp $0b
	jr nz,+
	jpab balladePrison.takenMarine
+
	; Sous-type $0c : au club de plongée (code/ages/balladeBubulle.s)
	cp $0c
	jr nz,+
	jpab balladeBubulle.main
+
	; Sous-type $0d : elle emporte Link en haut de la Tour (code/ages/balladePrison.s)
	cp $0d
	jr nz,+
	jpab balladePrison.lift
+
	; Sous-type $0e : à côté de Ganon, que faisait-il ? (code/ages/balladePrison.s)
	cp $0e
	jr nz,+
	jpab balladePrison.ganonTalk
+
	; Sous-types $0f et $10 : elle se fâche, elle boude (code/ages/balladeBoude.s)
	jr c,+
	jpab balladeVinaigre.marine
+
	call checkInteractionState
	jr nz,@state1

@state0:
	ld a,$01
	ld (de),a
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit

	ld e,Interaction.subid
	ld a,(de)
	ld hl,@scripts
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	; Invisible au départ : c'est son script qui la fait apparaître
	jp interactionSetScript

@scripts:
	.dw mainScripts.marineBeachScript
	.dw mainScripts.marineWakeScript
	.dw mainScripts.marineToBeContinuedScript
	.dw mainScripts.marineBedScript
	.dw mainScripts.marineJackScript
	.dw mainScripts.marineEndingScript

@state1:
	call interactionRunScript
	jp c,interactionDelete
	; Le script a répondu « oui » : sous-type 1, se réveiller ; sous-type 3, s'endormir
	ld e,Interaction.var37
	ld a,(de)
	or a
	jp z,interactionAnimate
	ld e,Interaction.subid
	ld a,(de)
	cp $03
	jr z,@sleep
	callab balladeMarine.switchDream
	jp interactionDelete
@sleep:
	; Link se met contre l'oreiller (là où il pousse le lit), d'où qu'il ait parlé au lit
	ld hl,w1Link.yh
	ld (hl),$18
	ld l,<w1Link.xh
	ld (hl),$78
	ld l,<w1Link.direction
	ld (hl),DIR_RIGHT
	ld a,LINK_STATE_SLEEPING
	ld (wLinkForceState),a
	jp interactionDelete
