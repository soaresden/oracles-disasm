; Généré par tools/make_music.py depuis music/medley.txt : ne pas éditer à la main.

; .db la musique, la voix du thème (NR51) ; .dw le début ; .dw la première flèche ; .db son titre (l'air de
; balladeMusiques, 512 octets chacun, sur 256), ce que coûte une faute
balladeDanseSongs:
	.db MUS_BALLADE_MEDLEY_1, $22
	.dw $0000
	.dw balladeDanseChart1
	.db $36, $04
	.db MUS_BALLADE_MEDLEY_2, $22
	.dw $04b0
	.dw balladeDanseChart2
	.db $38, $04
	.db MUS_BALLADE_MEDLEY_3, $22
	.dw $087c
	.dw balladeDanseChart3
	.db $24, $04
	.db MUS_BALLADE_MEDLEY_4, $44
	.dw $0d8c
	.dw balladeDanseChart4
	.db $30, $03
	.db MUS_BALLADE_MEDLEY_5, $22
	.dw $11ec
	.dw balladeDanseChart5
	.db $3a, $03
	.db $00, $00
	.dw $169c ; le bouquet : la machine explose

; chanson 1 : berceuse (melodie)
balladeDanseChart1:
	.dw $00f1
	.db 1 ; b4 bas
	.dw $0141
	.db 2 ; d5 haut
	.dw $0169
	.db 0 ; a4 gauche
	.dw $01b9
	.db 0 ; g4 gauche
	.dw $01cd
	.db 0 ; a4 gauche
	.dw $01e1
	.db 1 ; b4 bas
	.dw $0231
	.db 2 ; d5 haut
	.dw $0259
	.db 0 ; a4 gauche
	.dw $02d1
	.db 1 ; b4 bas
	.dw $0321
	.db 2 ; d5 haut
	.dw $0349
	.db 3 ; a5 droite
	.dw $0399
	.db 2 ; g5 haut
	.dw $03c1
	.db 2 ; d5 haut
	.dw $0411
	.db 1 ; c5 bas
	.dw $0425
	.db 1 ; b4 bas
	.dw $0439
	.db 0 ; a4 gauche

; chanson 2 : deesse (melodie)
balladeDanseChart2:
	.dw $051d
	.db 0 ; a4 gauche
	.dw $0589
	.db 1 ; b4 bas
	.dw $059b
	.db 1 ; c5 bas
	.dw $05ad
	.db 2 ; d5 haut
	.dw $05f5
	.db 2 ; g5 haut
	.dw $0619
	.db 3 ; a5 droite
	.dw $0661
	.db 2 ; d5 haut
	.dw $0685
	.db 1 ; b4 bas
	.dw $06cd
	.db 0 ; a4 gauche
	.dw $0739
	.db 2 ; d5 haut
	.dw $075d
	.db 1 ; b4 bas
	.dw $07a5
	.db 0 ; a4 gauche
	.dw $07b7
	.db 0 ; g4 gauche
	.dw $07c9
	.db 0 ; a4 gauche
	.dw $0811
	.db 2 ; d5 haut
	.dw $0835
	.db 1 ; b4 bas

