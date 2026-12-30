; Généré par tools/make_musiques.py (ne pas modifier à la main) : la liste des musiques
.define MUSIC_COUNT 34
.define MUSIC_SPRITE_BLOCKS 124 ; les tuiles des sprites (blocs de 16 octets)
.define MUSIC_TITLE_BLOCKS 28
.define MUSIC_BLANK $80 ; une tuile vide (banque 0)

; Le ciel et le titre, un air, l'air choisi, l'air qu'on écoute
musicBgPalettes:
	.dw $7b11 $7fff $3084 $3084
	.dw $6df3 $7656 $2043 $1c4e
	.dw $3867 $3867 $477f $167f
	.dw $550c $550c $4fbf $6edf
musicSpritePalettes:
	.dw $0000 $1022 $7fff $1cdd
	.dw $0000 $1022 $16de $43bf
	.dw $0000 $1022 $459c $62df
	.dw $0000 $1022 $1d72 $123f
	.dw $0000 $1022 $2a25 $47b3
	.dw $0000 $1022 $7f32 $7fff
	.dw $0000 $1022 $123f $1cdd
	.dw $0000 $1022 $7fff $5e93

; Le numéro de chaque musique
musicNumbers:
	.db $00 ; Comme d'habitude
	.db $01 ; Écran titre
	.db $44 ; Ballade de la Mouette
	.db $42 ; Île de la Brume
	.db $43 ; L'auberge
	.db $41 ; Phare Éteint
	.db $3d ; Hameau-Grelot
	.db $3b ; Coffre à Jouets
	.db $25 ; Lagune des Serments
	.db $18 ; Récif Murmurant
	.db $26 ; Mont-Braise
	.db $27 ; Les Corons
	.db $17 ; Forge Endormie
	.db $13 ; Île des Échos
	.db $1a ; Cathédrale des Échos
	.db $19 ; Chez Tarkin
	.db $15 ; Nid des Vents
	.db $14 ; Spirale Céleste
	.db $2b ; Chant des Tempêtes
	.db $1c ; Grand Sommeil
	.db $16 ; Palais Givré
	.db $3a ; Tour Sans-Nuit
	.db $2d ; Les gardiens
	.db $2c ; Dark Link
	.db $0b ; Vallée Gerudo
	.db $0c ; Lift Off!
	.db $0a ; Le quiz de Marine
	.db $38 ; Berceuse de Zelda
	.db $3c ; Ballade de la Déesse
	.db $33 ; Lorule Castle
	.db $08 ; Picross de Zelda
	.db $45 ; Veilleur Creux
	.db $2a ; Marine et Zelda
	.db $1d ; Le générique

musicTitleMapFr:
	.db $80 $80 $80 $80 $80 $81 $82 $83 $84 $85 $86 $87 $88 $89 $8a $80 $80 $80 $80 $80
	.db $80 $8b $8c $8d $8e $8f $90 $91 $92 $93 $94 $95 $96 $97 $98 $99 $8d $8e $8b $8c

musicTitleMapEn:
	.db $80 $80 $80 $80 $80 $80 $81 $82 $83 $84 $85 $86 $87 $80 $80 $80 $80 $80 $80 $80
	.db $80 $88 $89 $8a $8b $88 $8c $8d $8e $8f $90 $91 $92 $80 $93 $94 $8a $8b $88 $89

musicTitleMapPt:
	.db $80 $80 $80 $80 $81 $82 $83 $84 $85 $86 $87 $88 $89 $8a $8b $80 $80 $80 $80 $80
	.db $80 $8c $8d $8e $8f $90 $91 $92 $93 $94 $95 $96 $97 $98 $99 $9a $8e $9b $8c $8d

musicTitleMapDe:
	.db $80 $80 $80 $80 $80 $81 $82 $83 $84 $85 $86 $87 $88 $89 $8a $80 $80 $80 $80 $80
	.db $80 $8b $8c $8d $8e $8f $90 $91 $92 $93 $94 $95 $96 $97 $98 $99 $8d $8e $8b $8c

musicTitleMapEs:
	.db $80 $80 $80 $80 $81 $82 $83 $84 $85 $86 $87 $88 $89 $8a $8b $80 $80 $80 $80 $80
	.db $80 $8c $8d $8e $8f $90 $91 $92 $93 $94 $95 $96 $97 $98 $99 $9a $8e $9b $8c $8d

