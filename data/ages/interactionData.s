; See constants/common/interactions.s.
;
; Data format:
;   b0: object gfx index (see data/objectGfxHeaders.s)
;   b1: Value for oamTileIndexBase (bits 0-6)
;   b2:
;     bits 0-3 (lower digit):  default animation index
;     bits 4-6 (higher digit): palette
;     bit 7: vram bank (should usually be 0)
;
; Or, if a pointer is supplied instead, it will point to a sequence of these
; values, each of which is for a unique subid.

interactionData:
	/* $00 */ m_InteractionData $00 $00 $80
	/* $01 */ m_InteractionData $00 $00 $80
	/* $02 */ m_InteractionData $00 $10 $80
	/* $03 */ m_InteractionData $00 $04 $90
	/* $04 */ m_InteractionData $00 $26 $a0
	/* $05 */ m_InteractionData $00 $16 $b0
	/* $06 */ m_InteractionData $00 $02 $b0
	/* $07 */ m_InteractionData $00 $10 $90
	/* $08 */ m_InteractionData $00 $10 $b0
	/* $09 */ m_InteractionData $00 $1e $90
	/* $0a */ m_InteractionData $00 $42 $b0
	/* $0b */ m_InteractionData interaction0bSubidData
	/* $0c */ m_InteractionData $00 $40 $d0
	/* $0d */ m_InteractionData $00 $16 $b0
	/* $0e */ m_InteractionData $00 $16 $b0
	/* $0f */ m_InteractionData $00 $16 $b0
	/* $10 */ m_InteractionData $57 $00 $02
	/* $11 */ m_InteractionData $6b $0a $13
	/* $12 */ m_InteractionData $72 $0a $20
	/* $13 */ m_InteractionData $00 $00 $e0
	/* $14 */ m_InteractionData $00 $00 $e0
	/* $15 */ m_InteractionData $00 $00 $00
	/* $16 */ m_InteractionData $72 $00 $40
	/* $17 */ m_InteractionData interaction17SubidData
	/* $18 */ m_InteractionData interaction18SubidData
	/* $19 */ m_InteractionData $77 $00 $50
	/* $1a */ m_InteractionData $76 $0a $00
	/* $1b */ m_InteractionData interaction1bSubidData
	/* $1c */ m_InteractionData $6c $08 $00
	/* $1d */ m_InteractionData $00 $00 $00
	/* $1e */ m_InteractionData $00 $00 $00
	/* $1f */ m_InteractionData $00 $00 $00
	/* $20 */ m_InteractionData $00 $00 $00
	/* $21 */ m_InteractionData $00 $00 $00
	/* $22 */ m_InteractionData $00 $00 $00
	/* $23 */ m_InteractionData $00 $00 $00
	/* $24 */ m_InteractionData $00 $00 $00
	/* $25 */ m_InteractionData $00 $00 $00
	/* $26 */ m_InteractionData $00 $00 $00
	/* $27 */ m_InteractionData $00 $00 $00
	/* $28 */ m_InteractionData $46 $00 $00
	/* $29 */ m_InteractionData $62 $12 $00
	/* $2a */ m_InteractionData $55 $1a $00
	/* $2b */ m_InteractionData $47 $00 $00
	/* $2c */ m_InteractionData $a2 $00 $20
	/* $2d */ m_InteractionData $62 $00 $60
	/* $2e */ m_InteractionData $41 $10 $02
	/* $2f */ m_InteractionData $00 $00 $00
	/* $30 */ m_InteractionData interaction30SubidData
	/* $31 */ m_InteractionData interaction31SubidData
	/* $32 */ m_InteractionData interaction32SubidData
	/* $33 */ m_InteractionData $00 $00 $00
	/* $34 */ m_InteractionData $3d $00 $60
	/* $35 */ m_InteractionData interaction35SubidData
	/* $36 */ m_InteractionData $26 $00 $12
	/* $37 */ m_InteractionData $24 $00 $12
	/* $38 */ m_InteractionData interaction38SubidData
	/* $39 */ m_InteractionData $4e $10 $30
	/* $3a */ m_InteractionData interaction3aSubidData
	/* $3b */ m_InteractionData interaction3bSubidData
	/* $3c */ m_InteractionData interaction3cSubidData
	/* $3d */ m_InteractionData $42 $10 $32
	/* $3e */ m_InteractionData $38 $00 $10
	/* $3f */ m_InteractionData $3e $00 $02
	/* $40 */ m_InteractionData $4d $00 $12
	/* $41 */ m_InteractionData interaction41SubidData
	/* $42 */ m_InteractionData $46 $1c $14
	/* $43 */ m_InteractionData $42 $0c $24
	/* $44 */ m_InteractionData interaction44SubidData
	/* $45 */ m_InteractionData interaction45SubidData
	/* $46 */ m_InteractionData $62 $00 $11
	/* $47 */ m_InteractionData interaction47SubidData
	/* $48 */ m_InteractionData $28 $00 $02
	/* $49 */ m_InteractionData $4c $16 $20
	/* $4a */ m_InteractionData interaction4aSubidData
	/* $4b */ m_InteractionData $0d $00 $20
	/* $4c */ m_InteractionData $0d $14 $11
	/* $4d */ m_InteractionData $56 $00 $12
	/* $4e */ m_InteractionData $65 $00 $02
	/* $4f */ m_InteractionData $0f $00 $22
	/* $50 */ m_InteractionData interaction50SubidData
	/* $51 */ m_InteractionData $40 $00 $00
	/* $52 */ m_InteractionData $41 $10 $02
	/* $53 */ m_InteractionData $53 $00 $22
	/* $54 */ m_InteractionData $53 $14 $30
	/* $55 */ m_InteractionData $41 $00 $22
	/* $56 */ m_InteractionData $00 $0c $a0
	/* $57 */ m_InteractionData $4a $00 $00
	/* $58 */ m_InteractionData $5b $00 $32
	/* $59 */ m_InteractionData $5d $00 $02
	/* $5a */ m_InteractionData $59 $00 $00
	/* $5b */ m_InteractionData $4b $10 $10
	/* $5c */ m_InteractionData $5e $00 $00
	/* $5d */ m_InteractionData $4e $00 $50
	/* $5e */ m_InteractionData $64 $00 $10
	/* $5f */ m_InteractionData $4f $00 $00
	/* $60 */ m_InteractionData interaction60SubidData
	/* $61 */ m_InteractionData $72 $0a $30
	/* $62 */ m_InteractionData interaction62SubidData
	/* $63 */ m_InteractionData interaction63SubidData
	/* $64 */ m_InteractionData interaction64SubidData
	/* $65 */ m_InteractionData $43 $00 $21
	/* $66 */ m_InteractionData $2a $00 $32
	/* $67 */ m_InteractionData $00 $00 $00
	/* $68 */ m_InteractionData interaction68SubidData
	/* $69 */ m_InteractionData $5e $10 $12
	/* $6a */ m_InteractionData $59 $1a $00
	/* $6b */ m_InteractionData interaction6bSubidData
	/* $6c */ m_InteractionData $00 $00 $00
	/* $6d */ m_InteractionData interaction6dSubidData
	/* $6e */ m_InteractionData interaction6eSubidData
	/* $6f */ m_InteractionData $83 $0c $01
	/* $70 */ m_InteractionData $00 $00 $00
	/* $71 */ m_InteractionData $7c $16 $30
	/* $72 */ m_InteractionData interaction72SubidData
	/* $73 */ m_InteractionData $90 $16 $20
	/* $74 */ m_InteractionData $00 $00 $00
	/* $75 */ m_InteractionData interaction75SubidData
	/* $76 */ m_InteractionData $00 $00 $00
	/* $77 */ m_InteractionData $7a $0c $50
	/* $78 */ m_InteractionData $00 $00 $00
	/* $79 */ m_InteractionData interaction79SubidData
	/* $7a */ m_InteractionData interaction7aSubidData
	/* $7b */ m_InteractionData interaction7bSubidData
	/* $7c */ m_InteractionData $00 $00 $00
	/* $7d */ m_InteractionData interaction7dSubidData
	/* $7e */ m_InteractionData $00 $16 $a0
	/* $7f */ m_InteractionData interaction7fSubidData
	/* $80 */ m_InteractionData interaction80SubidData
	/* $81 */ m_InteractionData interaction81SubidData
	/* $82 */ m_InteractionData $72 $1c $41
	/* $83 */ m_InteractionData interaction83SubidData
	/* $84 */ m_InteractionData interaction84SubidData
	/* $85 */ m_InteractionData $00 $00 $00
	/* $86 */ m_InteractionData interaction86SubidData
	/* $87 */ m_InteractionData $04 $00 $00
	/* $88 */ m_InteractionData $67 $00 $00
	/* $89 */ m_InteractionData $51 $00 $00
	/* $8a */ m_InteractionData $00 $00 $00
	/* $8b */ m_InteractionData $5a $00 $30
	/* $8c */ m_InteractionData $80 $0a $33
	/* $8d */ m_InteractionData $39 $00 $02
	/* $8e */ m_InteractionData $ca $10 $00
	/* $8f */ m_InteractionData $78 $12 $20
	/* $90 */ m_InteractionData $00 $00 $00
	/* $91 */ m_InteractionData $00 $16 $90
	/* $92 */ m_InteractionData interaction92SubidData
	/* $93 */ m_InteractionData $2c $00 $02
	/* $94 */ m_InteractionData interaction94SubidData
	/* $95 */ m_InteractionData $45 $06 $20
	/* $96 */ m_InteractionData interaction96SubidData
	/* $97 */ m_InteractionData $00 $00 $00
	/* $98 */ m_InteractionData $71 $00 $30
	/* $99 */ m_InteractionData interaction99SubidData
	/* $9a */ m_InteractionData $60 $00 $10
	/* $9b */ m_InteractionData $00 $00 $00
	/* $9c */ m_InteractionData interaction9cSubidData
	/* $9d */ m_InteractionData $5f $14 $02
	/* $9e */ m_InteractionData $6c $1c $50
	/* $9f */ m_InteractionData interaction9fSubidData
	/* $a0 */ m_InteractionData interactiona0SubidData
	/* $a1 */ m_InteractionData $72 $0e $00
	/* $a2 */ m_InteractionData $75 $00 $50
	/* $a3 */ m_InteractionData $72 $0e $10
	/* $a4 */ m_InteractionData $72 $1a $00
	/* $a5 */ m_InteractionData interactiona5SubidData
	/* $a6 */ m_InteractionData $83 $12 $00
	/* $a7 */ m_InteractionData interactiona7SubidData
	/* $a8 */ m_InteractionData $00 $00 $00
	/* $a9 */ m_InteractionData interactiona9SubidData
	/* $aa */ m_InteractionData interactionaaSubidData
	/* $ab */ m_InteractionData $44 $00 $12
	/* $ac */ m_InteractionData $00 $00 $00
	/* $ad */ m_InteractionData $11 $00 $02
	/* $ae */ m_InteractionData $00 $00 $00
	/* $af */ m_InteractionData $00 $00 $00
	/* $b0 */ m_InteractionData $88 $00 $00
	/* $b1 */ m_InteractionData $83 $04 $52
	/* $b2 */ m_InteractionData $00 $00 $00
	/* $b3 */ m_InteractionData $00 $00 $00
	/* $b4 */ m_InteractionData $7a $16 $10
	/* $b5 */ m_InteractionData $00 $00 $00
	/* $b6 */ m_InteractionData interactionb6SubidData
	/* $b7 */ m_InteractionData interactionb7SubidData
	/* $b8 */ m_InteractionData $3c $00 $20
	/* $b9 */ m_InteractionData interactionb9SubidData
	/* $ba */ m_InteractionData $66 $00 $30
	/* $bb */ m_InteractionData $37 $00 $10
	/* $bc */ m_InteractionData $2f $00 $00
	/* $bd */ m_InteractionData $00 $00 $00
	/* $be */ m_InteractionData $00 $00 $00
	/* $bf */ m_InteractionData interactionbfSubidData
	/* $c0 */ m_InteractionData $82 $1c $32
	/* $c1 */ m_InteractionData $6b $0a $10
	/* $c2 */ m_InteractionData $61 $00 $30
	/* $c3 */ m_InteractionData $63 $00 $14
	/* $c4 */ m_InteractionData $63 $0a $12
	/* $c5 */ m_InteractionData $00 $00 $00
	/* $c6 */ m_InteractionData $00 $00 $00
	/* $c7 */ m_InteractionData $00 $00 $00
	/* $c8 */ m_InteractionData $55 $04 $00
	/* $c9 */ m_InteractionData $4c $00 $20
	/* $ca */ m_InteractionData $40 $0e $34
	/* $cb */ m_InteractionData $90 $16 $00
	/* $cc */ m_InteractionData $44 $16 $24
	/* $cd */ m_InteractionData $3f $16 $14
	/* $ce */ m_InteractionData $8d $00 $50
	/* $cf */ m_InteractionData interactioncfSubidData
	/* $d0 */ m_InteractionData $00 $00 $00
	/* $d1 */ m_InteractionData $00 $00 $80
	/* $d2 */ m_InteractionData interactiond2SubidData
	/* $d3 */ m_InteractionData $85 $1a $30
	/* $d4 */ m_InteractionData interactiond4SubidData
	/* $d5 */ m_InteractionData interactiond5SubidData
	/* $d6 */ m_InteractionData $40 $12 $00
	/* $d7 */ m_InteractionData interactiond7SubidData
	/* $d8 */ m_InteractionData $00 $00 $00
	/* $d9 */ m_InteractionData $00 $00 $00
	/* $da */ m_InteractionData $00 $00 $00
	/* $db */ m_InteractionData $00 $00 $00
	/* $dc */ m_InteractionData $00 $00 $80
	/* $dd */ m_InteractionData interactionddSubidData
	/* $de */ m_InteractionData $00 $4a $90
	/* $df */ m_InteractionData interactiondfSubidData
	/* $e0 */ m_InteractionData interactione0SubidData
	/* $e1 */ m_InteractionData $6c $10 $40
	/* $e2 */ m_InteractionData $8c $1e $04
	/* $e3 */ m_InteractionData $0d $14 $11
	/* $e4 */ m_InteractionData $00 $00 $00
	/* $e5 */ m_InteractionData $6c $08 $10
	/* $e6 */ m_InteractionData $00 $60 $b0
	/* $e7 */ m_InteractionData $e1 $14 $20 ; BALLADE: Marine en mouette (palette 2)
	/* $e8 */ m_InteractionData interactione8SubidData ; BALLADE: habitants
	/* $e9 */ m_InteractionData $00 $00 $00 ; BALLADE: ondulation du Songe (rien à afficher)
	/* $ea */ m_InteractionData interactioneaSubidData ; BALLADE: boss en rythme
	/* $eb */ m_InteractionData interactionebSubidData ; BALLADE: les jeux du forain, la carte au trésor, les gardes de la Tour
	/* $ec */ m_InteractionData $00 $00 $00 ; BALLADE: le menu de test caché (rien à afficher)
	/* $ed */ m_InteractionData interactionedSubidData ; BALLADE: les objets de nos îles