; chanson 3 : tempetes (melodie)
balladeDanseChart3:
	.dw $090d
	.db 0 ; d5 gauche
	.dw $0919
	.db 0 ; f5 gauche
	.dw $0925
	.db 2 ; d6 haut
	.dw $0955
	.db 0 ; d5 gauche
	.dw $0961
	.db 0 ; f5 gauche
	.dw $096d
	.db 2 ; d6 haut
	.dw $099d
	.db 3 ; e6 droite
	.dw $09c1
	.db 3 ; f6 droite
	.dw $09cd
	.db 3 ; e6 droite
	.dw $09d9
	.db 3 ; f6 droite
	.dw $09e5
	.db 3 ; e6 droite
	.dw $09f1
	.db 2 ; c6 haut
	.dw $09fd
	.db 1 ; a5 bas
	.dw $0a2d
	.db 1 ; a5 bas
	.dw $0a45
	.db 0 ; d5 gauche
	.dw $0a5d
	.db 0 ; f5 gauche
	.dw $0a69
	.db 1 ; g5 bas
	.dw $0a75
	.db 1 ; a5 bas
	.dw $0abd
	.db 1 ; a5 bas
	.dw $0ad5
	.db 0 ; d5 gauche
	.dw $0aed
	.db 0 ; f5 gauche
	.dw $0af9
	.db 1 ; g5 bas
	.dw $0b05
	.db 0 ; e5 gauche
	.dw $0b4d
	.db 0 ; d5 gauche
	.dw $0b59
	.db 0 ; f5 gauche
	.dw $0b65
	.db 2 ; d6 haut
	.dw $0b95
	.db 0 ; d5 gauche
	.dw $0ba1
	.db 0 ; f5 gauche
	.dw $0bad
	.db 2 ; d6 haut
	.dw $0bdd
	.db 3 ; e6 droite
	.dw $0c01
	.db 3 ; f6 droite
	.dw $0c0d
	.db 3 ; e6 droite
	.dw $0c19
	.db 3 ; f6 droite
	.dw $0c25
	.db 3 ; e6 droite
	.dw $0c31
	.db 2 ; c6 haut
	.dw $0c3d
	.db 1 ; a5 bas
	.dw $0c6d
	.db 1 ; a5 bas
	.dw $0c85
	.db 0 ; d5 gauche
	.dw $0c9d
	.db 0 ; f5 gauche
	.dw $0ca9
	.db 1 ; g5 bas
	.dw $0cb5
	.db 1 ; a5 bas
	.dw $0ce5
	.db 1 ; a5 bas
	.dw $0cfd
	.db 0 ; d5 gauche

; chanson 4 : gerudo (basse)
balladeDanseChart4:
	.dw $0e6d
	.db 0 ; cs4 gauche
	.dw $0e74
	.db 1 ; fs4 bas
	.dw $0e7b
	.db 3 ; gs4 droite
	.dw $0e82
	.db 2 ; a4 haut
	.dw $0e97
	.db 0 ; cs4 gauche
	.dw $0e9e
	.db 1 ; fs4 bas
	.dw $0ea5
	.db 3 ; gs4 droite
	.dw $0eac
	.db 2 ; a4 haut
	.dw $0edd
	.db 0 ; cs4 gauche
	.dw $0ee4
	.db 1 ; fs4 bas
	.dw $0eeb
	.db 3 ; gs4 droite
	.dw $0ef2
	.db 2 ; a4 haut
	.dw $0f07
	.db 0 ; cs4 gauche
	.dw $0f0e
	.db 1 ; fs4 bas
	.dw $0f15
	.db 3 ; gs4 droite
	.dw $0f1c
	.db 2 ; a4 haut
	.dw $0f4d
	.db 0 ; b3 gauche
	.dw $0f54
	.db 1 ; e4 bas
	.dw $0f5b
	.db 3 ; fs4 droite
	.dw $0f62
	.db 2 ; gs4 haut
	.dw $0f77
	.db 0 ; b3 gauche
	.dw $0f7e
	.db 1 ; e4 bas
	.dw $0f85
	.db 3 ; fs4 droite
	.dw $0f8c
	.db 2 ; gs4 haut
	.dw $0fbd
	.db 1 ; fs4 bas
	.dw $0fc4
	.db 3 ; gs4 droite
	.dw $0fcb
	.db 1 ; fs4 bas
	.dw $0fd2
	.db 0 ; f4 gauche
	.dw $0ff5
	.db 3 ; fs4 droite
	.dw $1003
	.db 3 ; fs4 droite
	.dw $1011
	.db 3 ; fs4 droite
	.dw $101f
	.db 2 ; gs4 haut
	.dw $102d
	.db 0 ; cs4 gauche
	.dw $1034
	.db 1 ; fs4 bas
	.dw $103b
	.db 3 ; gs4 droite
	.dw $1042
	.db 2 ; a4 haut
	.dw $1057
	.db 0 ; cs4 gauche
	.dw $105e
	.db 1 ; fs4 bas
	.dw $1065
	.db 3 ; gs4 droite
	.dw $106c
	.db 2 ; a4 haut
	.dw $109d
	.db 0 ; cs4 gauche
	.dw $10a4
	.db 1 ; fs4 bas
	.dw $10ab
	.db 3 ; gs4 droite
	.dw $10b2
	.db 2 ; a4 haut
	.dw $10c7
	.db 0 ; cs4 gauche
	.dw $10ce
	.db 1 ; fs4 bas
	.dw $10d5
	.db 3 ; gs4 droite
	.dw $10dc
	.db 2 ; a4 haut
	.dw $110d
	.db 0 ; b3 gauche
	.dw $1114
	.db 1 ; e4 bas
	.dw $111b
	.db 3 ; fs4 droite
	.dw $1122
	.db 2 ; gs4 haut
	.dw $1137
	.db 0 ; b3 gauche
	.dw $113e
	.db 1 ; e4 bas
	.dw $1145
	.db 3 ; fs4 droite
	.dw $114c
	.db 2 ; gs4 haut
	.dw $117d
	.db 1 ; fs4 bas
	.dw $118b
	.db 0 ; cs4 gauche
	.dw $1199
	.db 0 ; cs4 gauche
	.dw $11a7
	.db 1 ; gs4 bas
	.dw $11b5
	.db 3 ; cs5 droite
	.dw $11c3
	.db 2 ; gs5 haut
	.dw $11d1
	.db 2 ; cs6 haut
	.dw $11df
	.db 3 ; a5 droite

