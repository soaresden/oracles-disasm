; Généré par tools/make_tracker.py (ne pas modifier à la main) : les coffres de la Ballade
; (groupe, salle), pour l'écran de progression (balladeTracker.count).
.define BALLADE_TRACKER_CHESTS 57

progressTrackerChests:
	.db $01, $57
	.db $01, $c1
	.db $01, $13
	.db $04, $3f
	.db $04, $42
	.db $04, $43
	.db $04, $46
	.db $04, $4d
	.db $04, $47
	.db $04, $49
	.db $04, $5b
	.db $04, $5c
	.db $04, $5a
	.db $04, $60
	.db $04, $61
	.db $04, $5f
	.db $04, $b1
	.db $04, $b2
	.db $04, $b0
	.db $04, $af
	.db $04, $ae
	.db $04, $b9
	.db $04, $31
	.db $04, $34
	.db $04, $3a
	.db $04, $3b
	.db $04, $2c
	.db $04, $1e
	.db $04, $1f
	.db $04, $15
	.db $04, $1d
	.db $04, $1c
	.db $04, $17
	.db $04, $19
	.db $04, $1a
	.db $04, $d3
	.db $04, $d6
	.db $05, $c8
	.db $05, $92
	.db $05, $93
	.db $05, $8b
	.db $05, $8e
	.db $05, $8d
	.db $05, $80
	.db $05, $7c
	.db $05, $89
	.db $05, $7f
	.db $05, $b0
	.db $05, $b1
	.db $05, $d1
	.db $05, $d2
	.db $05, $d3
	.db $05, $3a
	.db $05, $40
	.db $05, $3d
	.db $05, $37
	.db $05, $39

; Les quarts de cœur : l'octet, le bit (pris)
.define BALLADE_TRACKER_HEARTS 12

progressTrackerHearts:
	.dw wGroup1RoomFlags+$ac
	.db $80 ; le coffre à la bombe du forain (le démineur en Difficile)
	.dw wGroup5RoomFlags+$ea
	.db $80 ; le coffre au monstre du forain (le Mamono en Dur sans être blessé)
	.dw wGroup5RoomFlags+$ee
	.db $80 ; le coffre au Lynel du forain (le grand huit des Lynels)
	.dw wGroup1RoomFlags+$74
	.db $40 ; la carte au trésor
	.dw wGroup0RoomFlags+$62
	.db $20 ; la grand-mère de Noé (le Songe)
	.dw wGroup1RoomFlags+$b3
	.db $02 ; la chanteuse du Grand Sommeil
	.dw wGroup5RoomFlags+$d2
	.db $20 ; la Fosse de Bulle, à 3 m
	.dw wGroup1RoomFlags+$20
	.db $20 ; Tic et Tac (les cinq cachettes)
	.dw wBoughtShopItems2
	.db $40 ; la boutique de Pépin
	.dw wGroup1RoomFlags+$89
	.db $40 ; enterré au milieu du motif
	.dw wGroup1RoomFlags+$3b
	.db $20 ; la plage noire, derrière les rochers
	.dw wGroup5RoomFlags+$b2
	.db $40 ; le casse-pierres des Gorons