interaction60SubidData:
interaction63SubidData:
	m_InteractionSubidData $78 $04 $00
	m_InteractionSubidData $78 $06 $40
	m_InteractionSubidData $78 $08 $53
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $78 $10 $40
	m_InteractionSubidData $78 $12 $20
	m_InteractionSubidData $78 $14 $30
	m_InteractionSubidData $78 $16 $10
	m_InteractionSubidData $78 $18 $10
	m_InteractionSubidData $78 $1a $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $79 $0a $10
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $7d $00 $00
	m_InteractionSubidData $7d $02 $50
	m_InteractionSubidData $7d $04 $40
	m_InteractionSubidData $7d $06 $00
	m_InteractionSubidData $7d $08 $50
	m_InteractionSubidData $7d $0a $40
	m_InteractionSubidData $7d $0c $40
	m_InteractionSubidData $7d $1a $20 ; CROSSITEMS: Cane of Somaria gfx moved
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $7d $12 $50
	m_InteractionSubidData $7e $1e $50 ; CROSSITEMS: Power Glove gfx moved
	m_InteractionSubidData $7d $16 $40
	m_InteractionSubidData $7d $18 $50
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $7d $1e $40
	m_InteractionSubidData $7c $00 $50
	m_InteractionSubidData $7c $14 $50 ; CROSSITEMS: Seed Shooter gfx moved
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $7c $16 $03
	m_InteractionSubidData $7e $00 $50
	m_InteractionSubidData $7e $02 $33
	m_InteractionSubidData $81 $14 $43
	m_InteractionSubidData $79 $16 $43
	m_InteractionSubidData $78 $04 $00
	m_InteractionSubidData $78 $04 $10
	m_InteractionSubidData $78 $04 $20
	m_InteractionSubidData $78 $06 $40
	m_InteractionSubidData $78 $06 $50
	m_InteractionSubidData $78 $08 $43
	m_InteractionSubidData $78 $08 $53
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $79 $00 $00
	m_InteractionSubidData $79 $04 $53
	m_InteractionSubidData $79 $04 $00
	m_InteractionSubidData $79 $14 $00
	m_InteractionSubidData $79 $14 $10
	m_InteractionSubidData $79 $14 $20
	m_InteractionSubidData $82 $04 $00
	m_InteractionSubidData $82 $06 $20
	m_InteractionSubidData $82 $08 $10
	m_InteractionSubidData $82 $0a $30
	m_InteractionSubidData $79 $10 $22
	m_InteractionSubidData $79 $12 $52
	m_InteractionSubidData $81 $10 $33
	m_InteractionSubidData $65 $10 $23
	m_InteractionSubidData $83 $00 $03
	m_InteractionSubidData $45 $06 $20
	m_InteractionSubidData $7a $00 $33
	m_InteractionSubidData $7a $04 $13
