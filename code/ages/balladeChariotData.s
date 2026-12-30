; Généré par tools/make_chariot.py (ne pas modifier à la main) : le grand huit des Lynels
.define CHARIOT_BLANK $40
.define CHARIOT_DIGITS $42
.define CHARIOT_CROWN $56
.define CHARIOT_FACE $5a
.define CHARIOT_LINE $5e
.define CHARIOT_FLAG $60
.define CHARIOT_START 152

chariotFinish:
	.dw 3961
	.dw 5109
chariotColumns:
	.dw 701
	.dw 804
chariotProgress:
	.db 165 128

; Où est le centre d'une image, par angle (x, y) : un Lynel sur chaque rail, le chariot de Link, Link
chariotOffsets:
	.db $00 $e0 $fa $e1 $f4 $e2 $ee $e5 $e9 $e9 $e5 $ee $e2 $f4 $e1 $fa $e0 $00 $e1 $06 $e2 $0c $e5 $12 $e9 $17 $ee $1b $f4 $1e $fa $1f $00 $20 $06 $1f $0c $1e $12 $1b $17 $17 $1b $12 $1e $0c $1f $06 $20 $00 $1f $fa $1e $f4 $1b $ee $17 $e9 $12 $e5 $0c $e2 $06 $e1
	.db $00 $f8 $fe $f8 $fd $f9 $fc $f9 $fa $fa $f9 $fc $f9 $fd $f8 $fe $f8 $00 $f8 $02 $f9 $03 $f9 $04 $fa $06 $fc $07 $fd $07 $fe $08 $00 $08 $02 $08 $03 $07 $04 $07 $06 $06 $07 $04 $07 $03 $08 $02 $08 $00 $08 $fe $07 $fd $07 $fc $06 $fa $04 $f9 $03 $f9 $02 $f8
	.db $00 $10 $03 $10 $06 $0f $09 $0d $0b $0b $0d $09 $0f $06 $10 $03 $10 $00 $10 $fd $0f $fa $0d $f7 $0b $f5 $09 $f3 $06 $f1 $03 $f0 $00 $f0 $fd $f0 $fa $f1 $f7 $f3 $f5 $f5 $f3 $f7 $f1 $fa $f0 $fd $f0 $00 $f0 $03 $f1 $06 $f3 $09 $f5 $0b $f7 $0d $fa $0f $fd $10
	.db $00 $f9 $ff $f9 $fd $fa $fc $fa $fb $fb $fa $fc $fa $fd $f9 $ff $f9 $00 $f9 $01 $fa $03 $fa $04 $fb $05 $fc $06 $fd $06 $ff $07 $00 $07 $01 $07 $03 $06 $04 $06 $05 $05 $06 $04 $06 $03 $07 $01 $07 $00 $07 $ff $06 $fd $06 $fc $05 $fb $04 $fa $03 $fa $01 $f9
	.db $00 $f0 $fd $f0 $fa $f1 $f7 $f3 $f5 $f5 $f3 $f7 $f1 $fa $f0 $fd $f0 $00 $f0 $03 $f1 $06 $f3 $09 $f5 $0b $f7 $0d $fa $0f $fd $10 $00 $10 $03 $10 $06 $0f $09 $0d $0b $0b $0d $09 $0f $06 $10 $03 $10 $00 $10 $fd $0f $fa $0d $f7 $0b $f5 $09 $f3 $06 $f1 $03 $f0
; Le milieu de l'épée, par angle
chariotSwordOffsets:
	.db $0f $00 $0f $fd $0e $fa $0c $f8 $0b $f5 $08 $f4 $06 $f2 $03 $f1 $00 $f1 $fd $f1 $fa $f2 $f8 $f4 $f5 $f5 $f4 $f8 $f2 $fa $f1 $fd $f1 $00 $f1 $03 $f2 $06 $f4 $08 $f5 $0b $f8 $0c $fa $0e $fd $0f $00 $0f $03 $0f $06 $0e $08 $0c $0b $0b $0c $08 $0e $06 $0f $03
; De combien de quarts de tour le chariot est tourné (45 degrés : pas encore)
chariotQuarters:
	.db 0 0 0 0 0 1 1 1 1 1 1 1 2 2 2 2 2 2 2 2 2 3 3 3 3 3 3 3 0 0 0 0
chariotBgPalettes:
	.dw $1001 $516c $235f $7fff
	.dw $3464 $384e $54ff $76ff
	.dw $3464 $08ee $0e9f $4bdf
	.dw $3464 $4121 $7ac4 $7ff7
	.dw $3464 $48c8 $6e31 $7fff
	.dw $3464 $5567 $7aef $7fff
	.dw $3464 $58df $7f66 $1b7f
	.dw $3464 $7206 $0dfd $475f
chariotObjPalettes:
	.dw $7fff $0000 $22a2 $475f
	.dw $7fff $0000 $107c $237f
	.dw $7fff $0000 $7dc4 $475f
	.dw $7fff $0000 $1b09 $475f
	.dw $7fff $0000 $023f $475f
	.dw $7fff $0000 $143f $475f
	.dw $7fff $195f $7fff $7fff
	.dw $7fff $40a4 $7f12 $7fff

chariot_tiles1:
	.db :chariot_tiles1_0
	.dw chariot_tiles1_0
chariot_path1:
	.db :chariot_path1_0
	.dw chariot_path1_0
	.db :chariot_path1_1
	.dw chariot_path1_1
	.db :chariot_path1_2
	.dw chariot_path1_2
	.db :chariot_path1_3
	.dw chariot_path1_3
	.db :chariot_path1_4
	.dw chariot_path1_4
chariot_map1:
	.db :chariot_map1_0
	.dw chariot_map1_0
	.db :chariot_map1_1
	.dw chariot_map1_1
	.db :chariot_map1_2
	.dw chariot_map1_2
	.db :chariot_map1_3
	.dw chariot_map1_3
	.db :chariot_map1_4
	.dw chariot_map1_4
	.db :chariot_map1_5
	.dw chariot_map1_5
chariot_tiles2:
	.db :chariot_tiles2_0
	.dw chariot_tiles2_0
chariot_path2:
	.db :chariot_path2_0
	.dw chariot_path2_0
	.db :chariot_path2_1
	.dw chariot_path2_1
	.db :chariot_path2_2
	.dw chariot_path2_2
	.db :chariot_path2_3
	.dw chariot_path2_3
	.db :chariot_path2_4
	.dw chariot_path2_4
	.db :chariot_path2_5
	.dw chariot_path2_5
chariot_map2:
	.db :chariot_map2_0
	.dw chariot_map2_0
	.db :chariot_map2_1
	.dw chariot_map2_1
	.db :chariot_map2_2
	.dw chariot_map2_2
	.db :chariot_map2_3
	.dw chariot_map2_3
	.db :chariot_map2_4
	.dw chariot_map2_4
	.db :chariot_map2_5
	.dw chariot_map2_5
	.db :chariot_map2_6
	.dw chariot_map2_6
chariot_link:
	.db :chariot_link_0
	.dw chariot_link_0
	.db :chariot_link_1
	.dw chariot_link_1