; chanson 5 : lorule (melodie)
balladeDanseChart5:
	.dw $12dd
	.db 2 ; e5 haut
	.dw $12fb
	.db 0 ; a4 gauche
	.dw $1305
	.db 1 ; b4 bas
	.dw $130f
	.db 3 ; c5 droite
	.dw $1319
	.db 2 ; e5 haut
	.dw $1337
	.db 0 ; a4 gauche
	.dw $1341
	.db 1 ; b4 bas
	.dw $134b
	.db 3 ; c5 droite
	.dw $1355
	.db 1 ; e5 bas
	.dw $1373
	.db 2 ; g5 haut
	.dw $1391
	.db 3 ; fs5 droite
	.dw $13af
	.db 0 ; d5 gauche
	.dw $13b9
	.db 0 ; d5 gauche
	.dw $13c3
	.db 1 ; e5 bas
	.dw $13cd
	.db 2 ; f5 haut
	.dw $13eb
	.db 2 ; f5 haut
	.dw $13f5
	.db 3 ; e5 droite
	.dw $13ff
	.db 1 ; d5 bas
	.dw $1409
	.db 2 ; e5 haut
	.dw $1427
	.db 0 ; a4 gauche
	.dw $1431
	.db 1 ; b4 bas
	.dw $143b
	.db 3 ; c5 droite
	.dw $1445
	.db 1 ; b4 bas
	.dw $1459
	.db 3 ; c5 droite
	.dw $1463
	.db 2 ; d5 haut
	.dw $1477
	.db 2 ; f5 haut
	.dw $1481
	.db 3 ; e5 droite
	.dw $148b
	.db 1 ; d5 bas
	.dw $1495
	.db 0 ; c5 gauche
	.dw $14a9
	.db 1 ; c5 bas
	.dw $14b3
	.db 3 ; d5 droite
	.dw $14bd
	.db 2 ; e5 haut
	.dw $14db
	.db 0 ; a4 gauche
	.dw $14e5
	.db 1 ; b4 bas
	.dw $14ef
	.db 3 ; c5 droite
	.dw $14f9
	.db 2 ; e5 haut
	.dw $1517
	.db 0 ; a4 gauche
	.dw $1521
	.db 1 ; b4 bas
	.dw $152b
	.db 3 ; c5 droite
	.dw $1535
	.db 1 ; e5 bas
	.dw $1553
	.db 2 ; g5 haut
	.dw $1571
	.db 3 ; fs5 droite
	.dw $158f
	.db 0 ; d5 gauche
	.dw $1599
	.db 0 ; d5 gauche
	.dw $15a3
	.db 1 ; e5 bas
	.dw $15ad
	.db 2 ; f5 haut
	.dw $15cb
	.db 2 ; f5 haut
	.dw $15d5
	.db 3 ; e5 droite
	.dw $15df
	.db 1 ; d5 bas
	.dw $15e9
	.db 2 ; e5 haut
	.dw $1607
	.db 0 ; a4 gauche
	.dw $1611
	.db 1 ; b4 bas
	.dw $161b
	.db 3 ; c5 droite
	.dw $1625
	.db 3 ; b4 droite
	.dw $1643
	.db 0 ; gs4 gauche
	.dw $164d
	.db 1 ; a4 bas
	.dw $1657
	.db 3 ; b4 droite
	.dw $1661
	.db 1 ; a4 bas

	.dw $ffff