interaction17SubidData:
	m_InteractionSubidData $7a $0c $50
	m_InteractionSubidData $7a $08 $53
interaction18SubidData:
	m_InteractionSubidData $7a $0e $50
	m_InteractionSubidData $7a $10 $20
	m_InteractionSubidData $7a $12 $50
	m_InteractionSubidData $7a $12 $40
	m_InteractionSubidData $7a $14 $00
	m_InteractionSubidData $82 $14 $33
	m_InteractionSubidData $82 $08 $53
	m_InteractionSubidData $82 $00 $33
	m_InteractionSubidData $82 $0c $52
	m_InteractionSubidData $82 $0e $12
	m_InteractionSubidData $82 $04 $53
	m_InteractionSubidData $83 $12 $0d
	m_InteractionSubidData $75 $1c $30
	m_InteractionSubidData $81 $0c $13
	m_InteractionSubidData $7a $16 $03
	m_InteractionSubidData $82 $1a $50
	m_InteractionSubidData $81 $14 $53
	m_InteractionSubidData $81 $1c $53
	m_InteractionSubidData $83 $0a $04
	m_InteractionSubidData $83 $00 $33
	m_InteractionSubidData $82 $12 $32
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $83 $06 $53
	m_InteractionSubidData $83 $04 $52
	m_InteractionSubidData $81 $1c $43
	m_InteractionSubidData $00 $00 $00