; Les dessins
musicIcons:
	.dw music_maison music_ile9 music_epee music_ile1 music_lit music_ile1 music_ile2 music_coffre
	.dw music_ile3 music_poisson music_ile4 music_lampe music_enclume music_ile5 music_bougie music_raton
	.dw music_ile6 music_spirale music_ocarina music_ile7 music_flocon music_ile8 music_bouclier music_temple
	.dw music_violon music_wagon music_quiz music_ocarina music_harpe music_lorule music_grille music_fantome
	.dw music_coeurs music_etoile
music_maison:
	.db 2
	.db $10 $14 $00 $00
	.db $10 $1c $02 $00
music_ile9:
	.db 4
	.db $10 $14 $04 $00
	.db $10 $14 $06 $03
	.db $10 $1c $08 $03
	.db $10 $1c $0a $07
music_epee:
	.db 2
	.db $10 $14 $0c $07
	.db $10 $1c $0e $07
music_ile1:
	.db 2
	.db $10 $14 $10 $00
	.db $10 $1c $10 $20
music_lit:
	.db 2
	.db $10 $14 $12 $00
	.db $10 $1c $14 $00
music_ile2:
	.db 2
	.db $10 $14 $16 $01
	.db $10 $1c $18 $01
music_coffre:
	.db 2
	.db $10 $14 $1a $03
	.db $10 $1c $1a $23
music_ile3:
	.db 2
	.db $10 $14 $1c $02
	.db $10 $1c $1c $22
music_poisson:
	.db 2
	.db $10 $14 $1e $06
	.db $10 $1c $20 $03
music_ile4:
	.db 2
	.db $10 $14 $22 $03
	.db $10 $1c $24 $03
music_lampe:
	.db 2
	.db $10 $14 $26 $01
	.db $10 $1c $26 $21
music_enclume:
	.db 2
	.db $10 $14 $28 $07
	.db $10 $1c $2a $07
music_ile5:
	.db 2
	.db $10 $14 $2c $04
	.db $10 $1c $2e $04
music_bougie:
	.db 2
	.db $10 $14 $30 $00
	.db $10 $1c $30 $20
music_raton:
	.db 2
	.db $10 $14 $32 $07
	.db $10 $1c $32 $27
music_ile6:
	.db 2
	.db $10 $14 $34 $05
	.db $10 $1c $36 $05
music_spirale:
	.db 2
	.db $10 $14 $38 $05
	.db $10 $1c $3a $05
music_ocarina:
	.db 2
	.db $10 $14 $3c $05
	.db $10 $1c $3e $05
music_ile7:
	.db 2
	.db $10 $14 $40 $05
	.db $10 $1c $42 $05
music_flocon:
	.db 2
	.db $10 $14 $44 $05
	.db $10 $1c $44 $25
music_ile8:
	.db 2
	.db $10 $14 $46 $00
	.db $10 $1c $48 $00
music_bouclier:
	.db 2
	.db $10 $14 $4a $05
	.db $10 $1c $4c $05
music_temple:
	.db 2
	.db $10 $14 $4e $07
	.db $10 $1c $50 $07
music_violon:
	.db 2
	.db $10 $14 $52 $03
	.db $10 $1c $54 $03
music_wagon:
	.db 2
	.db $10 $14 $56 $00
	.db $10 $1c $58 $00
music_quiz:
	.db 2
	.db $10 $14 $5a $01
	.db $10 $1c $5c $01
music_harpe:
	.db 2
	.db $10 $14 $5e $01
	.db $10 $1c $60 $01
music_lorule:
	.db 2
	.db $10 $14 $62 $01
	.db $10 $1c $64 $01
music_grille:
	.db 4
	.db $10 $14 $66 $00
	.db $10 $14 $68 $01
	.db $10 $1c $6a $00
	.db $10 $1c $6c $01
music_fantome:
	.db 2
	.db $10 $14 $6e $07
	.db $10 $1c $6e $27
music_coeurs:
	.db 2
	.db $10 $14 $70 $02
	.db $10 $1c $72 $02
music_etoile:
	.db 2
	.db $10 $14 $74 $01
	.db $10 $1c $74 $21
music_cadre:
	.db 4
	.db $0d $11 $76 $06
	.db $0d $1f $76 $26
	.db $13 $11 $76 $46
	.db $13 $1f $76 $66
music_note:
	.db 1
	.db $12 $09 $78 $01
music_bas:
	.db 1
	.db $15 $9e $7a $03
music_haut:
	.db 1
	.db $0c $9e $7a $43