interactiond7SubidData:
	m_InteractionSubidData $83 $12 $0d
	m_InteractionSubidData $7f $00 $13
	m_InteractionSubidData $7f $04 $02
	m_InteractionSubidData $7f $06 $32
	m_InteractionSubidData $7f $08 $22
	m_InteractionSubidData $7f $0a $02
	m_InteractionSubidData $7f $0c $02
	m_InteractionSubidData $7f $0e $13
	m_InteractionSubidData $7f $12 $53
	m_InteractionSubidData $7e $16 $13 ; BALLADE: la Lanterne des Songes (au lieu de la harpe), flamme bleue : ses deux moitiés (animation 3), palette 1
	m_InteractionSubidData $7e $06 $53 ; BALLADE: l'Ocarina de Zelda (palette 5)
	m_InteractionSubidData $7e $0e $33 ; BALLADE: le Sablier (palette 3)
	m_InteractionSubidData $7e $16 $13
	m_InteractionSubidData $7e $02 $33 ; $6c BALLADE: le vinaigre (palette 3)
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $80 $00 $53
	m_InteractionSubidData $80 $04 $22
	m_InteractionSubidData $80 $06 $03
	m_InteractionSubidData $80 $0a $33
	m_InteractionSubidData $80 $0e $33
	m_InteractionSubidData $80 $12 $13
	m_InteractionSubidData $80 $16 $12
	m_InteractionSubidData $80 $18 $32
	m_InteractionSubidData $80 $1a $13
	m_InteractionSubidData $81 $00 $33
	m_InteractionSubidData $81 $04 $33
	m_InteractionSubidData $81 $08 $13

	; CROSSITEMS: Extra values for seasons items, for interaction $60 (INTERAC_TREASURE).
	m_InteractionSubidData $7c $10 $10 ; $7c (Magnet Gloves)
	m_InteractionSubidData $7c $02 $40 ; $7d (Slingshot)
	m_InteractionSubidData $e0 $00 $50 ; $7e (Hyper Slingshot)
	m_InteractionSubidData $84 $04 $40 ; $7f (Magic Boomerang)
	m_InteractionSubidData $7d $0e $50 ; $80 (Roc's Cape)
	m_InteractionSubidData $7d $10 $20 ; $81 (Rod of Seasons)
	m_InteractionSubidData $7d $14 $00 ; $82 (Fool's Ore)

	m_InteractionSubidDataEnd

interaction1bSubidData:
	m_InteractionSubidData $74 $10 $00
	m_InteractionSubidData $74 $10 $02
	m_InteractionSubidDataEnd

interaction7dSubidData:
	m_InteractionSubidData $73 $00 $40
	m_InteractionSubidData $73 $00 $51
	m_InteractionSubidData $73 $00 $02
	m_InteractionSubidDataEnd

interaction7aSubidData:
	m_InteractionSubidData $74 $00 $40
	m_InteractionSubidData $74 $00 $42
	m_InteractionSubidData $74 $00 $44
	m_InteractionSubidData $74 $00 $46
	m_InteractionSubidDataEnd

interaction7bSubidData:
	m_InteractionSubidData $75 $14 $60
	m_InteractionSubidData $75 $14 $61
	m_InteractionSubidDataEnd

interaction7fSubidData:
	m_InteractionSubidData $7f $00 $00
	m_InteractionSubidData $76 $00 $40
	m_InteractionSubidData $76 $06 $43
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidDataEnd

interaction80SubidData:
	m_InteractionSubidData $69 $10 $40
	m_InteractionSubidData $69 $00 $51
	m_InteractionSubidData $69 $0a $02
	m_InteractionSubidData $69 $0c $23
	m_InteractionSubidData $6c $0c $04
	m_InteractionSubidData $82 $1a $53
	m_InteractionSubidData $82 $1a $53
	m_InteractionSubidData $82 $12 $32
	m_InteractionSubidData $7a $16 $04
	m_InteractionSubidData $6f $00 $66
	m_InteractionSubidData $6f $10 $67
	m_InteractionSubidDataEnd

interaction81SubidData:
	m_InteractionSubidData $7d $0c $40
	m_InteractionSubidData $7d $12 $50
	m_InteractionSubidData $7d $16 $40
	m_InteractionSubidData $7d $16 $40
	m_InteractionSubidData $7d $06 $00
	m_InteractionSubidData $7d $08 $50
	m_InteractionSubidData $7d $0a $40
	m_InteractionSubidDataEnd

interaction86SubidData:
	m_InteractionSubidData $04 $00 $00
	m_InteractionSubidData $05 $1e $12
interaction0bSubidData:
	m_InteractionSubidData $87 $08 $40
	m_InteractionSubidData $87 $08 $41
	m_InteractionSubidDataEnd

interaction30SubidData:
	m_InteractionSubidData $5b $18 $02
	m_InteractionSubidData $2a $00 $34
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidDataEnd

interaction31SubidData:
	m_InteractionSubidData $0f $00 $22
	m_InteractionSubidData $0f $00 $26
	m_InteractionSubidDataEnd

interaction32SubidData:
	m_InteractionSubidData $8f $00 $22
	m_InteractionSubidData $8f $00 $22
	m_InteractionSubidDataEnd

interaction35SubidData:
	m_InteractionSubidData $48 $00 $00
	m_InteractionSubidData $48 $00 $10
	m_InteractionSubidData $48 $00 $20
	m_InteractionSubidData $48 $00 $00
	m_InteractionSubidData $48 $00 $00
	m_InteractionSubidData $49 $00 $00
	m_InteractionSubidData $49 $00 $00
	m_InteractionSubidData $47 $00 $00
	m_InteractionSubidDataEnd

interaction38SubidData:
	m_InteractionSubidData $3f $1c $34
interaction3aSubidData:
	m_InteractionSubidData $4f $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5b $00 $32
	m_InteractionSubidData $4f $10 $12
	m_InteractionSubidData $4f $10 $12
	m_InteractionSubidData $4f $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $11
interaction3bSubidData:
	m_InteractionSubidData $3f $00 $22
	m_InteractionSubidData $3f $00 $22
	m_InteractionSubidData $3f $00 $22
	m_InteractionSubidData $5c $00 $22
	m_InteractionSubidData $5c $00 $22
	m_InteractionSubidData $5c $00 $22
	m_InteractionSubidData $5c $00 $22
	m_InteractionSubidData $3f $00 $22
	m_InteractionSubidData $3f $00 $22
interaction3cSubidData:
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $3e $10 $03
	m_InteractionSubidData $45 $10 $00
interaction41SubidData:
	m_InteractionSubidData $42 $00 $00
	m_InteractionSubidData $44 $1a $05
	m_InteractionSubidData $44 $1a $05
	m_InteractionSubidData $44 $1a $05
	m_InteractionSubidData $44 $1a $05
	m_InteractionSubidData $44 $1a $05
	m_InteractionSubidData $44 $1a $05
interaction44SubidData:
	m_InteractionSubidData $42 $08 $04
	m_InteractionSubidData $43 $0c $14
	m_InteractionSubidData $43 $0c $04
	m_InteractionSubidData $43 $0c $04
	m_InteractionSubidData $42 $08 $04
interaction45SubidData:
	m_InteractionSubidData $49 $1c $34
	m_InteractionSubidData $49 $1c $34
interactiond5SubidData:
	m_InteractionSubidData $4b $00 $30
	m_InteractionSubidData $4b $00 $20
interactione0SubidData:
	m_InteractionSubidData $70 $00 $10
	m_InteractionSubidData $70 $08 $30
interaction47SubidData:
	m_InteractionSubidData $79 $14 $10
	m_InteractionSubidData $78 $02 $59
	m_InteractionSubidData $79 $0a $10
	m_InteractionSubidData $7d $06 $00
	m_InteractionSubidData $78 $10 $40
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $79 $0a $10
	m_InteractionSubidData $79 $00 $23
	m_InteractionSubidData $79 $0a $10
	m_InteractionSubidData $79 $00 $23
	m_InteractionSubidData $79 $0a $10
	m_InteractionSubidData $78 $12 $20 ; BALLADE: $0b, des graines de feu
	m_InteractionSubidData $79 $10 $13
	m_InteractionSubidData $7c $16 $03
	m_InteractionSubidData $79 $0a $10
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $7d $08 $50
	m_InteractionSubidData $7d $0a $40
	m_InteractionSubidData $79 $0a $10
	m_InteractionSubidData $79 $14 $20
	m_InteractionSubidData $79 $10 $22
interaction4aSubidData:
	m_InteractionSubidData $6b $00 $60
	m_InteractionSubidData $6b $00 $60
	m_InteractionSubidData $6b $00 $60
	m_InteractionSubidData $6b $0a $13
	m_InteractionSubidData $76 $06 $45
	m_InteractionSubidData $00 $00 $22
	m_InteractionSubidData $00 $00 $22
	m_InteractionSubidData $6b $12 $14
	m_InteractionSubidData $85 $00 $46
	m_InteractionSubidData $00 $60 $a0
	m_InteractionSubidData $00 $6a $93
	m_InteractionSubidDataEnd

interaction50SubidData:
	m_InteractionSubidData $56 $00 $00
	m_InteractionSubidData $56 $00 $20
	m_InteractionSubidData $56 $00 $30
	m_InteractionSubidData $56 $00 $10
	m_InteractionSubidDataEnd

; Unused data?
	m_InteractionSubidData $79 $10 $20
	m_InteractionSubidData $79 $0a $11
	m_InteractionSubidData $79 $08 $01
	m_InteractionSubidData $79 $08 $01
	m_InteractionSubidData $79 $00 $24

interaction62SubidData:
	m_InteractionSubidData $6c $04 $20
	m_InteractionSubidData $6c $00 $30
	m_InteractionSubidDataEnd

interaction64SubidData:
	m_InteractionSubidData $00 $00 $90
	m_InteractionSubidData $00 $02 $b0
	m_InteractionSubidData $4e $10 $31
	m_InteractionSubidDataEnd

interaction68SubidData:
	m_InteractionSubidData $65 $00 $02
	m_InteractionSubidData $65 $00 $06
	m_InteractionSubidDataEnd

interaction6bSubidData:
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $58 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $7c $00 $51
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $7d $16 $41
	m_InteractionSubidData $78 $10 $41
	m_InteractionSubidData $81 $10 $32
	m_InteractionSubidData $79 $04 $52
	m_InteractionSubidData $00 $36 $e3
	m_InteractionSubidData $6d $00 $64
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $6d $00 $66
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $58 $00 $07
	m_InteractionSubidData $4c $1c $48
	m_InteractionSubidData $4c $1c $49
	m_InteractionSubidData $6d $00 $64
	m_InteractionSubidData $00 $06 $aa
	m_InteractionSubidDataEnd

interaction6dSubidData:
interaction6eSubidData:
	m_InteractionSubidData $26 $00 $60
	m_InteractionSubidData $56 $00 $66
	m_InteractionSubidData $38 $00 $19
	m_InteractionSubidData $24 $00 $10
	m_InteractionSubidData $4d $00 $2c
	m_InteractionSubidDataEnd

interaction72SubidData:
	m_InteractionSubidData $a9 $00 $01
	m_InteractionSubidData $90 $00 $33
	m_InteractionSubidData $54 $00 $30
	m_InteractionSubidDataEnd

interaction75SubidData:
	m_InteractionSubidData $00 $00 $80
	m_InteractionSubidData $00 $00 $04
	m_InteractionSubidData $00 $00 $05
	m_InteractionSubidData $00 $00 $01
	m_InteractionSubidData $00 $00 $82
	m_InteractionSubidData $00 $00 $83
	m_InteractionSubidData $00 $00 $86
	m_InteractionSubidDataEnd

interaction79SubidData:
	m_InteractionSubidData $72 $08 $00
	m_InteractionSubidData $72 $08 $01
	m_InteractionSubidData $72 $08 $02
	m_InteractionSubidData $72 $08 $03
	m_InteractionSubidData $72 $08 $04
	m_InteractionSubidData $72 $08 $05
	m_InteractionSubidDataEnd

interaction83SubidData:
	m_InteractionSubidData $56 $00 $20
	m_InteractionSubidData $78 $10 $41
	m_InteractionSubidData $69 $0e $31
	m_InteractionSubidDataEnd

interaction84SubidData:
	m_InteractionSubidData $6b $0a $01
	m_InteractionSubidData $6b $0a $21
	m_InteractionSubidData $6b $0a $01
	m_InteractionSubidData $6b $0a $21
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidData $3a $14 $42
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidData $6b $0a $11
	m_InteractionSubidData $6b $0a $01
	m_InteractionSubidData $6b $0a $11
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidData $3a $00 $04
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidData $3a $00 $00
	m_InteractionSubidDataEnd

interaction92SubidData:
	m_InteractionSubidData $96 $00 $50
	m_InteractionSubidData $96 $00 $50
	m_InteractionSubidData $00 $02 $b1
	m_InteractionSubidData $6b $0a $12
	m_InteractionSubidData $00 $02 $91
	m_InteractionSubidData $00 $02 $a1
	m_InteractionSubidData $00 $02 $81
	m_InteractionSubidDataEnd

interaction94SubidData:
	m_InteractionSubidData $52 $00 $02
	m_InteractionSubidData $52 $00 $02
	m_InteractionSubidData $72 $00 $48
	m_InteractionSubidData $00 $00 $00
	m_InteractionSubidData $83 $06 $59
	m_InteractionSubidData $81 $08 $19
	m_InteractionSubidData $83 $04 $5a
	m_InteractionSubidData $7d $02 $5b
	m_InteractionSubidDataEnd

interaction96SubidData:
	m_InteractionSubidData $90 $00 $20
	m_InteractionSubidDataEnd

interaction99SubidData:
	m_InteractionSubidData $00 $0c $a0
	m_InteractionSubidData $00 $02 $a1
	m_InteractionSubidData $00 $02 $f1
	m_InteractionSubidDataEnd

interaction9cSubidData:
	m_InteractionSubidData $5f $00 $10
	m_InteractionSubidData $5f $00 $00
	m_InteractionSubidData $79 $00 $21
	m_InteractionSubidDataEnd

interaction9fSubidData:
	m_InteractionSubidData $45 $08 $50
	m_InteractionSubidData $3b $18 $41
	m_InteractionSubidDataEnd

interactiona0SubidData:
	m_InteractionSubidData $45 $00 $30
	m_InteractionSubidData $00 $44 $90
	m_InteractionSubidDataEnd

; BALLADE: le boss en rythme : la note de musique d'Ages ($a0), bleue et rouge
interactioneaSubidData:
	m_InteractionSubidData $00 $00 $00 ; $00 le combat (invisible)
	m_InteractionSubidData $00 $44 $90 ; $01 la note bleue (la cible)
	m_InteractionSubidData $00 $44 $a0 ; $02 une note à frapper
	m_InteractionSubidDataEnd

interactiona5SubidData:
	m_InteractionSubidData $80 $1a $10
	m_InteractionSubidData $81 $1a $30
	m_InteractionSubidDataEnd

interactiona7SubidData:
	m_InteractionSubidData $4b $10 $00
	m_InteractionSubidData $46 $00 $01
	m_InteractionSubidData $47 $00 $02
	m_InteractionSubidData $3f $00 $03
	m_InteractionSubidDataEnd

interactiona9SubidData:
	m_InteractionSubidData $89 $00 $40
	m_InteractionSubidData $89 $00 $60
	m_InteractionSubidData $89 $00 $70
	m_InteractionSubidData $89 $00 $40
	m_InteractionSubidData $89 $00 $60
	m_InteractionSubidData $89 $00 $70
	m_InteractionSubidData $8a $00 $70
	m_InteractionSubidData $8a $00 $70
	m_InteractionSubidData $8a $00 $70
	m_InteractionSubidDataEnd

interactionaaSubidData:
	m_InteractionSubidData $14 $00 $05
	m_InteractionSubidData $13 $00 $04
	m_InteractionSubidData $13 $00 $02
	m_InteractionSubidDataEnd

interactionbfSubidData:
	m_InteractionSubidData $4f $10 $12
	m_InteractionSubidData $4f $10 $12
	m_InteractionSubidData $3f $00 $22
	m_InteractionSubidData $3f $00 $22
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $45 $10 $02
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $10 $12
	m_InteractionSubidData $5c $00 $22
	m_InteractionSubidData $5c $00 $22
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidData $3e $10 $02
	m_InteractionSubidDataEnd

interactionb6SubidData:
	m_InteractionSubidData $79 $10 $22
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $79 $08 $00
	m_InteractionSubidData $79 $00 $23
	m_InteractionSubidData $78 $08 $53
	m_InteractionSubidData $78 $00 $20
	m_InteractionSubidData $78 $02 $50
	m_InteractionSubidData $81 $18 $53
	m_InteractionSubidDataEnd

interactionb7SubidData:
	m_InteractionSubidData $00 $00 $a0
	m_InteractionSubidData $78 $02 $51
	m_InteractionSubidDataEnd

interactionb9SubidData:
	m_InteractionSubidData $4c $08 $30
	m_InteractionSubidData $3e $10 $12
	m_InteractionSubidData $3e $00 $04
	m_InteractionSubidData $43 $10 $26
	m_InteractionSubidData $50 $14 $28
	m_InteractionSubidData $50 $14 $0a
	m_InteractionSubidData $50 $14 $3c
	m_InteractionSubidData $54 $00 $2e
	m_InteractionSubidDataEnd

interactioncfSubidData:
	m_InteractionSubidData $00 $26 $e0
	m_InteractionSubidData $00 $26 $e1
	m_InteractionSubidData $00 $26 $e2
	m_InteractionSubidDataEnd

interactiond2SubidData:
	m_InteractionSubidData $86 $00 $20
	m_InteractionSubidData $86 $00 $21
	m_InteractionSubidData $86 $00 $22
	m_InteractionSubidData $86 $00 $23
	m_InteractionSubidDataEnd

; BALLADE: habitants de nos îles (INTERAC_BALLADE_NPC) : gfx, tuile de départ, palette + animation
interactione8SubidData:
	m_InteractionSubidData $ee $10 $12 ; l'aubergiste (l'homme du Jeu Branché de DX)
	m_InteractionSubidData $5b $00 $32 ; le vieux pêcheur (casquette)
	m_InteractionSubidData $ec $00 $12 ; un garçon (un enfant de Mabe, DX)
	m_InteractionSubidData $ec $10 $12 ; un autre enfant (un enfant de Mabe, DX)
	m_InteractionSubidData $ee $00 $22 ; la dame insomniaque (Madame Miaou-Miaou, DX)
	m_InteractionSubidData $42 $00 $32 ; le vieux qui compte les moutons
	m_InteractionSubidData $ec $10 $12 ; l'ado (un enfant de Mabe, DX)
	m_InteractionSubidData $e2 $00 $32 ; Marine humaine (spr_marine_human) : cheveux orange, robe jaune pâle
	m_InteractionSubidData $42 $00 $12 ; le forain (le vieux, autres couleurs)
	m_InteractionSubidDataEnd

; BALLADE: INTERAC_BALLADE_CREUSE : les contrôleurs sont invisibles ; les gardes de la Tour (code/ages/balladeGardes.s) :
; spr_ballade_gardes ($e4), image n = tuiles 4n à 4n+3 ; animation 0 = deux sprites, 1 = un seul
interactionebSubidData:
	m_InteractionSubidData $00 $00 $00 ; $00 le Creuse-Rubis (invisible)
	m_InteractionSubidData $00 $00 $00 ; $01 (libre)
	m_InteractionSubidData $00 $00 $00 ; $02 l'arène du Mamono (invisible)
	m_InteractionSubidData $00 $00 $00 ; $03 la carte au trésor (invisible)
	m_InteractionSubidData $e4 $04 $30 ; $04 la boîte en carton (palette 3)
	m_InteractionSubidData $00 $00 $00 ; $05 les gardes : le contrôleur (invisible)
	m_InteractionSubidData $e4 $0c $21 ; $06 le regard d'un garde (un point rouge)
	m_InteractionSubidData $e4 $08 $30 ; $07 « ? »
	m_InteractionSubidData $00 $00 $00 ; $08 (libre)
	m_InteractionSubidData $f5 $00 $32 ; $09 la cage de Marine (32 x 32, palette 3)
	; le Terrier des Serpents (code/ages/balladeTerrier.s) : spr_ballade_terrier ($e5), le boss
	; spr_ballade_rex ($e6, animation 2 : 32 x 32)
	m_InteractionSubidData $00 $00 $00 ; $0a le contrôleur d'une salle (invisible)
	m_InteractionSubidData $e5 $04 $10 ; $0b une âme (palette 1)
	m_InteractionSubidData $e6 $00 $60 ; $0c le boss : la machine possédée (dans le décor ; ses projectiles : spr_ballade_rex)
	m_InteractionSubidData $e5 $00 $20 ; $0d le Gantelet des âmes, sur son socle (palette 2)
	m_InteractionSubidData $e5 $08 $10 ; $0e la jarre des âmes (palette 1)
	m_InteractionSubidData $e6 $00 $60 ; $0f un projectile de la machine : missile, rocher, étincelle (palette 6)
	; la fin du jeu et l'après-jeu (code/ages/balladeFin.s)
	m_InteractionSubidData $00 $00 $00 ; $10 la fin, en haut de la tour (invisible)
	m_InteractionSubidData $11 $00 $70 ; $11 Zelda, en rêve (son dessin d'Ages ; palette 7 : blonde, PALH_ZELDA)
	m_InteractionSubidData $00 $00 $00 ; $12 l'épilogue, sur la plage du réveil (invisible)
	m_InteractionSubidData $e2 $00 $30 ; $13 Marine humaine, le matin
	m_InteractionSubidData $e2 $00 $30 ; $14 Marine sur son île
	m_InteractionSubidData $e9 $1c $30 ; $15 le téléphone qui appelle Zelda (spr_ballade_braise image 7, palette 3)
	m_InteractionSubidData $00 $00 $00 ; $16 le volley : le terrain (invisible)
	m_InteractionSubidData $f2 $00 $60 ; $17 le ballon de volley (spr_ballade_volley, palette 6 : PALH_BALLADE_BALL)
	m_InteractionSubidData $e2 $00 $30 ; $18 Marine sur le terrain de volley
	m_InteractionSubidData $e2 $00 $30 ; $19 Marine qui suit Link (son île)
	m_InteractionSubidData $00 $00 $00 ; $1a elle arrive avec Link dans la salle (invisible)
	m_InteractionSubidData $64 $00 $00 ; $1b son coup d'épée (spr_swords, l'épée de Link)
	; les Songes des Héros (code/ages/balladeSonges.s) : spr_ballade_ile ($e7), images 2 à 7
	m_InteractionSubidData $00 $00 $00 ; $1c au Nid, dans le Songe : Marine explique (invisible)
	m_InteractionSubidData $e7 $08 $10 ; $1d une bulle de rêve (image 2, palette 1)
	m_InteractionSubidData $00 $00 $00 ; $1e 1er rêve : la forêt (invisible)
	m_InteractionSubidData $e7 $0c $10 ; $1f la fée qui parle tout le temps (images 3-4, palette 1)
	m_InteractionSubidData $00 $00 $00 ; $20 2e rêve : la clairière des masques (invisible)
	m_InteractionSubidData $e7 $14 $30 ; $21 un masque (images 5-7, palette 3 ; les Eaux : 1)
	m_InteractionSubidData $00 $00 $00 ; $22 3e rêve : Célesbourg (invisible)
	m_InteractionSubidData $f6 $00 $30 ; $23 le vinaigre, puis l'épée qu'on frotte (spr_ballade_vinaigre, palette 3)
	m_InteractionSubidData $11 $00 $70 ; $24 Zelda en visite sur l'île (son dessin d'Ages ; palette 7, PALH_ZELDA)
	m_InteractionSubidData $eb $00 $60 ; $25 Tarkin, le voisin (spr_ballade_tarkin, de face ; palette 6, PALH_TARKIN)
	m_InteractionSubidData $00 $00 $00 ; $26 un anneau gagné, donné quand la voie est libre (invisible)
	; le boss du Terrier en rythme (code/ages/balladeTerrier.s) : spr_ballade_rex, image 7
	m_InteractionSubidData $e6 $1c $11 ; $27 une flèche qui monte (un sprite ; palette 1 ou 2)
	m_InteractionSubidData $e6 $00 $66 ; $28 les quatre cibles, en haut de l'écran (palette 6, animation 6)
	m_InteractionSubidData $00 $00 $00 ; $29 l'étage dans le noir, le 4F de la Tour (invisible : code/ages/balladeDark.s)
	m_InteractionSubidData $00 $00 $00 ; $2a une énigme de blocs (invisible : code/ages/balladePuzzles.s)
	m_InteractionSubidData $00 $00 $00 ; $2b un pot : toujours des bombes (invisible)
	m_InteractionSubidData $00 $00 $00 ; $2c un pot : toujours des graines de feu (invisible)
	m_InteractionSubidData $11 $00 $70 ; $2d Zelda, l'arbitre du volley (palette 7, PALH_ZELDA)
	m_InteractionSubidData $f2 $10 $01 ; $2e un chiffre du score (un sprite, palette 0 ou 3)
	m_InteractionSubidData $f2 $1c $61 ; $2f un cœur (le bisou ; palette 6, comme le ballon)
	; la salle secrète, avec la foule (code/ages/balladeFoule.s)
	m_InteractionSubidData $e2 $00 $30 ; $30 Marine
	m_InteractionSubidData $11 $00 $70 ; $31 Zelda (palette 7, PALH_ZELDA)
	m_InteractionSubidData $eb $00 $20 ; $32 Tarkin (la palette rouge : la 6 est celle de la porte)
	m_InteractionSubidData $ea $1c $30 ; $33 le feu de camp (spr_ballade_miroir, image 7, palette 3)
	; le casse-pierres des Gorons (code/ages/balladeBriques.s) ; palettes 6 et 7 : PALH_BALLADE_ROULO
	m_InteractionSubidData $2a $00 $39 ; $34 Roulo, dans la mine (spr_goron, palette 3)
	m_InteractionSubidData $00 $00 $00 ; $35 la partie (invisible)
	m_InteractionSubidData $f3 $00 $60 ; $36 Roulo en boule (spr_ballade_briques)
	m_InteractionSubidData $f3 $10 $78 ; $37 la poutre (32 de large)
	m_InteractionSubidData $f3 $18 $21 ; $38 le rubis d'une pierre dorée (un sprite, palette 2)
	m_InteractionSubidData $f7 $00 $72 ; $39 le bateau de Zelda (40 x 43 : zeldaBoat ; la voile à la palette 7, PALH_ZELDA, la coque à la 5)
	m_InteractionSubidData $f6 $10 $20 ; $3a le tuto du contre parfait : la salle, et son bouton A (spr_ballade_vinaigre, images 4-5, palette 2)
	; la piscine de Marine et le hamac de Zelda (code/ages/balladePiscine.s)
	m_InteractionSubidData $f8 $00 $20 ; $3b les deux bouées, posées sur le sable (palettes 2 et 3)
	m_InteractionSubidData $e2 $00 $30 ; $3c Marine dans sa bouée
	m_InteractionSubidData $f8 $00 $20 ; $3d une bouée portée : celle de Zelda (palette 2), celle de Marine (3)
	m_InteractionSubidData $f9 $00 $60 ; $3e Zelda dans son hamac (palette 6, PALH_ZELDA_HAMAC ; la toile : 2)
	m_InteractionSubidData $fa $00 $30 ; $3f Marine qui suit Link, à la nage (spr_marine_nage)
	m_InteractionSubidData $00 $00 $00 ; $40 le Bracelet des Âmes tient des ennemis (invisible)
	m_InteractionSubidData $78 $02 $51 ; $41 un cœur aspiré (celui que laissent les ennemis)
	m_InteractionSubidData $00 $00 $00 ; $42 la vitrine au gantelet, chez Bulle (invisible : le décor)
	m_InteractionSubidData $00 $00 $00 ; $43 la vitrine à l'épée (invisible)
	m_InteractionSubidData $e2 $00 $30 ; $44 Marine se fâche
	m_InteractionSubidData $e2 $00 $30 ; $45 Marine boude
	m_InteractionSubidData $11 $00 $70 ; $46 Zelda dans sa bouée (palette 7, PALH_ZELDA)
	m_InteractionSubidDataEnd

; BALLADE: les objets de nos îles (INTERAC_BALLADE_OBJECT) : spr_ballade_objects ($e3), image n =
; tuiles 4n à 4n+3 (deux sprites 8 x 16) ; palette + animation (2 = image fixe des villageois, sans les animer)
interactionedSubidData:
	m_InteractionSubidData $e3 $00 $32 ; $00 le Bateau-Rondin (palette 3 : bois orange, voile crème)
	m_InteractionSubidData $00 $00 $00 ; $01 Marine parle en arrivant (invisible)
	m_InteractionSubidData $00 $00 $00 ; $02 Marine lit le vent, rattrapage (invisible)
	m_InteractionSubidData $e3 $04 $32 ; $03 le grelot de la grotte (palette 3)
	m_InteractionSubidData $3f $00 $22 ; $04 Lila (la dame aux cheveux longs d'Ages, en rouge)
	m_InteractionSubidData $3f $00 $22 ; $05 Lila dans son rêve
	m_InteractionSubidData $e3 $08 $32 ; $06 le Coffre à Jouets (dans le rêve de Lila)
	m_InteractionSubidData $00 $00 $00 ; $07 plus rien (le Carnet des Rêves)
	m_InteractionSubidData $00 $00 $00 ; $08 l'essence du donjon 2 apparaît après le boss (invisible)
	m_InteractionSubidData $00 $00 $00 ; $09 l'entrée d'un donjon : son nom (invisible)
	m_InteractionSubidData $00 $00 $00 ; $0a la fin d'un chapitre (invisible)
	m_InteractionSubidData $ec $00 $12 ; $0b un enfant de la place du Grelot (un enfant de Mabe, DX)
	m_InteractionSubidData $ec $10 $32 ; $0c un autre enfant (un enfant de Mabe, DX)
	m_InteractionSubidData $ee $00 $12 ; $0d Mme Bonnet, la maîtresse (Madame Miaou-Miaou de DX, en bleu)
	m_InteractionSubidData $ef $00 $32 ; $0e Héloïse (Grand-mère Ulrira de DX)
	m_InteractionSubidData $44 $00 $1e ; $0f Bulle, la monitrice (la Zora d'Ages ; animation $0e : ses 3 sprites, la tête entière)
	m_InteractionSubidData $41 $00 $22 ; $10 le facteur des bouteilles (le facteur d'Ages)
	m_InteractionSubidData $42 $00 $12 ; $11 Gaspard (le vieux monsieur)
	m_InteractionSubidData $e3 $0c $32 ; $12 la bouteille à la mer (palette 3)
	m_InteractionSubidData $00 $00 $00 ; $13 les coquillages-échos (invisible)
	m_InteractionSubidData $2a $00 $22 ; $14 Brasia, la forgeronne goron
	m_InteractionSubidData $5b $00 $22 ; $15 Pinceau, le peintre
	m_InteractionSubidData $5b $00 $22 ; $16 Pinceau dans le Songe
	m_InteractionSubidData $2a $00 $32 ; $17 un musicien des Cuivres
	m_InteractionSubidData $42 $00 $22 ; $18 le marchand de copies
	m_InteractionSubidData $41 $10 $12 ; $19 Bêche, le fossoyeur (le vieil homme d'Ages)
	m_InteractionSubidData $ec $00 $12 ; $1a Noé (un enfant de Mabe, DX)
	m_InteractionSubidData $ef $00 $12 ; $1b la grand-mère de Noé (dans le Songe ; Grand-mère Ulrira de DX)
	m_InteractionSubidData $ee $00 $32 ; $1c la veuve Marée (Madame Miaou-Miaou de DX)
	m_InteractionSubidData $ed $10 $22 ; $1d le sonneur (Papahl de DX)
	m_InteractionSubidData $00 $00 $00 ; $1e la clé enterrée (invisible)
	m_InteractionSubidData $00 $00 $00 ; $1f la grille de la cathédrale (invisible)
	m_InteractionSubidData $eb $04 $62 ; $20 Tarkin, le père de Marine (son sprite de DX : spr_ballade_tarkin, de dos ; PALH_TARKIN)
	m_InteractionSubidData $f4 $00 $12 ; $21 le Rito égaré (art/ritos.txt)
	m_InteractionSubidData $f4 $04 $22 ; $22 Zéphyr, un petit du peuple des plumes
	m_InteractionSubidData $f4 $04 $22 ; $23 Zéphyr dans le Songe
	m_InteractionSubidData $ee $10 $32 ; $24 un meunier (l'homme du Jeu Branché de DX)
	m_InteractionSubidData $f4 $08 $32 ; $25 Mère Plume
	m_InteractionSubidData $ef $10 $12 ; $26 le roi d'une nuit (endormi ; Richard, le prince de DX)
	m_InteractionSubidData $41 $00 $12 ; $27 le veilleur
	m_InteractionSubidData $ec $10 $12 ; $28 la petite sœur (un enfant de Mabe, DX)
	m_InteractionSubidData $3f $00 $12 ; $29 la chanteuse
	m_InteractionSubidData $ee $00 $22 ; $2a la mère (endormie ; Madame Miaou-Miaou de DX)
	m_InteractionSubidData $ee $10 $22 ; $2b le père (endormi ; l'homme du Jeu Branché de DX)
	m_InteractionSubidData $ef $10 $12 ; $2c le roi dans le Songe
	m_InteractionSubidData $00 $00 $00 ; $2d la porte gelée du palais (invisible)
	m_InteractionSubidData $00 $00 $00 ; $2e le cristal du Songe (invisible)
	m_InteractionSubidData $41 $10 $12 ; $2f un garde endormi debout (le Palais Givré)
	m_InteractionSubidData $00 $00 $00 ; $30 la porte de la Tour Sans-Nuit (invisible)
	m_InteractionSubidData $00 $00 $00 ; $31 la Lune qui tombe (invisible)
	m_InteractionSubidData $00 $00 $00 ; $32 l'escalier d'un étage de la tour (invisible)
	m_InteractionSubidData $00 $00 $00 ; $33 le Sablier retourné (invisible)
	m_InteractionSubidData $00 $00 $00 ; $34 le souffle, dans la Fosse de Bulle (invisible)
	m_InteractionSubidData $e3 $10 $32 ; $35 la Master Sword plantée dans le sable (palette 3)
	m_InteractionSubidData $00 $00 $00 ; $36 Ganon ne craint que la Master Sword (invisible)
	m_InteractionSubidData $00 $00 $00 ; $37 les photos de Cocolint, à l'auberge (invisible)
	m_InteractionSubidData $00 $00 $00 ; $38 les gardes de la Tour : leur couleur, leur cri (invisible)
	m_InteractionSubidData $00 $00 $00 ; $39 le quiz de Marine, à l'auberge (invisible)
	m_InteractionSubidData $e3 $14 $72 ; $3a l'Arbre-Passage (image 5, palette 7 : PALH_PASS_TREE, le vert à lui)
	m_InteractionSubidData $e3 $18 $22 ; $3b Lila endormie (image 6, palette 2 : le rouge)
	m_InteractionSubidData $3e $00 $12 ; $3c Tic, un des jumeaux (le terrain de jeu, 1:20 ; l'enfant d'Ages, comme le jumeau caché du Songe)
	m_InteractionSubidData $3e $00 $12 ; $3d Tac, l'autre jumeau (les mêmes)
	m_InteractionSubidData $e8 $00 $12 ; $3e un jumeau caché, dans le Songe (spr_ballade_grelot, image 0)
	m_InteractionSubidData $e8 $04 $22 ; $3f le vieux cerf-volant (image 1, palette 2 : le rouge)
	m_InteractionSubidData $00 $00 $00 ; $40 Marine dans le Songe de l'île 2 : le jeu de l'oie, le pont-levis (invisible)
	m_InteractionSubidData $e8 $08 $32 ; $41 la vasque du soleil (l'Œil ; image 2, allumée 3 ; palette 3)
	m_InteractionSubidData $e8 $10 $12 ; $42 la vasque de la lune (image 4, allumée 5 ; palette 1)
	m_InteractionSubidData $e4 $18 $32 ; $43 un coquillage-écho du Récif (spr_ballade_gardes image 6, palette 3)
	m_InteractionSubidData $00 $00 $00 ; $44 la tombe de l'entrée du Terrier des Serpents (1:60, invisible)
	m_InteractionSubidData $e9 $00 $32 ; $45 le cristal de soufre (spr_ballade_braise image 0, palette 3)
	m_InteractionSubidData $e9 $04 $32 ; $46 le foyer de la forge (image 1, 2 : scintille ; palette 3)
	m_InteractionSubidData $e9 $0c $22 ; $47 la pierre de lave (image 3, 4 : rougeoie ; palette 2)
	; l'Easter Egg (balladeObjects.easterMirror...) : le miroir de Marine, la porte tournante de DX
	; (spr_ballade_miroir, art/miroir.txt)
	m_InteractionSubidData $ea $00 $62 ; $48 le miroir (image 0, palette 6 : PALH_TERRIER)
	m_InteractionSubidData $00 $00 $00 ; $49 les remerciements, sur l'étagère (invisible)
	m_InteractionSubidData $00 $00 $00 ; $4a le sound test (invisible)
	m_InteractionSubidData $00 $00 $00 ; $4b le music test (invisible)
	m_InteractionSubidData $00 $00 $00 ; $4c le bestiaire : les ennemis figés (invisible)
	m_InteractionSubidData $ed $00 $32 ; $4d le second meunier (le marchand de DX)
	m_InteractionSubidData $00 $00 $00 ; $4e Givrolin : bombes et graines (invisible)
	m_InteractionSubidData $00 $00 $00 ; $4f la Spirale : un pont du ciel (invisible)
	m_InteractionSubidData $00 $00 $00 ; $50 la Spirale : les bombes frappent les cristaux (invisible)
	m_InteractionSubidData $00 $00 $00 ; $51 la tour : Marine propose de sortir (invisible)
	m_InteractionSubidData $00 $00 $00 ; $52 la tour : la Fosse, puis sortir (invisible)
	m_InteractionSubidData $00 $00 $00 ; $53 la progression (le menu, 3e page, B) (invisible)
	m_InteractionSubidData $00 $00 $00 ; $54 l'auberge : Marine envoie Link dormir (invisible)
	m_InteractionSubidData $00 $00 $00 ; $55 un trésor flottant de la Fosse (invisible : il pose INTERAC_TREASURE)
	m_InteractionSubidData $00 $00 $00 ; $56 le bassin de Bulle : Link y saute, la plongée (invisible)
	m_InteractionSubidData $e9 $14 $2f ; $57 l'Insomnis à terre (spr_ballade_braise images 5-6, 32 x 16 ; palette 2, animation $0f)
	m_InteractionSubidData $00 $00 $00 ; $58 un quart de cœur enterré (1:89) (invisible)
	m_InteractionSubidData $00 $00 $00 ; $59 chez Marine : la commode (invisible)
	m_InteractionSubidData $00 $00 $00 ; $5a chez Marine : la jarre (invisible)
	m_InteractionSubidData $00 $00 $00 ; $5b chez Marine : la caisse (invisible)
	m_InteractionSubidData $00 $00 $00 ; $5c chez Marine : la table (invisible)
	m_InteractionSubidData $f0 $00 $30 ; $5d un moulin du Nid des Vents (spr_ballade_moulin, 32 x 32 ; palette 3 ; animations $10 / $11 posées par le code)
	m_InteractionSubidData $00 $00 $00 ; $5e Marine : une vanne, puis un indice (invisible)
	m_InteractionSubidData $f1 $00 $30 ; $5f le coffre du forain à la bombe (le démineur ; son icône : spr_ballade_forain, palette 3 ; animations $12-$14 posées par le code)
	m_InteractionSubidData $f1 $00 $20 ; $60 le coffre au monstre (le Mamono ; le vrai Moblin masqué, palette 2)
	m_InteractionSubidData $f1 $00 $20 ; $61 le coffre au Lynel (le grand huit ; le vrai Lynel, palette 2)
	m_InteractionSubidDataEnd

interactiond4SubidData:
	m_InteractionSubidData $8b $00 $00
	m_InteractionSubidData $8b $0e $71
	m_InteractionSubidData $8b $10 $42
	m_InteractionSubidDataEnd

interactionddSubidData:
	m_InteractionSubidData $6a $00 $00
	m_InteractionSubidData $6a $00 $00
	m_InteractionSubidData $00 $10 $b5
	m_InteractionSubidData $6a $00 $72
	m_InteractionSubidData $6a $00 $72
	m_InteractionSubidDataEnd

interactiondfSubidData:
	m_InteractionSubidData $26 $00 $04
	m_InteractionSubidData $24 $00 $12
	m_InteractionSubidDataEnd
