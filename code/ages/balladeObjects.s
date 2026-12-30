; ==================================================================================================
; BALLADE: INTERAC_BALLADE_OBJECT ($ed), les objets de nos îles. Un seul numéro d'interaction (la
; banque $10 est presque pleine), le sous-type choisit l'objet. Leurs images : spr_ballade_objects
; (art/objets.txt), image n = tuiles 4n à 4n+3 (interactionedSubidData).
;
; @subid_00{Le Bateau-Rondin, au ponton de chaque île : A -> Marine lit le vent, on choisit l'île}
; @subid_01{Invisible : Marine parle la première fois qu'on entre dans la salle (@arrivalTexts)}
; @subid_02{Invisible : les parties sauvées après le chapitre 1 de la v1.0/1.1 : Marine lit le vent}
; @subid_03{Le grelot de la grotte de la Boîte : une bombe le fait sonner, un pont apparaît}
; @subid_04{Lila (sa maison, 3:21) : elle a perdu Sire Bouchon ; quand on le lui rend, elle s'endort}
; @subid_05{Lila dans son rêve (2:21)}
; @subid_06{Le Coffre à Jouets, dans le rêve de Lila : l'entrée du donjon 2}
; @subid_07{Invisible, à l'auberge : plus rien (il donnait le Carnet des Rêves)}
; @subid_08{Invisible, l'antichambre du donjon 2 : l'essence apparaît quand le boss est vaincu}
; @subid_09{Invisible, l'entrée d'un donjon : en arrivant par l'arche du bas, le donjon s'initialise
;           et son nom s'affiche (comme INTERAC_DUNGEON_STUFF $00, qui ne marche qu'au chargement)}
; @subid_0a{Invisible : la fin d'un chapitre (chez Lila, puis la place du Grelot ; @endings)}
; @subid_0b{Un enfant de la place du Grelot (avant / après le Coffre à Jouets)}
; @subid_0c{Un autre enfant de la place du Grelot}
; @subid_0d{Mme Bonnet, la maîtresse (l'école)}
; @subid_0e{Héloïse (la Lagune, 3:23 ; avant / après le Récif Murmurant)}
; @subid_0f{Bulle, la monitrice du club de plongée (3:24) ; après le Récif : sa planche de surf}
; @subid_10{Le facteur des bouteilles (la plage des bouteilles, 1:35)}
; @subid_11{Gaspard (3:23) : la bouteille contre les Palmes de Zora}
; @subid_12{La bouteille à la mer, sur l'îlot de la lagune (1:15, 0:15)}
; @subid_13{Invisible : les coquillages-échos du Récif Murmurant (5:39)}
; @subid_14{Brasia, la forgeronne goron (Mont-Braise, 1:2a) : le tableau contre le Bracelet de force}
; @subid_15{Pinceau, le peintre (1:19, dans le Réel) : il lui faut trois couleurs ($44-$46)}
; @subid_16{Pinceau dans le Songe (0:19) : avec les trois couleurs, il peint la mer et donne le tableau}
; @subid_17{Un musicien des Cuivres, la fanfare goron (1:2a)}
; @subid_18{Le marchand de copies (1:3a)}
; @subid_19{Bêche, le fossoyeur (l'île des Échos, 3:25) : la Pelle}
; @subid_1a{Noé, l'enfant de la place du silence (1:62)}
; @subid_1b{La grand-mère de Noé, dans le Songe (0:62) : où est la clé ; le quart de cœur}
; @subid_1c{La veuve Marée, sur son rocher (1:74)}
; @subid_1d{Le sonneur (la chapelle, 1:63)}
; @subid_1e{Invisible : la clé de la cathédrale enterrée (1:64) ; la Pelle la déterre}
; @subid_1f{Invisible : la grille de la cathédrale des Échos (1:42) ; la clé l'ouvre}
; (...)
; @subid_26{Le roi d'une nuit, endormi (l'île du Grand Sommeil, 1:d2)}
; @subid_27{Le veilleur (3:27) : le Lance-Graines}
; @subid_28{La petite sœur (3:28), la seule réveillée de sa famille}
; @subid_29{La chanteuse (3:29) : la Clochette d'Aube la réveille ; un quart de cœur}
; @subid_2a{La mère, endormie (3:28)}
; @subid_2b{Le père, endormi (3:28)}
; @subid_2c{Le roi dans le Songe (0:d2) : il dit où frapper le cristal}
; @subid_2d{Invisible : la porte gelée du Palais Givré (1:b2)}
; @subid_2e{Libre}
; @subid_2f{Un garde endormi debout (le Palais Givré) : la Clochette d'Aube le réveille, il s'en va}
; @subid_30{Invisible : la porte de la Tour Sans-Nuit (1:c9) : Marine chante les sept couplets}
; @subid_31{Invisible : la Lune qui tombe (5:c1) : quatre torches allumées peu de temps ; l'escalier}
; @subid_32{Invisible : l'escalier d'un étage de la tour, quand l'étage est vaincu (plus d'ennemis)}
; @subid_33{Invisible : le Sablier retourné (le temps arrêté, puis les coups en crescendo)}
; @subid_34{Invisible : le souffle, dans la Fosse de Bulle (les cœurs se vident ; la profondeur permise)}
; @subid_35{La Master Sword, au fond de la Fosse de Bulle (5:d7, 8 m)}
; @subid_36{Invisible : Ganon (5:c7) ne craint que la Master Sword}
; @subid_37{Invisible, à l'auberge du Songe (2:9e) : après le chapitre 5, Marine fouille les poches de Link, les photos}
; @subid_38{Invisible, le 4F de la Tour (5:c8) : les Veilleurs en fantômes ; vu : « LIIINK! »}
; @subid_39{Invisible, à l'auberge du Songe (2:9e) : après les photos, le quiz de Marine sur Cocolint}
; @subid_3a{L'Arbre-Passage, au cœur de chaque île : comme le Bateau-Rondin, sans la mer}
; @subid_3b{Lila endormie dans son lit (3:21), après Sire Bouchon, avant le Coffre à Jouets}
; @subid_3c{Tic, un des jumeaux (le terrain de jeu, 1:20) : le cache-cache du Songe, le quart de cœur}
; @subid_3d{Tac, l'autre jumeau}
; @subid_3e{Un jumeau caché, dans le Songe de l'île 2 (cinq salles : twinRooms)}
; @subid_3f{Le vieux cerf-volant (1:01, 0:01) : coincé dans le Réel ; il parle dans le Songe}
; @subid_40{Invisible, le Songe de l'île 2 : Marine parle du jeu de l'oie (0:11), du pont-levis (0:13)}
; @subid_41{La vasque du soleil (l'Œil, 1:c8 et 0:c8) : une graine de feu l'allume, dans le Réel}
; @subid_42{La vasque de la lune (1:ca et 0:ca) : une graine de feu l'allume, dans le Songe}
; @subid_43{Un coquillage-écho du Récif (5:39) : le dessin, sur la case que regarde echoShells}
; @subid_45{Le cristal de soufre, au milieu de la source chaude (1:1b) : le jaune de Pinceau}
; @subid_46{Le foyer de la forge de Brasia (1:2a) : le Boomerang en rapporte une braise (l'orange)}
; @subid_47{La pierre de lave, sur l'îlot de la coulée du belvédère (1:2c) : le rouge}
; @subid_4f{Invisible, la Spirale Céleste : un pont qui se déploie case par case (Y = le pont)}
; @subid_50{Invisible, la Spirale Céleste : une bombe qui explose contre un cristal le frappe}
; @subid_51{Invisible : devant Ganon sans la Master Sword (Select), Marine casse le 4e mur}
; @subid_52{Invisible : la même, au premier coup sur Ganon (TX_5ae5 : Sauvegarder et Quitter)}
; @subid_53{(libre)}
; @subid_55{Un trésor flottant de la Fosse de Bulle (rubis à 2 m et 4 m, quart de cœur à 3 m)}
; @subid_56{Invisible : le bassin de Bulle (3:24) ; Link y saute : la plongée dans la Fosse}
; @subid_57{L'Insomnis à terre, agonisant (5:cc) : Marine le frappe, il meurt}
; @subid_58{Invisible : un quart de cœur enterré au milieu du motif de 1:89 ; la Pelle le déterre}
; @subid_59{Invisible, chez Marine (3:2a) : clins d'œil à Link's Awakening, A devant un meuble ($59-$5c)}
; @subid_5d{Un moulin à vent du Nid des Vents (1:66, 32 x 32) : ses ailes tournent après le chapitre 6}
; @subid_5e{Invisible : Marine (Select) fait une vanne, puis donne un indice selon la progression}
; @subid_5f{Les coffres du forain, sur sa plage : $5f la bombe (le démineur), $60 le monstre (le Mamono),
;          $61 le Lynel (le grand huit)}
; @subid_62{Invisible, l'entrée de la Tour (5:c0) : Link assommé, Marine emportée ; la herse ; l'escalier du 6F}
; @subid_63{Invisible, le cachot (5:a0) : le réveil ; le passage vers l'étage où Link a été pris}
; @subid_64{Invisible, sur un coffre des objets confisqués (la Tour) : il rend son groupe d'objets}
; @subid_65{Invisible, le 6F (5:cc) : la porte de Ganon s'ouvre quand l'Insomnis est battu}
; ==================================================================================================

;;
main:
	ld e,Interaction.subid
	ld a,(de)
	rst_jumpTable
	.dw raft
	.dw arrivalTalk
	.dw windCatchUp
	.dw bell
	.dw lila
	.dw dreamLila
	.dw toyChest
	.dw carnetCatchUp
	.dw essenceSpawner
	.dw dungeonEntrance
	.dw chapterEnding
	.dw villager
	.dw villager
	.dw villager
	.dw villager
	.dw surfInstructor
	.dw villager
	.dw gaspard
	.dw bottle
	.dw echoShells
	.dw brasia
	.dw painter
	.dw dreamPainter
	.dw villager
	.dw villager
	.dw gravedigger
	.dw villager
	.dw grandma
	.dw villager
	.dw villager
	.dw buriedKey
	.dw cathedralGate
	.dw tarkin
	.dw villager
	.dw villager
	.dw villager
	.dw villager
	.dw motherPlume
	.dw sleeper
	.dw watchman
	.dw villager
	.dw singer
	.dw sleeper
	.dw sleeper
	.dw villager
	.dw frozenGate
	.dw interactionDelete ; $2e libre
	.dw standingSleeper
	.dw towerDoor
	.dw moonTorches
	.dw floorStairs
	.dw sablier
	.dw fosseAir
	.dw masterSword
	.dw ganonGuard
	.dw photoScene
	.dw ghostVeil
	.dw marineQuiz
	.dw passTree
	.dw sleepingLila
	.dw twins
	.dw twins
	.dw hidingTwin
	.dw kite
	.dw dreamComment
	.dw brazier
	.dw brazier
	.dw echoShellSprite
	.dw terrierTomb
	.dw sulphurCrystal
	.dw forgeHearth
	.dw lavaStone
	.dw easterMirror
	.dw easterThanks
	.dw easterJukebox
	.dw easterJukebox
	.dw easterBestiary
	.dw villager
	.dw bossSupplies
	.dw skyBridge
	.dw bombCrystal
	.dw ganonEscape
	.dw ganonEscape
	.dw interactionDelete
	.dw inviteDream
	.dw fosseTreasure
	.dw fossePool
	.dw insomnis
	.dw buriedHeart
	.dw marineWink
	.dw marineWink
	.dw marineWink
	.dw marineWink
	.dw windmill
	.dw marineChat
	.dw forainChest
	.dw forainChest
	.dw forainChest
	.dw prisonKidnap
	.dw prisonCell
	.dw prisonChest
	.dw prisonTop


; La Tour Sans-Nuit, Link prisonnier : code/ages/balladePrison.s (sa propre section)
prisonKidnap:
	jpab balladePrison.kidnap
prisonCell:
	jpab balladePrison.prisonCell
prisonChest:
	jpab balladePrison.prisonChest
prisonTop:
	jpab balladePrison.towerTop


;;
; hl = Marine humaine (INTERAC_BALLADE_NPC $07, dans l'auberge du Songe) ; nz : elle n'est pas là
findHumanMarine:
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp INTERAC_BALLADE_NPC
	jr nz,+
	inc l
	ld a,(hl)
	cp $07
	ret z
+
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-
	or a
	ret

;;
; Une boîte de collision (pour parler à l'objet avec A) : 16 pixels de haut, 40 de large (le
; Bateau-Rondin flotte à coté du ponton, on lui parle depuis les planches)
setCollisionRadii:
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$08
	inc l
	ld (hl),$14
	ret

;;
; Attendre la fin de l'arrivée dans la salle (une boîte de texte ouverte avant serait refusée)
; @param[out]	zflag	nz tant que la salle n'est pas prête
waitRoomReady:
	ld a,(wPaletteThread_mode)
	or a
	ret nz
	ld a,(wScrollMode)
	cpl
	and $01
	ret


; ==================================================================================================
; Marine parle la première fois qu'on entre (subid $01) : le texte de la salle dans @arrivalTexts,
; drapeau $40 de la salle ; elle peut aussi apprendre quelque chose (un drapeau global).
; ==================================================================================================
arrivalTalk:
	; Link prisonnier dans la Tour : Marine est en cage, elle ne parle pas ; ni plus tard, quand il repasse dans une
	; salle qu'il a finie sans elle
	ld a,GLOBALFLAG_BALLADE_PRISON
	call checkGlobalFlag
	jr z,+
	call @talkFlag
	call getThisRoomFlags
	or b
	ld (hl),a
	jp interactionDelete
+
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@waitText
	call waitRoomReady
	ret nz
	; Le nom du donjon s'affiche peut-être (l'entrée de la Cathédrale) : Marine parle après
	; (quelques images d'attente : le nom n'est pas encore ouvert à la première)
	ld e,Interaction.counter2
	ld a,(de)
	cp 8
	jr nc,+
	inc a
	ld (de),a
	ret
+
	ld a,(wTextIsActive)
	or a
	ret nz
	call @talkFlag
	call getThisRoomFlags
	and b
	jp nz,interactionDelete
	ld a,(hl)
	or b
	ld (hl),a
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld a,(wActiveGroup)
	ld b,a
	ld a,(wActiveRoom)
	ld c,a
	ld hl,@arrivalTexts
-
	ldi a,(hl)
	cp $ff
	jr z,@noText
	cp b
	jr nz,+
	ld a,(hl)
	cp c
	jr nz,+
	inc hl
	ldi a,(hl)
	ld c,a
	ld b,>TX_5a00
	; Ce que Marine apprend en le disant (un drapeau global, $ff = rien ; $fe : rien, et le texte est
	; dans le groupe $5b)
	ld a,(hl)
	cp $ff
	jp z,showText
	cp $fe
	jr nz,++
	inc b
	jp showText
++
	push bc
	call setGlobalFlag
	pop bc
	jp showText
+
	inc hl
	inc hl
	inc hl
	jr -

@waitText:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	jp interactionDelete

; Le drapeau de la salle qui dit « Marine a déjà parlé » : $40, sauf là où un autre objet s'en sert
; déjà ($80 alors) : sinon, en revenant, le grelot sonnait tout seul, la clé de la cathédrale
; n'était plus sous la tombe, le garde endormi de la Tour avait disparu.
; (tools/check_flags.py vérifie que deux objets d'une salle ne partagent pas leur drapeau)
; @param[out]	b	Le masque du drapeau
@talkFlag:
	ld a,(wActiveGroup)
	ld b,a
	ld a,(wActiveRoom)
	ld c,a
	ld hl,@otherFlagRooms
-
	ldi a,(hl)
	cp $ff
	jr z,+
	cp b
	ldi a,(hl)
	jr nz,-
	cp c
	jr nz,-
	ld b,$80
	ret
+
	ld b,$40
	ret

@otherFlagRooms:
	.db $05, $b0 ; le grelot de la grotte de la Boîte
	.db $04, $34 ; le grelot du Coffre à Jouets
	.db $01, $64 ; la clé enterrée du cimetière
	.db $05, $c9 ; le garde endormi du 4F
	.db $ff

; groupe, salle, texte (groupe $5a), drapeau global mis à 1 ($ff = aucun)
; Pas de texte pour cette salle : on rend la main (sinon tout reste gelé)
@noText:
	xor a
	ld (wDisabledObjects),a
	jp interactionDelete

@arrivalTexts:
	.db $01, $31, <TX_5a55, $ff ; Hameau-Grelot, la jetée
	.db $01, $32, <TX_5a57, $ff ; devant la falaise de la grotte de la Boîte
	.db $05, $b0, <TX_5a56, GLOBALFLAG_BALLADE_MARINE_BOMB ; la grotte : Marine porte les bombes
	.db $04, $34, <TX_5a62, $ff ; le Coffre à Jouets : encore un grelot
	.db $04, $3b, <TX_5b76, $fe ; le Coffre à Jouets : le cube qui roule
	.db $04, $b2, <TX_5b77, $fe ; la Forge : le cœur gelé, d'un seul trait
	.db $05, $7c, <TX_5b7d, $fe ; la Cathédrale : le bouton et le diamant
	.db $04, $2b, <TX_5a63, $ff ; Pantin-Sans-Fil menace, Marine répond
	.db $01, $24, <TX_5a70, $ff ; la Lagune des Serments, le ponton
	.db $05, $b1, <TX_5a7a, $ff ; la grotte des amoureux
	.db $01, $36, <TX_5a7b, $ff ; devant le Récif Murmurant
	.db $01, $38, <TX_5a80, $ff ; Mont-Braise, le ponton
	.db $01, $70, <TX_5a90, $ff ; l'île des Échos, le ponton
	.db $01, $64, <TX_5a91, $ff ; le cimetière de l'est : la tombe fleurie
	.db $05, $aa, <TX_5a9e, $ff ; la Cathédrale des Échos : les Veilleurs
	.db $05, $7b, <TX_5a9f, $ff ; le chœur : l'escalier vers le souvenir
	.db $01, $75, <TX_5aad, $ff ; le Nid des Vents, le courant ascendant
	.db $01, $57, <TX_5aae, $ff ; le pont de nuages : dans le Songe, rien ne tombe
	.db $04, $3c, <TX_5ab8, $ff ; la Spirale Céleste : ne pas regarder en bas
	.db $04, $44, <TX_5a1e, $ff ; le cristal emmuré : elle, elle vole
	.db $04, $49, <TX_5a1f, $ff ; la salle secrète
	.db $04, $54, <TX_5ab9, $ff ; l'Ombre de Marine, Marine lui répond
	.db $01, $d1, <TX_5abc, $ff ; l'île du Grand Sommeil, le ponton
	.db $01, $b2, <TX_5acd, $ff ; le Palais Givré : la porte gelée
	.db $04, $55, <TX_5ace, $ff ; le Palais Givré, l'entrée : ça glisse
	.db $04, $64, <TX_5ad1, $ff ; Givrolin menace, Marine répond
	.db $01, $d9, <TX_5ad4, $ff ; l'Œil de l'Insomnis, le ponton
	.db $05, $c0, <TX_5ad8, $ff ; la Tour Sans-Nuit, l'entrée : un battement
	.db $05, $c1, <TX_5ad9, $ff ; 1F : la lune tombe
	.db $05, $c4, <TX_5ada, $ff ; 2F : Dark Link
	.db $05, $c7, <TX_5adb, $ff ; 3F : Ganon
	.db $05, $f5, <TX_5adb, $ff ; 3F : Ganon (il pose son arène, 5:f5, à la place de 5:c7)
	.db $05, $c8, <TX_5aed, $ff ; 4F : dans le noir, trois torches
	.db $05, $c9, <TX_5adc, $ff ; 4F : le gouffre dans le noir
	.db $ff


; ==================================================================================================
; Rattrapage (subid $02) : une partie sauvée après la fin du chapitre 1 de la v1.0/1.1 n'a pas vu
; Marine lire le vent. Si l'essence du Phare est là mais pas encore le Bateau-Rondin, et qu'aucun
; tour du village n'est en cours : Marine lit le vent (TX_5a54), le radeau est prêt.
; ==================================================================================================
windCatchUp:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@waitText
	call waitRoomReady
	ret nz
	ld a,(wEssencesObtained)
	rrca
	jp nc,interactionDelete
	ld a,(wBalladeEnding)
	or a
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_RAFT
	call checkGlobalFlag
	jp nz,interactionDelete
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld bc,TX_5a54
	jp showText

@waitText:
	ld a,(wTextIsActive)
	or a
	ret nz
	call setChapter2Flags
	xor a
	ld (wDisabledObjects),a
	jp interactionDelete

;;
; Le Bateau-Rondin est prêt et Hameau-Grelot repéré (aussi appelé par le script de fin du chapitre 1)
setChapter2Flags:
	ld a,GLOBALFLAG_BALLADE_RAFT
	call setGlobalFlag
	ld a,GLOBALFLAG_BALLADE_ISLAND2
	jp setGlobalFlag


; ==================================================================================================
; Le Bateau-Rondin (subid $00). Il n'est là qu'une fois réparé (GLOBALFLAG_BALLADE_RAFT, à la fin
; du chapitre 1). A devant lui : le menu de voyage (balladeVoyage.s) avec les îles déjà repérées (elles
; se découvrent dans l'ordre : GLOBALFLAG_BALLADE_ISLAND2, 3...), puis on part : fondu, et Link
; arrive sur le ponton de l'île choisie.
; ==================================================================================================
raft:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @state0
	.dw @state1
	.dw @state2
	.dw @state3

@state0:
	ld a,GLOBALFLAG_BALLADE_RAFT
	call checkGlobalFlag
	jp z,interactionDelete
	call interactionInitGraphics
	call interactionIncState
	call setCollisionRadii
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisible82

; Il attend que Link appuie sur A devant lui
@state1:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	; Le menu de voyage, en plein écran (code/ages/balladeVoyage.s) : les îles repérées (var38), celle
	; où l'on est (var39)
	call countDiscoveredIslands
	cp $08
	jr c,+
	; (après la fin : aussi l'île de Marine)
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	ld a,$08
	jr z,+
	inc a
+
	ld e,Interaction.var38
	ld (de),a
	call findCurrentIsland
	ld e,Interaction.var39
	ld (de),a
	ld a,d
	ld (wcbaa+1),a
	ld a,MENU_BALLADE_VOYAGE
	jp openMenu

; Le menu est refermé : l'île (0 = la Brume), ou $ff (B : on reste)
@state2:
	ld a,(wOpenedMenuType)
	or a
	ret nz
	ld e,Interaction.var38
	ld a,(de)
	inc a
	jr z,@stay
	dec a

; @param	a	L'île choisie (0 = la Brume)
@chosen:
	push af
	call findCurrentIsland
	ld b,a
	pop af
	cp b
	jr nz,@go
	; On y est déjà
	call @stay
	ld bc,TX_5a53
	jp showText

@stay:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	xor a
	ld (wDisabledObjects),a
	ret

@go:
	ld b,a
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	ld a,b
	; Destination : groupe, salle, case de la ligne (île) de @jetties (ou de @trees : par l'arbre)
	ld hl,jetties
	ld c,SND_SPLASH
	ld e,Interaction.subid
	ld a,(de)
	cp $3a
	jr nz,+
	ld hl,trees
	ld c,SND_TELEPORT
	ld a,(wBalladeTreeArrival)
	or $01
	ld (wBalladeTreeArrival),a
+
	ld a,b
	add a
	add b
	rst_addAToHl
	ldi a,(hl)
	or $80
	ld (wWarpDestGroup),a
	ldi a,(hl)
	ld (wWarpDestRoom),a
	ld a,(hl)
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld (wDisabledObjects),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ld a,c
	jp playSound

@state3:
	ret


;;
; @param[out]	a	Nombre d'îles repérées (la Brume comprise)
countDiscoveredIslands:
	ld c,$01
	ld b,GLOBALFLAG_BALLADE_ISLAND2
-
	ld a,b
	push bc
	call checkGlobalFlag
	pop bc
	jr z,+
	inc c
	inc b
	ld a,b
	cp GLOBALFLAG_BALLADE_ISLAND8+1
	jr c,-
+
	ld a,c
	ret

;;
; @param[out]	a	L'île où l'on est (0 = la Brume), d'après la salle du ponton ou de l'arbre
findCurrentIsland:
	ld a,(wActiveRoom)
	ld c,a
	ld hl,jetties+1
	call @scan
	ret nc
	ld hl,trees+1
	call @scan
	ret nc
	xor a
	ret

; @param[out]	cflag	Pas trouvée (sinon a = l'île)
@scan:
	ld b,$00
-
	ld a,(hl)
	cp c
	jr z,+
	inc hl
	inc hl
	inc hl
	inc b
	ld a,b
	cp $09
	jr c,-
	scf
	ret
+
	ld a,b
	or a
	ret

; Le ponton de chaque île : groupe, salle (unique : sert aussi à savoir où l'on est), case d'arrivée
jetties:
	.db $01, $99, $43 ; 1. la Brume (le Ponton)
	.db $01, $31, $43 ; 2. Hameau-Grelot (la jetée)
	.db $01, $24, $33 ; 3. la Lagune des Serments (le ponton)
	.db $01, $38, $44 ; 4. Mont-Braise (le ponton)
	.db $01, $70, $44 ; 5. l'île des Échos (le ponton)
	.db $01, $75, $44 ; 6. le Nid des Vents (le courant ascendant)
	.db $01, $d1, $44 ; 7. l'île du Grand Sommeil (le ponton)
	.db $01, $d9, $44 ; 8. l'Œil de l'Insomnis (le ponton)
	.db $01, $6b, $44 ; 9. le Nid de la Mouette, l'île de Marine (après la fin ; le ponton)

; L'Arbre-Passage de chaque île (au cœur de l'île) : groupe, salle (unique), case juste sous l'arbre
trees:
	.db $01, $9b, $24 ; 1. Île de la Brume
	.db $01, $11, $33 ; 2. Hameau-Grelot
	.db $01, $07, $52 ; 3. Lagune des Serments
	.db $01, $2a, $62 ; 4. Mont-Braise
	.db $01, $52, $67 ; 5. Île des Échos
	.db $01, $67, $31 ; 6. Nid des Vents
	.db $01, $b1, $37 ; 7. Île du Grand Sommeil
	.db $01, $d9, $32 ; 8. Œil de l'Insomnis
	.db $01, $6c, $43 ; 9. Nid de la Mouette


; ==================================================================================================
; L'Arbre-Passage (subid $3a), au cœur de chaque île (story/salles/objets.txt ; @trees ci-dessus) :
; il fait comme le Bateau-Rondin (A devant lui : le menu de voyage), sans la mer :
; on arrive sous l'arbre de l'île choisie, qui dit son numéro et son nom (TX_5b41 + île).
; ==================================================================================================
passTree:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	; son vert à lui (la palette 0 est celle de la tunique de Link : l'Anneau Caméléon la recolore)
	ld a,PALH_PASS_TREE
	call loadPaletteHeader
	; (un vrai arbre : on ne passe pas au travers ; île 3) : la boîte d'un arbre, pas celle
	; du radeau (40 pixels de large)
	call raft
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	ret
+
	; son vert, remis de temps en temps : le jeu recharge parfois les palettes des sprites
	push af
	ld a,(wFrameCounter)
	and $3f
	jr nz,++
	ld a,(wPaletteThread_mode)
	or a
	jr nz,++
	push de
	ld a,PALH_PASS_TREE
	call loadPaletteHeader
	pop de
++
	call objectPreventLinkFromPassing
	pop af
	cp $01
	jp nz,raft
	ld hl,wBalladeTreeArrival
	bit 0,(hl)
	jp z,raft
	call waitRoomReady
	ret nz
	ld hl,wBalladeTreeArrival
	res 0,(hl)
	call findCurrentIsland
	add <TX_5b41
	ld c,a
	ld b,>TX_5b41
	jp showText


; ==================================================================================================
; Le grelot (subid $03) : une bombe qui explose tout près le fait sonner, et un pont apparaît
; (@bridges : les cases de la salle). Le drapeau $40 de la salle s'en souvient. Au-dessus d'un
; gouffre, seule Marine peut y porter une bombe (Select en tenant la bombe).
; ==================================================================================================
bell:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @state0
	.dw @state1
	.dw @state2

@state0:
	call interactionInitGraphics
	call interactionIncState
	call objectMarkSolidPosition
	call objectSetVisible82
	call getThisRoomFlags
	bit 6,(hl)
	ret z
	call interactionIncState
	jp @makeBridge

; Une bombe en train d'exploser, à moins de 24 pixels ?
@state1:
	call @sparkle
	ld h,FIRST_ITEM_INDEX
@nextItem:
	ld l,Item.enabled
	ld a,(hl)
	or a
	jr z,@skip
	inc l
	ld a,(hl)
	cp ITEM_BOMB
	jr nz,@skip
	ld l,Item.var2f
	bit 4,(hl)
	jr z,@skip
	ld l,Item.yh
	ld e,Interaction.yh
	ld a,(de)
	sub (hl)
	add 24
	cp 49
	jr nc,@skip
	ld l,Item.xh
	ld e,Interaction.xh
	ld a,(de)
	sub (hl)
	add 24
	cp 49
	jr c,@ring
@skip:
	inc h
	ld a,h
	cp LAST_ITEM_INDEX+1
	jr c,@nextItem
	ret

@ring:
	call interactionIncState
	call getThisRoomFlags
	set 6,(hl)
	ld a,SND_PIRATE_BELL
	call playSound
	call @makeBridge
	ld a,SND_SOLVEPUZZLE
	jp playSound

@state2:
	ret

; Tant qu'il n'a pas sonné, une petite étincelle chaque seconde : sur le grelot s'il est à l'écran,
; sinon au bord de l'écran, de son côté (on ne savait pas où il était, dans les grandes
; salles qui défilent)
@sparkle:
	ld h,d
	ld l,Interaction.counter1
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	ld (hl),60
	ld l,Interaction.yh
	ld b,(hl)
	ld l,Interaction.xh
	ld c,(hl)
	; y entre le haut et le bas de l'écran
	ld a,(wScreenOffsetY)
	add $0c
	cp b
	jr c,+
	ld b,a
+
	ld a,(wScreenOffsetY)
	add $74
	cp b
	jr nc,+
	ld b,a
+
	; x entre la gauche et la droite de l'écran
	ld a,(wScreenOffsetX)
	add $0c
	cp c
	jr c,+
	ld c,a
+
	ld a,(wScreenOffsetX)
	add $94
	cp c
	jr nc,+
	ld c,a
+
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_SPARKLE
	inc l
	ld (hl),$00
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
	ret

; Les cases du pont de cette salle
@makeBridge:
	ld a,(wActiveGroup)
	ld c,a
	ld a,(wActiveRoom)
	ld b,a
	ld hl,@bridges
@nextRoom:
	ldi a,(hl)
	cp $ff
	ret z
	cp c
	jr nz,@skipRoom
	ld a,(hl)
	cp b
	jr nz,@skipRoom
	inc hl
	ldi a,(hl)
	jr @found
@skipRoom:
	inc hl
	inc hl
-
	ldi a,(hl)
	or a
	jr nz,-
	jr @nextRoom
@found:
	ld e,a
-
	ldi a,(hl)
	or a
	ret z
	ld c,a
	push hl
	push de
	ld a,e
	call setTile
	pop de
	pop hl
	jr -

; groupe, salle, brique du pont, cases (0 = fin)
@bridges:
	.db $05, $b0, $ef, $37, $47, $57, $67, $00 ; la grotte de la Boîte (5:b0)
	.db $04, $34, $a0, $56, $57, $58, $59, $00 ; le Coffre à Jouets, le grelot (4:34)
	.db $ff


; ==================================================================================================
; Les habitants en ASM (image de villageois, ils se tournent vers Link) : outils communs
; ==================================================================================================

;;
; État 0 d'un habitant : image, boîte de collision, solide, sensible au bouton A, visible
npcInit:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisiblec2

;;
; @param[out]	zflag	z si Link n'a pas appuyé sur A devant l'habitant (sinon : nz, et les
;			objets sont arrêtés pendant la conversation)
npcCheckTalk:
	; (les habitants sont solides : objectMarkSolidPosition ne bloque pas Link ; on passait
	; au travers)
	call objectPreventLinkFromPassing
npcCheckTalkNotSolid:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	ld a,$91
	ld (wDisabledObjects),a
	or a
	ret

;;
; Afficher un texte et passer à l'état a
; @param	a	État suivant
; @param	bc	Texte
npcSay:
	ld e,Interaction.state
	ld (de),a
	jp showText

;;
; Attendre la fin du texte, puis revenir à l'état 1 (les objets repartent)
npcWaitText:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret


; ==================================================================================================
; Lila (subid $04), dans sa maison (3:21). Elle a perdu Sire Bouchon (l'objet d'échange 0, dans le
; coffre de la grotte de la Boîte). Quand Link le lui rend, elle s'endort (GLOBALFLAG_BALLADE_
; LILA_ASLEEP) et Marine propose de dormir à coté d'elle (le lit de la maison, link.s) : on entre
; dans son rêve (2:21), où est le donjon 2.
; ==================================================================================================
lila:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift
	.dw npcWaitText

@idle:
	; Endormie (Sire Bouchon retrouvé, avant le Coffre à Jouets) : elle est dans son lit
	; (sleepingLila) ; ici, un petit nuage et elle s'en va
	ld a,(wEssencesObtained)
	and $02
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_LILA_ASLEEP
	call checkGlobalFlag
	jr z,+
	call objectCreatePuff
	jp interactionDelete
+
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	; Après le Coffre à Jouets, elle est réveillée et joue
	ld a,(wEssencesObtained)
	and $02
	ld bc,TX_5a6e
	jr nz,@say
	ld a,GLOBALFLAG_BALLADE_LILA_ASLEEP
	call checkGlobalFlag
	ld bc,TX_5a5c
	jr nz,@say
	; Sire Bouchon (objet d'échange 0) ?
	ld a,TREASURE_TRADEITEM
	call checkTreasureObtained
	jr nc,@sad
	ld a,(wTradeItem)
	or a
	jr nz,@sad
	ld a,$03
	ld bc,TX_5a5a
	jp npcSay
@sad:
	ld bc,TX_5a59
@say:
	ld a,$02
	jp npcSay

; Elle prend Sire Bouchon et s'endort ; Marine parle
@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,TREASURE_TRADEITEM
	call loseTreasure
	ld a,GLOBALFLAG_BALLADE_LILA_ASLEEP
	call setGlobalFlag
	ld a,$04
	ld bc,TX_5a5b
	jp npcSay


; ==================================================================================================
; Lila endormie (subid $3b), dans son lit de gauche (3:21) : sa tête sur l'oreiller (art/objets.txt,
; image 6). Là seulement quand elle dort : Sire Bouchon retrouvé, avant le Coffre à Jouets.
; ==================================================================================================
sleepingLila:
	ld e,Interaction.state
	ld a,(de)
	or a
	ret nz
	ld a,(wEssencesObtained)
	and $02
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_LILA_ASLEEP
	call checkGlobalFlag
	ret z			; (elle s'endort peut-être pendant qu'on est là)
	call interactionInitGraphics
	call interactionIncState
	jp objectSetVisible83


; ==================================================================================================
; Lila dans son rêve (subid $05, 2:21)
; ==================================================================================================
dreamLila:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld a,$02
	ld bc,TX_5a5d
	jp npcSay


; ==================================================================================================
; Le Coffre à Jouets (subid $06), dans le rêve de Lila : A -> « Entrer ? » -> le donjon 2
; ==================================================================================================
toyChest:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @answer
	.dw @done

@init:
	call interactionInitGraphics
	call interactionIncState
	; sa boîte, à sa taille (celle du Bateau-Rondin, setCollisionRadii, la déborderait de 12 pixels de chaque côté)
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisible82

@idle:
	call npcCheckTalk
	ret z
	ld a,$02
	ld bc,TX_5a5e
	jp npcSay

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	ld a,(wSelectedTextOption)
	or a
	ld a,$01
	jr z,+
	ld (de),a
	ret
+
	ld a,$03
	ld (de),a
	ld hl,@dungeonEntrance
	ldi a,(hl)
	or $80
	ld (wWarpDestGroup),a
	ldi a,(hl)
	ld (wWarpDestRoom),a
	ldi a,(hl)
	ld (wWarpDestPos),a
	ld a,(hl)
	ld (wWarpTransition),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ld a,SND_ENTERCAVE
	jp playSound

@done:
	ret

; groupe, salle, case, transition : l'entrée du Coffre à Jouets (donjon 2), sur l'arche du bas
; (le nom du donjon : INTERAC_BALLADE_OBJECT $09)
@dungeonEntrance:
	.db $04, $39, $97, $00


; ==================================================================================================
; L'Ocarina de Zelda (ITEM_12, harpFluteParent.s), offert quand ses 20 picross sont finis
; (balladeFin.zeldaVisit) : la liste des musiques (balladeMusiques.s), n'importe où.
; Pas là où le jeu interdit ses menus.
; ==================================================================================================
playOcarina:
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wOpenedMenuType)
	or b
	ld b,a
	ld a,(wScrollMode)
	and $0e
	or b
	ld b,a
	ld a,(wPaletteThread_mode)
	or b
	ret nz
	ld a,(wMenuDisabled)
	ld b,a
	ld a,(wDisableLinkCollisionsAndMenu)
	or b
	ld a,SND_ERROR
	jp nz,playSound
	; (pas l'adresse d'un objet : balladeVoyage.main ouvre la liste)
	ld a,$01
	ld (wcbaa+1),a
	ld a,MENU_BALLADE_VOYAGE
	jp openMenu


; ==================================================================================================
; (subid $07, dans l'auberge 3:9e) Il donnait le Carnet des Rêves aux vieilles parties ; il n'y en a plus
; (sa place, TREASURE_12, est celle de l'ocarina)
; ==================================================================================================
carnetCatchUp:
	jp interactionDelete

;;
; Un objet apparaît au-dessus de la tête de Link (sa sous-ligne $00 de treasureObjectData)
; @param	a	TREASURE_*
giveTreasureAboveLink:
	ld c,$00
	; (rien d'autre ici : l'appel ci-dessous doit suivre)
	jp giveTreasureAboveLinkSubid


;;
; $4e : Givrolin (4:64). Ses phases demandent des bombes puis des graines (le Lance-Graines) : tant
; qu'il vit, un coup d'épée dans la fougère du haut à gauche en fait sortir des bombes, dans celle
; de droite des graines de feu, à volonté (un seul paquet de chaque au sol).
bossSupplies:
	; Les fougères repoussent aussitôt coupées
	ld a,(wFrameCounter)
	and $07
	call z,@regrowFerns
	ld a,(wNumEnemies)
	or a
	ret z
	ld h,d
	ld l,Interaction.counter1
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	; L'épée, dans une fougère (lignes 1-2 ; colonnes 1-2 ou 12-13) ?
	ld a,(w1WeaponItem.enabled)
	or a
	ret z
	ld a,(w1WeaponItem.id)
	cp ITEM_SWORD
	ret nz
	ld a,(w1WeaponItem.yh)
	cp $34
	ret nc
	ld a,(w1WeaponItem.xh)
	ld bc,(ITEM_DROP_BOMBS<<8)|$31
	cp $34
	jr c,+
	cp $bc
	ret c
	ld bc,(ITEM_DROP_EMBER_SEEDS<<8)|$3d
+
	ld (hl),30
	push bc
	ld a,SND_CUTGRASS
	call playSound
	pop bc
	jr @supply

; Remet les briques des deux fougères (20 21 / 20 21, en haut à gauche et à droite)
@regrowFerns:
	ld hl,@ferns
-
	ldi a,(hl)
	or a
	ret z
	ld c,a
	ld b,(hl)
	inc hl
	push hl
	ld h,>wRoomLayout
	ld l,c
	ld a,(hl)
	cp b
	ld a,b
	call nz,setTile
	pop hl
	jr -

@ferns:
	.db $11 $20, $12 $21, $21 $20, $22 $21
	.db $1c $20, $1d $21, $2c $20, $2d $21
	.db $00

; Pose l'objet b en case c, s'il n'y en a pas déjà un au sol
@supply:
	ld h,FIRST_PART_INDEX
@next:
	ld l,Part.enabled
	ld a,(hl)
	or a
	jr z,@skip
	inc l
	ld a,(hl)
	cp PART_ITEM_DROP
	jr nz,@skip
	inc l
	ld a,(hl)
	and $7f
	cp b
	ret z
@skip:
	inc h
	ld a,h
	cp LAST_PART_INDEX+1
	jr c,@next
	push bc
	call getFreePartSlot
	pop bc
	ret nz
	ld (hl),PART_ITEM_DROP
	inc l
	ld (hl),b
	ld l,Part.yh
	ld a,c
	and $f0
	add $08
	ld (hl),a
	ld l,Part.xh
	ld a,c
	swap a
	and $f0
	add $08
	ld (hl),a
	ret


;;
; $4f : un pont du ciel (la Spirale Céleste).
; Un cristal (PART_SWITCH) bascule un bit de wSwitchState ; le pont se déploie (ou se
; replie) sous les yeux de Link, une case toutes les 6 images, avec un bruit de pierre. En entrant
; dans la salle, il est déjà dans le bon état. Interaction.yh (la position Y de l'objet) = le numéro
; du pont dans @bridges.
skyBridge:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@update
	inc a
	ld (de),a
	; Pose d'un coup toutes les cases voulues
	call @target
	ld e,Interaction.var31
	ld (de),a
	ld b,a
	or a
	ret z
-
	push bc
	dec b
	ld a,b
	call @tileAt
	ld a,$a0
	call setTile
	pop bc
	dec b
	jr nz,-
	ret

@update:
	ld h,d
	ld l,Interaction.counter1
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	call @target
	ld b,a
	ld e,Interaction.var31
	ld a,(de)
	cp b
	ret z
	ld h,d
	ld l,Interaction.counter1
	ld (hl),6
	jr c,@grow
	; Une case de moins (la dernière posée)
	dec a
	ld (de),a
	call @tileAt
	ld a,$f4
	jr @place
@grow:
	ld c,a
	inc a
	ld (de),a
	ld a,c
	call @tileAt
	ld a,$a0
@place:
	call setTile
	ld a,SND_MOVEBLOCK
	jp playSound

; @param[out]	a	Le nombre de cases voulues (0 ou toutes)
; @param[out]	hl	Le pont (son masque)
@target:
	call @bridge
	ld a,(wSwitchState)
	and (hl)
	inc hl
	jr z,+
	ld a,$01
+
	xor (hl)
	inc hl
	ret z
	ld a,(hl)
	ret

; @param	a	Le numéro de la case
; @param[out]	c	Sa position
@tileAt:
	push af
	call @bridge
	inc hl
	inc hl
	inc hl
	pop af
	rst_addAToHl
	ld c,(hl)
	ret

; @param[out]	hl	Le pont numéro [Interaction.yh] : masque, sens (0 : posé quand le bit est
;			mis ; 1 : quand il ne l'est pas), nombre de cases, positions
@bridge:
	ld e,Interaction.yh
	ld a,(de)
	add a
	ld hl,@bridges
	rst_addAToHl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ret

@bridges:
	.dw @bridge0, @bridge1, @bridge2
; 4:40 : le cristal de la rive nord (bit $10), le Boomerang par-dessus le gouffre : la colonne 7
@bridge0:
	.db $10, $00, $03, $47, $37, $27
; 4:45 : le cristal du pilier (bit $20) : de la rive ouest à l'îlot quand il est éteint...
@bridge1:
	.db $20, $01, $03, $55, $54, $53
; ... de l'îlot à la rive est quand il est allumé
@bridge2:
	.db $20, $00, $04, $59, $5a, $5b, $5c

;;
; $50 : dans la Spirale, une bombe qui explose à moins de 24 pixels d'un cristal le frappe (Marine la
; porte par-dessus les statues qui le protègent : 4:44, 4:4d). Ages ne le fait pas : l'explosion
; touche Link et les ennemis, pas les cristaux. Une fois par bombe (une seconde d'attente).
bombCrystal:
	ld h,d
	ld l,Interaction.counter1
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	ld b,FIRST_ITEM_INDEX
@nextItem:
	ld h,b
	ld l,Item.enabled
	ld a,(hl)
	or a
	jr z,@skipItem
	inc l
	ld a,(hl)
	cp ITEM_BOMB
	jr nz,@skipItem
	ld l,Item.collisionType
	ld a,(hl)
	cp $80|ITEMCOLLISION_BOMB
	jr nz,@skipItem
	; Une bombe qui explose : y a-t-il un cristal tout près ?
	ld c,FIRST_PART_INDEX
@nextPart:
	ld h,c
	ld l,Part.enabled
	ld a,(hl)
	or a
	jr z,@skipPart
	inc l
	ld a,(hl)
	cp PART_SWITCH
	jr nz,@skipPart
	ld l,Part.yh
	ld a,(hl)
	ld h,b
	ld l,Item.yh
	sub (hl)
	call @abs
	cp 24
	jr nc,@skipPart
	ld h,c
	ld l,Part.xh
	ld a,(hl)
	ld h,b
	ld l,Item.xh
	sub (hl)
	call @abs
	cp 24
	jr nc,@skipPart
	; Frappé
	ld h,c
	ld l,Part.var2a
	ld (hl),$80|ITEMCOLLISION_BOMB
	ld h,d
	ld l,Interaction.counter1
	ld (hl),60
	ret
@skipPart:
	inc c
	ld a,c
	cp LAST_PART_INDEX+1
	jr c,@nextPart
@skipItem:
	inc b
	ld a,b
	cp LAST_ITEM_INDEX+1
	jr c,@nextItem
	ret

@abs:
	bit 7,a
	ret z
	cpl
	inc a
	ret

;;
; @param	a	TREASURE_*
; @param	c	sa sous-ligne de treasureObjectData
giveTreasureAboveLinkSubid:
	ld b,a
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_TREASURE
	inc l
	ld (hl),b
	inc l
	ld (hl),c
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ret


; ==================================================================================================
; L'essence (subid $08) : elle apparaît (INTERAC_ESSENCE) quand le boss est vaincu (drapeau $80 de sa
; salle) : Pantin-Sans-Fil (4:2b, l'essence dans l'antichambre 4:2e), la Murène du Silence (Octogon,
; 5:36 : dans sa salle), Grisaille (Smog, 4:bf : dans sa salle).
; ==================================================================================================
essenceSpawner:
	ld a,(wDungeonIndex)
	ld b,a
	cp $07
	ld a,(wGroup4RoomFlags+$64)
	jr z,+
	ld a,b
	cp $06
	ld a,(wGroup4RoomFlags+$54)
	jr z,+
	ld a,b
	cp $05
	ld a,(wPastRoomFlags+$26)
	jr z,+
	ld a,b
	cp $04
	ld a,(wGroup4RoomFlags+$bf)
	jr z,+
	ld a,b
	cp $03
	ld a,(wGroup4RoomFlags+$2b)
	jr nz,+
	ld a,(wGroup5RoomFlags+$36)
+
	rlca
	ret nc
	ldbc INTERAC_ESSENCE, $00
	call objectCreateInteraction
	jp interactionDelete


; ==================================================================================================
; L'entrée d'un donjon (subid $09) : quand Link arrive par l'arche du bas (y >= $80), comme
; INTERAC_DUNGEON_STUFF $00 : les blocs, cristaux et tourniquets du donjon reviennent à zéro, le
; point de retour (en cas de chute ou de mort) est l'entrée, et le nom du donjon s'affiche.
; ==================================================================================================
dungeonEntrance:
	call waitRoomReady
	ret nz
	ld a,(w1Link.yh)
	cp $80
	jp c,interactionDelete
	call initializeDungeonStuff
	call setDeathRespawnPoint
	ld a,(wDungeonIndex)
	add <TX_0200
	ld c,a
	ld b,>TX_0200
	call showText
	jp interactionDelete


; ==================================================================================================
; La fin d'un chapitre (subid $0a, invisible) : une suite d'ordres (@endings) qui passe d'une salle
; à l'autre ; l'étape en cours est dans wBalladeEnding (comme le tour du village du chapitre 1,
; qui prend les valeurs 1 à 4 ; ici $11...).
;   END_TEXT t      un texte (groupe $5a), on attend qu'il se ferme
;   END_WARP g r c  fondu vers une salle (on y reprend avec l'objet $0a de cette salle)
;   END_FLAG f      un drapeau global
;   END_STEP v      wBalladeEnding = v
;   END_SOUND s     un son
;   END_WAIT n      attendre n images
;   END_DONE        fin : Link reprend la main
; ==================================================================================================
.enum 0
	END_DONE	db
	END_TEXT	db
	END_WARP	db
	END_FLAG	db
	END_STEP	db
	END_SOUND	db
	END_WAIT	db
.ende

chapterEnding:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @start
	.dw @run
	.dw @idle

@start:
	call waitRoomReady
	ret nz
	; Chaque suite : groupe, salle, wBalladeEnding attendu, masque d'essence (si l'étape attendue
	; est $00 : au réveil, après l'essence, une seule fois : drapeau $40 de la salle), ordres
	ld hl,@endings
@nextEnding:
	ldi a,(hl)
	cp $ff
	jp z,interactionDelete
	ld b,a
	ld a,(wActiveGroup)
	cp b
	jr nz,@skip3
	ld a,(wActiveRoom)
	cp (hl)
	jr nz,@skip3
	inc hl
	ld a,(wBalladeEnding)
	cp (hl)
	jr nz,@skip2
	inc hl
	or a
	jr nz,@go
	ld a,(wEssencesObtained)
	and (hl)
	jr z,@skip1
	push hl
	call getThisRoomFlags
	bit 6,(hl)
	set 6,(hl)
	pop hl
	jr nz,@skip1
@go:
	inc hl
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld e,Interaction.var30
	ld a,l
	ld (de),a
	inc e
	ld a,h
	ld (de),a
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ret
@skip3:
	inc hl
@skip2:
	inc hl
@skip1:
	inc hl
	inc hl
	inc hl
	jr @nextEnding

@run:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.counter1
	ld a,(de)
	or a
	jr z,+
	dec a
	ld (de),a
	ret
+
	ld h,d
	ld l,Interaction.var30
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ldi a,(hl)
	push hl
	rst_jumpTable
	.dw @done
	.dw @text
	.dw @warp
	.dw @flag
	.dw @step
	.dw @sound
	.dw @wait

; @param	hl	La suite des ordres (sauvée dans var30/31)
@saveAndRet:
	ld e,Interaction.var30
	ld a,l
	ld (de),a
	inc e
	ld a,h
	ld (de),a
	ret

@done:
	pop hl
	xor a
	ld (wDisabledObjects),a
	jp interactionDelete

@text:
	pop hl
	ldi a,(hl)
	ld c,a
	ld b,>TX_5a00
	push bc
	call @saveAndRet
	pop bc
	jp showText

@warp:
	pop hl
	ldi a,(hl)
	or $80
	ld b,a
	ldi a,(hl)
	ld (wWarpDestRoom),a
	ldi a,(hl)
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ld a,b
	ld (wWarpDestGroup),a
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	ret

@flag:
	pop hl
	ldi a,(hl)
	push hl
	call setGlobalFlag
	pop hl
	jr @saveAndRet

@step:
	pop hl
	ldi a,(hl)
	ld (wBalladeEnding),a
	jr @saveAndRet

@sound:
	pop hl
	ldi a,(hl)
	push hl
	call playSound
	pop hl
	jr @saveAndRet

@wait:
	pop hl
	ldi a,(hl)
	ld e,Interaction.counter1
	ld (de),a
	jr @saveAndRet

@idle:
	ret

; groupe, salle, wBalladeEnding attendu, masque d'essence (si l'étape attendue est $00), ordres
@endings:
	.db $03, $21, $00, $02
	.dw @lilaWakes
	.db $01, $11, $11, $00
	.dw @grelotSquare
	.db $01, $35, $00, $04
	.dw @reefReturn
	.db $03, $23, $21, $00
	.dw @vowsHouse
	.db $01, $2a, $00, $08
	.dw @forgeAwake
	.db $01, $62, $00, $10
	.dw @bellsSing
	.db $01, $67, $00, $20
	.dw @windSings
	.db $01, $b1, $00, $40
	.dw @frostMelts
	.db $ff

; Chapitre 2 : Lila se réveille ; la place du Grelot ; Marine lit le vent (la Lagune des Serments)
@lilaWakes:
	.db END_WAIT, 40
	.db END_TEXT, <TX_5a64
	.db END_TEXT, <TX_5a65
	.db END_STEP, $11
	.db END_WARP, $01, $11, $46
@grelotSquare:
	.db END_WAIT, 30
	.db END_SOUND, SND_PIRATE_BELL
	.db END_TEXT, <TX_5a66
	.db END_WAIT, 40
	.db END_TEXT, <TX_5a67
	.db END_FLAG, GLOBALFLAG_BALLADE_ISLAND3
	.db END_STEP, $00
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a31
	.db END_DONE

; Chapitre 3 : Link ressort du Récif Murmurant, sur la plage des bouteilles où Marine l'attendait ; chez Héloïse et Gaspard ;
; Marine lit le vent (Mont-Braise)
@reefReturn:
	.db END_WAIT, 40
	.db END_TEXT, <TX_5a7c
	.db END_STEP, $21
	.db END_WARP, $03, $23, $57
@vowsHouse:
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a7d
	.db END_WAIT, 40
	.db END_TEXT, <TX_5a7e
	.db END_FLAG, GLOBALFLAG_BALLADE_ISLAND4
	.db END_STEP, $00
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a31
	.db END_DONE

; Chapitre 4 : la Forge s'est réveillée ; le village goron fête ça ; Marine lit le vent (l'île des
; Échos)
@forgeAwake:
	.db END_WAIT, 40
	.db END_TEXT, <TX_5a8c
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a8d
	.db END_WAIT, 40
	.db END_TEXT, <TX_5a8e
	.db END_FLAG, GLOBALFLAG_BALLADE_ISLAND5
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a31
	.db END_DONE

; Chapitre 5 : sur la place du silence, les cloches chantent la chanson de Mamie Rose ; Marine lit
; le vent (le Nid des Vents)
@bellsSing:
	.db END_WAIT, 40
	.db END_SOUND, SND_TUNE_OF_ECHOES
	.db END_WAIT, 90
	.db END_TEXT, <TX_5aa4
	.db END_WAIT, 40
	.db END_TEXT, <TX_5aa5
	.db END_FLAG, GLOBALFLAG_BALLADE_ISLAND6
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a31
	.db END_DONE

; Chapitre 6 : au village des plumes, le vent revient : les moulins tournent, Zéphyr saute, le Rito
; rentre chez lui ; Marine lit le vent (l'île du Grand Sommeil)
@windSings:
	.db END_WAIT, 40
	.db END_SOUND, MUS_BALLADE_TEMPETES ; le Chant des Tempêtes : les moulins repartent
	.db END_WAIT, 90
	.db END_TEXT, <TX_5aba
	.db END_WAIT, 40
	.db END_TEXT, <TX_5abb
	.db END_FLAG, GLOBALFLAG_BALLADE_ISLAND7
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a31
	.db END_DONE

; Chapitre 7 : au village gelé, la neige fond, tout le monde se réveille ; Marine lit le vent (l'Œil de
; l'Insomnis : une tour noire au milieu de la mer)
@frostMelts:
	.db END_WAIT, 40
	.db END_SOUND, SND_SOLVEPUZZLE_2
	.db END_WAIT, 60
	.db END_TEXT, <TX_5ad2
	.db END_WAIT, 40
	.db END_TEXT, <TX_5ad3
	.db END_FLAG, GLOBALFLAG_BALLADE_ISLAND8
	.db END_WAIT, 30
	.db END_TEXT, <TX_5a31
	.db END_DONE


; ==================================================================================================
; Les habitants à deux répliques (subids $0b-$0d) : une avant que l'île soit sauvée, une après
; (le bit de wEssencesObtained de l'île).
; ==================================================================================================
villager:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @secondText

; Marée : le deuxième texte (var30-31), quand le premier est lu
@secondText:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var30
	ld a,(de)
	ld c,a
	inc e
	ld a,(de)
	ld b,a
	ld a,$02
	jp npcSay

@idle:
	call interactionAnimateAsNpc
villagerTalk:
	call npcCheckTalk
	ret z
	call villagerText
	ld e,Interaction.subid
	ld a,(de)
	cp $1c
	ld a,$02
	jp nz,npcSay

	; La veuve Marée : son cœur est au fond de la crique (balladeTresor.s : drapeau $40 de la salle). Tant qu'il y
	; est, elle en parle après son texte ; remonté, elle remercie d'abord, une fois (drapeau $80)
	call getThisRoomFlags
	bit 6,(hl)
	jr nz,+
	ld de,TX_5ca4
	jr @say
+
	bit 7,(hl)
	ld a,$02
	jp nz,npcSay
	set 7,(hl)
	ld d,b
	ld e,c
	ld bc,TX_5ca5
@say:
	; bc : le premier texte ; de : le deuxième
	ld h,d
	ld l,e
	ldh a,(<hActiveObject)
	ld d,a
	ld e,Interaction.var30
	ld a,l
	ld (de),a
	inc e
	ld a,h
	ld (de),a
	ld a,$03
	jp npcSay

;;
; La ligne de l'habitant dans villagerTexts
; @param[out]	bc	son texte
villagerText:
	ld e,Interaction.subid
	ld a,(de)
	ld c,a
	ld hl,villagerTexts
-
	ldi a,(hl)
	cp c
	jr z,+
	inc hl
	inc hl
	inc hl
	jr -
+
	ldi a,(hl)
	ld b,a
	ld a,(wEssencesObtained)
	and b
	ldi a,(hl)
	jr z,+
	ld a,(hl)
+
	ld c,a
	ld b,>TX_5a00
	; Après la fin du jeu, certains ont compris ce qui s'est passé (villagerFinTexts)
	push bc
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	pop bc
	jr z,++
	ld e,Interaction.subid
	ld a,(de)
	ld e,a
	ld hl,villagerFinTexts
-
	ldi a,(hl)
	cp $ff
	jr z,++
	cp e
	ldi a,(hl)
	jr nz,-
	ld c,a
	ld b,>TX_5b00
++
	ret

; Après la fin : sous-type, texte (groupe 5b)
villagerFinTexts:
	.db $0b, <TX_5b1d
	.db $0e, <TX_5b1e
	.db $10, <TX_5b1f
	.db $1a, <TX_5b20
	.db $1c, <TX_5b21
	.db $24, <TX_5b22
	.db $28, <TX_5b23
	.db $ff

; sous-type, masque d'essence de l'île, texte avant, texte après
villagerTexts:
	.db $0b, $02, <TX_5a68, <TX_5a69 ; un enfant de la place du Grelot
	.db $0c, $02, <TX_5a6a, <TX_5a6b ; un autre enfant
	.db $0d, $02, <TX_5a6c, <TX_5a6d ; Mme Bonnet, la maîtresse
	.db $0e, $04, <TX_5a74, <TX_5a75 ; Héloïse
	.db $0f, $04, <TX_5a76, <TX_5a77 ; Bulle, la monitrice du club de plongée
	.db $10, $04, <TX_5a78, <TX_5a79 ; le facteur des bouteilles
	.db $17, $08, <TX_5a88, <TX_5a89 ; un musicien des Cuivres
	.db $18, $08, <TX_5a8a, <TX_5a8b ; le marchand de copies
	.db $1a, $10, <TX_5a94, <TX_5a95 ; Noé
	.db $1c, $10, <TX_5a9a, <TX_5a9b ; la veuve Marée
	.db $1d, $10, <TX_5a9c, <TX_5a9d ; le sonneur
	.db $21, $20, <TX_5aaf, <TX_5ab0 ; le Rito égaré
	.db $22, $20, <TX_5ab1, <TX_5ab2 ; Zéphyr
	.db $23, $20, <TX_5ab3, <TX_5ab3 ; Zéphyr dans le Songe
	.db $24, $20, <TX_5ab4, <TX_5ab5 ; un meunier
	.db $4d, $20, <TX_5a6f, <TX_5a8f ; l'autre meunier
	.db $26, $40, <TX_5abd, <TX_5abe ; le roi d'une nuit (endormi : sleeper)
	.db $28, $40, <TX_5ac1, <TX_5ac2 ; la petite sœur
	.db $2a, $40, <TX_5ac3, <TX_5ac4 ; la mère (sleeper)
	.db $2b, $40, <TX_5ac5, <TX_5ac6 ; le père (sleeper)
	.db $2c, $40, <TX_5aca, <TX_5aca ; le roi dans le Songe


; ==================================================================================================
; Gaspard (subid $11), dans sa maison de la Lagune (3:23). Il a jeté une bouteille à la mer (l'objet
; d'échange 1, sur l'îlot de la lagune : subid $12) ; quand Link la lui rapporte, il se souvient
; d'Héloïse et donne les Palmes de Zora.
; ==================================================================================================
gaspard:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld a,TREASURE_FLIPPERS
	call checkTreasureObtained
	ld bc,TX_5a73
	jr c,@say
	call hasBottle
	ld bc,TX_5a71
	jr nc,@say
	ld a,$03
	ld bc,TX_5a72
	jp npcSay
@say:
	ld a,$02
	jp npcSay

; Il reprend la bouteille, et les Palmes de Zora apparaissent au-dessus de la tête de Link
@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,TREASURE_TRADEITEM
	call loseTreasure
	ldbc TREASURE_FLIPPERS, $00
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret

;;
; @param[out]	cflag	c si Link a la bouteille (l'objet d'échange 1)
hasBottle:
	ld a,TREASURE_TRADEITEM
	call checkTreasureObtained
	ret nc
	ld a,(wTradeItem)
	cp $01
	scf
	ret z
	xor a
	ret

;;
; Un trésor apparaît au-dessus de la tête de Link (comme la commande « giveitem »)
; @param	b	Le trésor (TREASURE_*)
; @param	c	Son sous-type
giveTreasureAtLink:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_TREASURE
	inc l
	ld (hl),b
	inc l
	ld (hl),c
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	ld (hl),a
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	ld (hl),a
	ret


; ==================================================================================================
; La bouteille à la mer (subid $12), sur l'îlot de la lagune (1:15 et 0:15). Dans le Réel, on la voit
; sans pouvoir l'atteindre (la lagune est profonde) ; dans le Songe, la mer s'écarte (0:15) : A
; devant elle -> l'objet d'échange 1. Elle n'est plus là quand Link l'a, ou a les Palmes.
; ==================================================================================================
bottle:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	call hasBottle
	jp c,interactionDelete
	ld a,TREASURE_FLIPPERS
	call checkTreasureObtained
	jp c,interactionDelete
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$0a
	inc l
	ld (hl),$0a
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisible82

@idle:
	; A devant elle, ou Link tout contre
	ld c,$0e
	call objectCheckLinkWithinDistance
	jr c,+
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
+
	ld e,Interaction.start
	call objectRemoveFromAButtonSensitiveObjectList
	ldbc TREASURE_TRADEITEM, $01
	call giveTreasureAtLink
	jp interactionDelete


; ==================================================================================================
; Les coquillages-échos (subid $13, invisible, le lobe droit du Récif Murmurant, 5:39). Le grand
; coquillage (brique $11, @master) chante trois airs (les flûtes de Ricky, Dimitri et Moosh) dans
; un ordre (@order) ; les trois petits (@shells) chantent chacun le leur quand Link les touche (A
; ou B face à eux). Dans le bon ordre : le coffre de la clé du boss apparaît (@chest). Le drapeau
; $40 de la salle s'en souvient.
;   var30 : combien de bons coquillages à la suite ; var31 : l'air que le grand chante ;
;   counter1 : attente entre deux airs
; ==================================================================================================
.define ECHO_PAUSE 80

echoShells:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @singing
	.dw @solved

@init:
	call waitRoomReady
	ret nz
	call interactionIncState
	call getThisRoomFlags
	bit 6,(hl)
	jr nz,+
	; La première fois : ce que sont ces coquillages,
	; drapeau $80 de la salle
	bit 7,(hl)
	ret nz
	set 7,(hl)
	ld bc,TX_5b65
	jp showText
+
	; Déjà résolue : le coffre (ouvert ou non)
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	jp @showChest

@idle:
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ret nz
	ld a,(wGameKeysJustPressed)
	and BTN_A|BTN_B
	ret z
	call @tileInFrontOfLink
	ld b,a
	ld a,(@master)
	cp b
	jr z,@startSong
	; Un des petits coquillages ?
	ld hl,@shells
	ld c,$00
-
	ldi a,(hl)
	cp b
	jr z,@touched
	inc c
	ld a,c
	cp $03
	jr c,-
	ret

; Le coquillage c chante ; on compare avec l'ordre du grand
@touched:
	ld a,c
	ld hl,@sounds
	rst_addAToHl
	ld a,(hl)
	push bc
	call playSound
	pop bc
	ld h,d
	ld l,Interaction.var30
	ld a,(hl)
	push hl
	ld hl,@order
	rst_addAToHl
	ld a,(hl)
	pop hl
	cp c
	jr z,+
	; Raté : on recommence (le bon premier coquillage compte quand même) ; un petit son d'erreur
	ld (hl),$00
	push hl
	push bc
	ld a,SND_ERROR
	call playSound
	pop bc
	pop hl
	ld a,(@order)
	cp c
	ret nz
	inc (hl)
	ret
+
	inc (hl)
	ld a,(hl)
	cp $03
	ret c
	; Résolue (le son du secret après la flûte du dernier coquillage : sinon, elle le couvre)
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	ld e,Interaction.counter1
	ld a,150
	ld (de),a
	call getThisRoomFlags
	set 6,(hl)
	ret

; Le grand coquillage chante les trois airs, l'un après l'autre
@startSong:
	ld h,d
	ld l,Interaction.var30
	xor a
	ldi (hl),a
	ld (hl),a ; var31 : premier air
	ld l,Interaction.counter1
	ld (hl),$01
	ld l,Interaction.state
	ld (hl),$02
	ld a,$91
	ld (wDisabledObjects),a
	ret

@singing:
	ld h,d
	ld l,Interaction.counter1
	dec (hl)
	ret nz
	ld (hl),ECHO_PAUSE
	ld l,Interaction.var31
	ld a,(hl)
	cp $03
	jr nc,@songDone
	inc (hl)
	ld hl,@order
	rst_addAToHl
	ld a,(hl)
	ld hl,@sounds
	rst_addAToHl
	ld a,(hl)
	jp playSound
@songDone:
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

@solved:
	ld e,Interaction.counter1
	ld a,(de)
	or a
	ret z
	dec a
	ld (de),a
	ret nz
	ld a,SND_SOLVEPUZZLE
	call playSound
	; un petit nuage là où le coffre apparaît
	call getFreeInteractionSlot
	jr nz,@showChest
	ld (hl),INTERAC_PUFF
	ld a,(@chest)
	ld b,a
	and $f0
	add $08
	ld l,Interaction.yh
	ld (hl),a
	ld a,b
	swap a
	and $f0
	add $08
	ld l,Interaction.xh
	ld (hl),a
@showChest:
	; Le coffre : fermé, ou ouvert si on l'a déjà pris (ROOMFLAG_ITEM)
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	ld a,TILEINDEX_CHEST
	jr z,+
	ld a,TILEINDEX_CHEST_OPENED
+
	ld hl,@chest
	ld c,(hl)
	jp setTile

;;
; @param[out]	a	La case juste devant Link (YX), selon sa direction
@tileInFrontOfLink:
	ld a,(w1Link.direction)
	add a
	ld hl,@frontOffsets
	rst_addAToHl
	ld a,(w1Link.yh)
	add (hl)
	and $f0
	ld b,a
	inc hl
	ld a,(w1Link.xh)
	add (hl)
	swap a
	and $0f
	or b
	ret

; y, x à ajouter à la position de Link (haut, droite, bas, gauche)
@frontOffsets:
	.db $f4, $00
	.db $00, $0c
	.db $0c, $00
	.db $00, $f4

@master:
	.db $27 ; le grand coquillage (ligne 2, colonne 7)
@shells:
	.db $53, $57, $5b ; les trois petits (ligne 5 : colonnes 3, 7, 11)
@sounds:
	.db SND_FLUTE_RICKY, SND_FLUTE_DIMITRI, SND_FLUTE_MOOSH
@order:
	.db $01, $02, $00 ; Dimitri, Moosh, Ricky
@chest:
	.db $8b ; le coffre de la clé du boss (ligne 8, colonne 11)


; ==================================================================================================
; Brasia, la forgeronne goron de Mont-Braise (subid $14, le village 1:2a). Elle forge 412 épées
; identiques et cherche une idée ; le tableau de la mer de Pinceau (l'objet d'échange 2) lui en
; donne une : elle donne le Bracelet de force. Ensuite, son vinaigre, contre la rouille de l'épée de Link.
; ==================================================================================================
brasia:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift
	.dw @vinegar

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld a,TREASURE_BRACELET
	call checkTreasureObtained
	jr c,@sword
	ld a,$02
	call hasTradeItem
	ld bc,TX_5a81
	jr nc,@say
	ld a,$03
	ld bc,TX_5a82
	jp npcSay
@say:
	ld a,$02
	jp npcSay

; Le Bracelet donné : l'épée de Link est rouillée, elle lui donne son vinaigre (balladeVinaigre.s)
@sword:
	ld a,(wSwordLevel)
	cp $02
	ld bc,TX_5a83
	jr nc,@say
	ld a,TREASURE_10
	call checkTreasureObtained
	ld bc,TX_5cc9
	jr c,@say
	ld a,$04
	ld bc,TX_5cc8
	jp npcSay

@vinegar:
	ld a,(wTextIsActive)
	or a
	ret nz
	ldbc TREASURE_10, $00
	jr @give

; Elle prend le tableau ; le Bracelet de force apparaît au-dessus de la tête de Link
@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,TREASURE_TRADEITEM
	call loseTreasure
	ldbc TREASURE_BRACELET, $00
@give:
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret

;;
; @param	a	Le numéro de l'objet d'échange
; @param[out]	cflag	c si Link l'a
hasTradeItem:
	ld b,a
	ld a,TREASURE_TRADEITEM
	push bc
	call checkTreasureObtained
	pop bc
	ret nc
	ld a,(wTradeItem)
	cp b
	scf
	ret z
	xor a
	ret


; ==================================================================================================
; Pinceau, le peintre (subid $15, l'atelier 1:19, dans le Réel). Ses couleurs ont séché : il lui
; faut le jaune (le soufre de la source chaude, $45 : à la nage), l'orange (les braises de la forge
; de Brasia, $46 : le Boomerang les attrape) et le rouge (la lave du belvédère, $47 : par le Songe,
; où elle dort). Drapeaux de sa salle (1:19) : PAINT_YELLOW, PAINT_ORANGE, PAINT_RED. Avec les
; trois, il ne voit toujours que le volcan : dans le Songe (dreamPainter), il voit la mer.
; ==================================================================================================
.define PAINT_YELLOW	$02
.define PAINT_ORANGE	$04
.define PAINT_RED	$80
.define PAINT_ALL	PAINT_YELLOW | PAINT_ORANGE | PAINT_RED

painter:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	; Après la Forge Endormie (l'essence 4) : il peint la mer
	ld a,(wEssencesObtained)
	and $08
	ld bc,TX_5a85
	jr nz,@say
	; Le tableau peint (Link l'a, ou Brasia l'a eu)
	ld a,TREASURE_BRACELET
	call checkTreasureObtained
	ld bc,TX_5b70
	jr c,@say
	ld a,$02
	call hasTradeItem
	ld bc,TX_5b70
	jr c,@say
	; Aucune couleur : ce qu'il lui faut ; les trois : il ne voit que le volcan ; sinon, celle
	; qui manque (TX_5b66 le jaune, 5b67 l'orange, 5b68 le rouge)
	ld a,(wGroup1RoomFlags+$19)
	and PAINT_ALL
	ld bc,TX_5a84
	jr z,@say
	cp PAINT_ALL
	ld bc,TX_5b69
	jr z,@say
	ld bc,TX_5b66
	bit 1,a
	jr z,@say
	inc c
	bit 2,a
	jr z,@say
	inc c
@say:
	ld a,$02
	jp npcSay


; ==================================================================================================
; Pinceau dans le Songe (subid $16, l'atelier 0:19) : dans le rêve, il voit enfin la mer ; avec les
; trois couleurs du volcan (painter), il peint le soleil qui s'y couche et donne le tableau (l'objet
; d'échange 2) à Link, pour Brasia.
; ==================================================================================================
dreamPainter:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	; Le tableau déjà donné (Link l'a, ou Brasia l'a eu)
	ld a,TREASURE_BRACELET
	call checkTreasureObtained
	ld bc,TX_5a87
	jr c,@say
	ld a,$02
	call hasTradeItem
	ld bc,TX_5a87
	jr c,@say
	; Sans les trois couleurs : sa palette est vide
	ld a,(wGroup1RoomFlags+$19)
	and PAINT_ALL
	cp PAINT_ALL
	ld bc,TX_5b6a
	jr nz,@say
	ld a,$03
	ld bc,TX_5a86
	jp npcSay
@say:
	ld a,$02
	jp npcSay

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ldbc TREASURE_TRADEITEM, $02
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret


; ==================================================================================================
; Bêche, le fossoyeur de l'île des Échos (subid $19, sa cabane 3:25) : il prête la Pelle.
; ==================================================================================================
gravedigger:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld a,TREASURE_SHOVEL
	call checkTreasureObtained
	ld bc,TX_5a93
	jr c,@say
	ld a,$03
	ld bc,TX_5a92
	jp npcSay
@say:
	ld a,$02
	jp npcSay

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ldbc TREASURE_SHOVEL, $00
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret


; ==================================================================================================
; La grand-mère de Noé, dans le Songe (subid $1b, la place du silence 0:62). Elle dit où est
; enterrée la clé de la cathédrale ; quand Link l'a trouvée, elle lui donne le quart de cœur caché
; dans sa boîte à couture (une seule fois : drapeau ROOMFLAG_ITEM de 0:62).
; ==================================================================================================
grandma:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld a,TREASURE_GRAVEYARD_KEY
	call checkTreasureObtained
	ld bc,TX_5a96
	jr nc,@say
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	ld bc,TX_5a98
	jr nz,@say
	ld a,$03
	ld bc,TX_5a97
	jp npcSay
@say:
	ld a,$02
	jp npcSay

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	call getThisRoomFlags
	set 5,(hl) ; ROOMFLAG_ITEM
	ldbc TREASURE_HEART_PIECE, $00
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret


; ==================================================================================================
; La clé de la cathédrale, enterrée (subid $1e, invisible, le cimetière de l'est 1:64, devant la
; tombe fleurie). Quand la Pelle creuse sa case (la brique change), la clé du cimetière apparaît.
; Le drapeau $40 de la salle s'en souvient.
; ==================================================================================================
buriedKey:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@watch
	; (seulement la clé, pas le drapeau de la salle : les parties d'avant ont ce drapeau mis par la
	; phrase de Marine, sans avoir la clé)
	ld a,TREASURE_GRAVEYARD_KEY
	call checkTreasureObtained
	jp c,interactionDelete
	call interactionIncState
	; var30 = la brique d'origine
	call objectGetTileAtPosition
	ld e,Interaction.var30
	ld (de),a
	ret

@watch:
	call objectGetTileAtPosition
	ld b,a
	ld e,Interaction.var30
	ld a,(de)
	cp b
	ret z
	; Creusée : la clé sort de terre (donnée tout de suite, avec son texte : le trésor d'Ages
	; tomberait par terre, à ramasser)
	call getThisRoomFlags
	set 6,(hl)
	ld a,SND_GETITEM
	call playSound
	ld a,TREASURE_GRAVEYARD_KEY
	ld c,$00
	call giveTreasure
	ld bc,TX_0023
	call showText
	jp interactionDelete


; ==================================================================================================
; Un quart de cœur enterré (subid $58, invisible, au milieu du motif de 1:89).
; La Pelle creuse la case (le tas de
; terre cd) : le quart de cœur sort de terre. Le drapeau $40 de la salle s'en souvient.
; ==================================================================================================
buriedHeart:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@watch
	call getThisRoomFlags
	bit 6,a
	jp nz,interactionDelete
	call interactionIncState
	call objectGetTileAtPosition
	ld e,Interaction.var30
	ld (de),a
	ret

@watch:
	call objectGetTileAtPosition
	ld b,a
	ld e,Interaction.var30
	ld a,(de)
	cp b
	ret z
	call getThisRoomFlags
	set 6,(hl)
	ld a,SND_SOLVEPUZZLE
	call playSound
	ldbc TREASURE_HEART_PIECE, $00
	call createTreasure
	jp nz,interactionDelete
	call objectCopyPosition
	jp interactionDelete


; ==================================================================================================
; La grille de la cathédrale des Échos (subid $1f, invisible, posée sur la grille : 1:42). Avec la
; clé du cimetière, A (ou B) devant elle : elle s'ouvre (une entrée, dd). Le drapeau $40 de la salle
; s'en souvient.
; ==================================================================================================
cathedralGate:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	call waitRoomReady
	ret nz
	call interactionIncState
	call getThisRoomFlags
	bit 6,a
	ret z
	jr @open

@idle:
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ret nz
	; Link juste en dessous, tourné vers le haut
	ld a,(w1Link.direction)
	or a
	jr nz,@away
	call objectGetShortPosition
	add $10
	ld b,a
	ld a,(w1Link.yh)
	and $f0
	ld c,a
	ld a,(w1Link.xh)
	swap a
	and $0f
	or c
	cp b
	jr nz,@away
	; A, B, ou il pousse contre la grille un moment
	ld a,(wGameKeysJustPressed)
	and BTN_A|BTN_B
	jr nz,@try
	ld a,(wGameKeysPressed)
	and BTN_UP
	jr z,@away
	ld e,Interaction.counter1
	ld a,(de)
	inc a
	ld (de),a
	cp 20
	ret c
@try:
	ld e,Interaction.counter1
	xor a
	ld (de),a
	ld a,TREASURE_GRAVEYARD_KEY
	call checkTreasureObtained
	jr c,+
	ld bc,TX_5a99
	jp showText
+
	call getThisRoomFlags
	set 6,(hl)
	ld a,SND_OPENCHEST
	call playSound
@open:
	call objectGetShortPosition
	ld c,a
	ld a,$dd
	call setTile
	jp interactionDelete
@away:
	ld e,Interaction.counter1
	xor a
	ld (de),a
	ret


; ==================================================================================================
; Tarkin (subid $20), dans le souvenir : la maison de Marine à Mabe (3:26, sous le chœur de la
; Cathédrale des Échos ; comme dans DX). Il met trois assiettes ; Marine lui chante le cinquième
; couplet. Le souvenir fini (drapeau $80 de la salle), l'essence apparaît dans le chœur
; (essenceSpawner). Son sprite de DX (spr_ballade_tarkin, PALH_TARKIN) : assis de dos à sa
; table ; il se retourne quand Link approche (il le connaît : TX_5aa0) ou quand on lui parle.
; var32 : l'image montrée (4 x la pose) ; var33 : il a vu Link (une fois par visite).
; ==================================================================================================
tarkin:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw npcWaitText
	.dw @marine
	.dw @song
	.dw @done

@init:
	ld a,PALH_TARKIN
	call loadPaletteHeader
	ld e,Interaction.var32
	ld a,$04		; (de dos : spr_ballade_tarkin image 1)
	ld (de),a
	jp npcInit

; Une pose (a = 4 x l'image), en relatif : le jeu recale oamTileIndexBase selon la place des images
; en mémoire vidéo
@show:
	ld h,d
	ld l,Interaction.var32
	ld b,(hl)
	ld (hl),a
	sub b
	ret z
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ret

@idle:
	ld a,$04		; de dos, à sa table
	call @show
	; Il connaît Link (Link's Awakening) : quand Link approche (à moins de 40 pixels), il se
	; retourne de lui-même, une fois par visite (var33) : « OH ! LINK ! Quel plaisir ! »
	ld e,Interaction.var33
	ld a,(de)
	or a
	jr nz,@talk
	ld c,$28
	call objectCheckLinkWithinDistance
	jr nc,@talk
	ld e,Interaction.var33
	ld a,$01
	ld (de),a
	jr @speak
@talk:
	call npcCheckTalk
	ret z
@speak:
	xor a			; il se retourne (de face : image 0)
	call @show
	call getThisRoomFlags
	and $80
	ld bc,TX_5aa3
	ld a,$02
	jp nz,npcSay
	ld a,$03
	ld bc,TX_5aa0
	jp npcSay

@marine:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,$04
	ld bc,TX_5aa1
	jp npcSay

@song:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,SND_TUNE_OF_ECHOES
	call playSound
	ld a,$05
	ld bc,TX_5aa2
	jp npcSay

@done:
	ld a,(wTextIsActive)
	or a
	ret nz
	call getThisRoomFlags
	set 7,(hl)
	ld a,SND_SOLVEPUZZLE
	call playSound
	jp npcWaitText


; ==================================================================================================
; Mère Plume (subid $25), au Nid des Vents (1:48) : elle donne la Plume de Roc (« venu sans ailes
; jusqu'à mon nid ») ; on l'atteint par le Songe (le pont de nuages : les nuages y tiennent).
; ==================================================================================================
motherPlume:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld a,TREASURE_FEATHER
	call checkTreasureObtained
	ld bc,TX_5ab7
	ld a,$02
	jp c,npcSay
	ld a,$03
	ld bc,TX_5ab6
	jp npcSay

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ldbc TREASURE_FEATHER, $00
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret


; ==================================================================================================
; L'île du Grand Sommeil (île 7). Les dormeurs (subids $26, $2a, $2b) : des habitants à deux
; répliques (villagerTexts) qui ne bougent pas tant que l'île n'est pas sauvée (l'essence 7).
; ==================================================================================================
sleeper:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText

@idle:
	ld a,(wEssencesObtained)
	and $40
	call nz,interactionAnimateAsNpc
	jp villagerTalk


; ==================================================================================================
; Le veilleur (subid $27), dans sa maison (3:27) : le seul qui ne dort pas. Il donne le
; Lance-Graines (et la sacoche, 20 graines de feu) ; ensuite, il remplit la sacoche si elle est
; presque vide, et dit que dans les rêves il n'y a pas de glace.
; ==================================================================================================
watchman:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld a,TREASURE_SHOOTER
	call checkTreasureObtained
	jr nc,@first
	; Moins de 10 graines : il remplit la sacoche (20)
	ld a,(wNumEmberSeeds)
	cp $10
	jr nc,+
	ld a,$20
	ld (wNumEmberSeeds),a
+
	ld bc,TX_5ac0
	ld a,$02
	jp npcSay
@first:
	ld bc,TX_5abf
	ld a,$03
	jp npcSay

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,TREASURE_SEED_SATCHEL
	ld c,$01
	call giveTreasure
	ld a,TREASURE_EMBER_SEEDS
	ld c,$20
	call giveTreasure
	ld a,$20
	ld (wNumEmberSeeds),a
	; (un seul air de trouvaille, celui du Lance-Graines : pas celui de la sacoche en plus)
	ld a,SNDCTRL_STOPSFX
	call playSound
	ldbc TREASURE_SHOOTER, $00
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret


; ==================================================================================================
; La chanteuse (subid $29), dans sa maison (3:29) : elle chante en dormant. La Clochette d'Aube
; (la flûte d'Ages) jouée tout près la réveille (drapeau $04 de la salle 1:b3, pas de 3:29 : les
; salles 3:XX partagent leurs drapeaux avec 1:XX) ; elle donne alors un quart de cœur (drapeau $02).
; ==================================================================================================
singer:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call @flags
	bit 2,a
	jr z,@asleep
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	call @flags
	bit 1,a
	ld bc,TX_5ac9
	ld a,$02
	jp nz,npcSay
	ld bc,TX_5ac8
	ld a,$03
	jp npcSay

@asleep:
	; La Clochette (wLinkPlayingInstrument non nul) jouée à moins de deux cases
	ld a,(wLinkPlayingInstrument)
	or a
	jr z,+
	ld bc,$2828
	call objectCheckLinkWithinDistance
	jr nc,+
	call @flags
	set 2,(hl)
	ld a,SND_SOLVEPUZZLE
	jp playSound
+
	call npcCheckTalk
	ret z
	ld bc,TX_5ac7
	ld a,$02
	jp npcSay

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	call @flags
	set 1,(hl)
	ldbc TREASURE_HEART_PIECE, $00
	call giveTreasureAtLink
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret

@flags:
	ld hl,wGroup1RoomFlags+$b3
	; Son réveil était le drapeau $01 (ROOMFLAG_LAYOUTSWAP : en sortant, une autre salle à la place de
	; 1:b3) : les vieilles sauvegardes passent au $04
	bit 0,(hl)
	jr z,+
	res 0,(hl)
	set 2,(hl)
+
	ld a,(hl)
	ret


; ==================================================================================================
; La porte gelée du Palais Givré (subid $2d, sur la porte, 1:b2) : elle reste un mur tant que l'énigme
; du Songe n'est pas résolue (drapeau $80 de la salle ; balladeCristal.s) ; A devant : « prise dans la
; glace ». Ouverte : la porte (dd -> le Palais Givré).
; ==================================================================================================
frozenGate:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	call waitRoomReady
	ret nz
	call interactionIncState
	; Dégelée : la salle s'ouvre avec la porte ouverte (data/ages/singleTileChanges.s)
	call getThisRoomFlags
	bit 7,a
	ret z
	jp interactionDelete

@idle:
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ret nz
	ld a,(wGameKeysJustPressed)
	and BTN_A
	ret z
	; Link juste en dessous, tourné vers le haut
	ld a,(w1Link.direction)
	or a
	ret nz
	call objectGetShortPosition
	add $10
	ld b,a
	ld a,(w1Link.yh)
	and $f0
	ld c,a
	ld a,(w1Link.xh)
	swap a
	and $0f
	or c
	cp b
	ret nz
	ld bc,TX_5acb
	jp showText


; ==================================================================================================
; Un garde endormi debout (subid $2f, le Palais Givré) : il bouche un passage. La Clochette d'Aube
; (la flûte, wLinkPlayingInstrument non nul) jouée à moins de deux cases le réveille : il s'excuse
; et s'en va (drapeau $40 de la salle : il n'est plus là en revenant).
; ==================================================================================================
standingSleeper:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw npcWaitText
	.dw @leave

@init:
	call getThisRoomFlags
	bit 6,a
	jp nz,interactionDelete
	jp npcInit

@idle:
	ld a,(wLinkPlayingInstrument)
	or a
	jr z,+
	ld c,$28
	call objectCheckLinkWithinDistance
	jr nc,+
	call getThisRoomFlags
	set 6,(hl)
	ld a,SND_SOLVEPUZZLE
	call playSound
	ld bc,TX_5ad0
	ld a,$03
	jp npcSay
+
	call npcCheckTalk
	ret z
	ld bc,TX_5acf
	ld a,$02
	jp npcSay

@leave:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	call objectCreatePuff
	call objectUnmarkSolidPosition
	jp interactionDelete


; ==================================================================================================
; La porte de la Tour Sans-Nuit (subid $30, sur la porte, 1:c9 ; la porte fait deux cases : df et
; ed, des murs 82 tant qu'elle est close). A devant : sept marques, comme des notes. Avec les sept
; essences, quand Link s'approche : Marine chante les sept couplets et la porte s'ouvre (drapeau $80
; de la salle).
; ==================================================================================================
towerDoor:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @sing
	.dw @opened

@init:
	call waitRoomReady
	ret nz
	call interactionIncState
	call getThisRoomFlags
	bit 7,a
	ret z
	call @setDoor
	jp interactionDelete

@idle:
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ret nz
	ld a,(wEssencesObtained)
	and $7f
	cp $7f
	jr nz,@closed
	ld c,$30
	call objectCheckLinkWithinDistance
	ret nc
	; Le soleil et la lune doivent briller ensemble (les vasques des paupières : brazier)
	call checkSunAndMoon
	jr z,@noLights
	ld a,$91
	ld (wDisabledObjects),a
	ld a,SND_TUNE_OF_AGES
	call playSound
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),120
	ld bc,TX_5ad6
	jp showText

@closed:
	ld a,(wGameKeysJustPressed)
	and BTN_A
	ret z
	; Link juste en dessous, tourné vers le haut
	ld a,(w1Link.direction)
	or a
	ret nz
	call objectGetShortPosition
	add $10
	ld b,a
	ld a,(w1Link.yh)
	and $f0
	ld c,a
	ld a,(w1Link.xh)
	swap a
	and $0f
	or c
	cp b
	ret nz
	; (les sept essences, mais pas le soleil et la lune : ce qui manque)
	ld a,(wEssencesObtained)
	and $7f
	cp $7f
	ld bc,TX_5ad5
	jr nz,+
	ld bc,TX_5b64
+
	jp showText

; Les sept essences, mais pas le soleil et la lune : Marine le dit la première fois (drapeau $40 de
; la salle) ; ensuite, A devant la porte
@noLights:
	call getThisRoomFlags
	bit 6,(hl)
	jr nz,@closed
	set 6,(hl)
	ld bc,TX_5b64
	jp showText

@sing:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionDecCounter1
	ret nz
	call getThisRoomFlags
	set 7,(hl)
	call @setDoor
	ld a,SND_SOLVEPUZZLE_2
	call playSound
	call interactionIncState
	ld bc,TX_5ad7
	jp showText

@opened:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	jp interactionDelete

@setDoor:
	call objectGetShortPosition
	ld c,a
	push bc
	ld a,$df
	call setTile
	pop bc
	inc c
	ld a,$ed
	jp setTile


; ==================================================================================================
; La Lune qui tombe (subid $31, sur la case de l'escalier, 5:c1) : quatre torches autour du centre
; (3,7) (5,5) (5,9) (7,7), qui ne restent allumées que 300 images (PART_LIGHTABLE_TORCH $01) ; les
; quatre ensemble : la lune remonte et laisse tomber le Sablier (un clin d'œil à Majora's Mask),
; l'escalier apparaît ici (drapeau $80 de la salle).
; ==================================================================================================
moonTorches:
	ld e,Interaction.state
	ld a,(de)
	dec a
	jr z,@watch
	dec a
	jr z,@sablier
	call waitRoomReady
	ret nz
	call interactionIncState
	call getThisRoomFlags
	bit 7,a
	jr z,+
	ld a,TREASURE_14
	call checkTreasureObtained
	jp c,floorStairs_setStairs
	; Une vieille sauvegarde, les quatre feux déjà faits : le Sablier, au retour
	jp interactionIncState
+
	ld hl,@torches
-
	ldi a,(hl)
	or a
	ret z
	ld c,a
	push hl
	call getFreePartSlot
	jr nz,+
	ld (hl),PART_LIGHTABLE_TORCH
	inc l
	ld (hl),$01
	ld l,Part.counter2
	ld (hl),75
	ld l,Part.yh
	call setShortPosition_paramC
+
	pop hl
	jr -

@watch:
	; Plus une graine de feu : la sacoche se remplit (20). Link est prisonnier, sans Lanterne et sans
	; sortie : à court de graines, la partie était perdue
	ld a,(wNumEmberSeeds)
	or a
	jr nz,+
	ld a,$20
	ld (wNumEmberSeeds),a
	ld a,$ff
	ld (wStatusBarNeedsRefresh),a
	ld a,SND_GETSEED
	call playSound
+
	ld a,(wNumTorchesLit)
	cp $04
	ret nz
	call interactionIncState
	ld bc,TX_5add
	jp showText

@sablier:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,TREASURE_14
	call checkTreasureObtained
	ld a,TREASURE_14
	call nc,giveTreasureAboveLink
	jr floorStairs_solved

@torches:
	.db $37, $55, $59, $77, $00


; ==================================================================================================
; L'escalier d'un étage de la tour (subid $32, sur la case de l'escalier) : il apparaît quand il n'y
; a plus d'ennemis (le cauchemar de l'étage est vaincu) ; drapeau $80 de la salle.
; ==================================================================================================
floorStairs:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@watch
	call waitRoomReady
	ret nz
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),60
	call getThisRoomFlags
	bit 7,a
	jr nz,floorStairs_setStairs
	ret

@watch:
	; (les ennemis arrivent avec la salle ; une seconde de marge)
	call interactionDecCounter1
	ret nz
	inc (hl)
	ld a,(wNumEnemies)
	or a
	ret nz

floorStairs_solved:
	call getThisRoomFlags
	set 7,(hl)
	; (Ganon remplace 5:c7 par son arène, 5:f5 : retenir sa victoire dans 5:c7)
	ld hl,wGroup5RoomFlags+$c7
	ld a,(wActiveRoom)
	cp $f5
	jr nz,+
	set 7,(hl)
+
	ld a,SND_SOLVEPUZZLE
	call playSound
	call objectCreatePuff

floorStairs_setStairs:
	; (Ganon, en haut de la tour : pas d'escalier, la fin commence : balladeFin.towerEnding)
	ld a,(wActiveRoom)
	cp $c7
	jp z,interactionDelete
	call objectGetShortPosition
	ld c,a
	ld a,$45
	call setTile
	jp interactionDelete


; ==================================================================================================
; Bulle (subid $0f), la monitrice du club de plongée (3:24) : une fois le Récif Murmurant sauvé
; (l'essence 3), elle donne sa planche de surf (comme Pikachu qui surfe) :
; GLOBALFLAG_BALLADE_SURF, on nage bien plus vite (link.s, linkGetSwimmingSpeed). Sinon, ses deux
; répliques d'habitante (villagerTexts).
; ==================================================================================================
surfInstructor:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw npcWaitText
	.dw @gift
	.dw @answer
	.dw @done
	.dw @lesson
	.dw @answerTuto
	.dw @learned

@init:
	call npcInit
	jpab balladeLecon.arrive

	; Le tuto du contre parfait : la salle d'entraînement (3:2e)
@lesson:
	jpab balladeLecon.main

	; ... et Link en revient, la première fois
@learned:
	jpab balladeLecon.learned

@idle:
	; (dans la salle d'entraînement, elle regarde)
	ld a,(wActiveRoom)
	cp $2e
	jp z,interactionAnimateAsNpc
	ld a,(wEssencesObtained)
	and $04
	jp z,@villager
	call interactionAnimateAsNpc
	; Link remonte de la 3e profondeur (ou plus bas) : Bulle lui montre le contre parfait (le tuto). S'il cherche la Master
	; Sword, ou s'il la rapporte, Bulle lui dit de passer plus tard, une fois ; le tuto commence quand on lui parle
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call checkGlobalFlag
	jr nz,++
	ld a,GLOBALFLAG_BALLADE_CONTRE_PRET
	call checkGlobalFlag
	jr z,++
	callab balladeBubulle.quest
	ld a,b
	or a
	jr z,@startTuto
	ld a,GLOBALFLAG_BALLADE_PLUS_TARD
	call checkGlobalFlag
	jr nz,++
	ld a,GLOBALFLAG_BALLADE_SYNCOPE
	call checkGlobalFlag
	jr nz,++
	; (Marine parle d'abord : balladeBubulle.s)
	ld hl,wTextIsActive
	ld a,(wDisabledObjects)
	or (hl)
	ret nz
	ld a,(wScrollMode)
	and $01
	ret z
	ld a,GLOBALFLAG_BALLADE_LEGENDE
	call checkGlobalFlag
	ret nz
	ld a,GLOBALFLAG_BALLADE_RATE
	call checkGlobalFlag
	ret nz
	ld a,GLOBALFLAG_BALLADE_PLUS_TARD
	call setGlobalFlag
	ld a,$91
	ld (wDisabledObjects),a
	ld bc,TX_5cf3
	ld a,$02
	jp npcSay

@startTuto:
	ld a,(wScrollMode)
	and $01
	ret z
	ld a,$91
	ld (wDisabledObjects),a
	ld bc,TX_5b34
	ld a,$06
	jp npcSay
++
	; Link est remonté d'une syncope (trop bas dans la Fosse, ou le mauvais trou) : Bulle se moque de lui
	ld a,GLOBALFLAG_BALLADE_SYNCOPE
	call checkGlobalFlag
	jr z,@noSyncope
	ld a,(wScrollMode)
	and $01
	ret z
	ld a,GLOBALFLAG_BALLADE_SYNCOPE
	call unsetGlobalFlag
	ld a,$91
	ld (wDisabledObjects),a
	ld a,GLOBALFLAG_BALLADE_EGARE
	call checkGlobalFlag
	ld bc,TX_5be6
	jr z,+
	ld bc,TX_5cf4
+
	ld a,$02
	jp npcSay
@noSyncope:
	call npcCheckTalk
	ret z
	; « Passe me voir plus tard » : le tuto
	ld a,GLOBALFLAG_BALLADE_PLUS_TARD
	call checkGlobalFlag
	jr z,+
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call checkGlobalFlag
	jr z,@startTuto
+
	ld a,GLOBALFLAG_BALLADE_SURF
	call checkGlobalFlag
	jr nz,@offer
	ld bc,TX_5adf
	ld a,$03
	jp npcSay

@villager:
	call interactionAnimateAsNpc
	jp villagerTalk

	; La Fosse : une plongée ? (une fois la Master Sword trouvée, une offre plus courte ; tant que
	; le quart de cœur de 3 m est là, Marine le signale : TX_5be5, on l'avait trouvé mal indiqué)
@offer:
	; le contre parfait appris : « On plonge ? », ou le tuto
	ld a,GLOBALFLAG_BALLADE_CONTRE
	call checkGlobalFlag
	ld bc,TX_5cff
	ld a,$07
	jp nz,npcSay
	ld bc,TX_5ae1
	ld a,(wSwordLevel)
	cp $03
	jr c,+
	ld c,<TX_5ae6
	jr ++
+
	ld a,(wGroup5RoomFlags+$d2)
	and ROOMFLAG_ITEM
	jr nz,++
	ld bc,TX_5be5
++
	ld a,$04
	jp npcSay

	; Oui, Tuto, Non
@answerTuto:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	jr z,@diveOrHeart
	dec a
	jr nz,@no
	ld e,Interaction.state
	ld a,$06
	ld (de),a
	ret

	; On plonge ; le quart de cœur de 3 m encore là : Marine le signale d'abord
@diveOrHeart:
	ld a,(wSwordLevel)
	cp $03
	jr nc,@dive
	ld a,(wGroup5RoomFlags+$d2)
	and ROOMFLAG_ITEM
	jr nz,@dive
	ld bc,TX_5be5
	ld a,$04
	jp npcSay

@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wSelectedTextOption)
	or a
	jr z,@dive
@no:
	ld bc,TX_5ae3
	ld a,$02
	jp npcSay

@dive:
	ld e,Interaction.state
	ld a,$05
	ld (de),a
	jp fosseDive

@done:
	ret

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,GLOBALFLAG_BALLADE_SURF
	call setGlobalFlag
	ld a,SND_GETITEM
	call playSound
	ld bc,TX_5ae0
	ld a,$02
	jp npcSay


; ==================================================================================================
; Le bassin de Bulle (subid $56, 3:24) :
; 2 x 2 cases d'eau profonde à côté d'elle (story/salles/lagune_interieurs.txt).
; Une fois la planche de surf donnée (la plongée permise), Link y saute : la Fosse (comme « Oui » à
; « On plonge ? »), ou une fois que Bulle a parlé de la Master Sword (balladeBubulle.s). Avant, c'est un bassin comme un
; autre.
; Au club, Link reprend son souffle : un cœur par seconde, même pendant qu'on lui parle.
; ==================================================================================================
fossePool:
	; Au retour d'une syncope (fosseAir), l'écran était noir : il se rallume doucement
	ld e,Interaction.var30
	ld a,(de)
	or a
	jr nz,+
	inc a
	ld (de),a
	call interactionSetAlwaysUpdateBit
	ld l,Interaction.counter1
	ld (hl),60
	ld a,GLOBALFLAG_BALLADE_SYNCOPE
	call checkGlobalFlag
	call nz,fadeinFromBlack
+
	call interactionDecCounter1
	jr nz,+
	ld (hl),60
	ld hl,wLinkMaxHealth
	ld a,(wLinkHealth)
	add $04
	cp (hl)
	jr c,++
	ld a,(hl)
++
	ld (wLinkHealth),a
+
	ld a,(wDisabledObjects)
	or a
	ret nz
	ld a,GLOBALFLAG_BALLADE_SURF
	call checkGlobalFlag
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_BUBULLE
	call checkGlobalFlag
	ret z
+
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,(wActiveTileType)
	cp TILETYPE_WATER
	ret nz
	call fosseDive
	jp interactionDelete

; ==================================================================================================
; L'Insomnis (subid $57, 5:cc) :
; une ombre noire couchée au milieu de la
; salle (art/braise.txt images 5-6, 32 x 16), qui respire mal pendant le combat en rythme. Marine
; (INTERAC_MARINE $09, balladeMarine.finale) pique sur lui au « RETOURNE D'OÙ TU VIENS ! » et met
; son var30 à 1 en le touchant ; le boss vaincu (wBalladeRhythmStage = 3), il clignote, explose de
; partout et disparaît. Après la fin du jeu (on refait la tour) : plus là.
; Variables : var30 = 1 Marine l'a touché ; counter2 : attente de Marine (au cas où)
; ==================================================================================================
insomnis:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @agonize
	.dw @dying

@init:
	ld a,GLOBALFLAG_BALLADE_FIN
	call checkGlobalFlag
	jp nz,interactionDelete
	; (déjà battu : balladePrison.towerTop)
	call getThisRoomFlags
	and $80
	jp nz,interactionDelete
	call interactionInitGraphics
	call interactionSetAlwaysUpdateBit
	call interactionIncState
	ld l,Interaction.counter2
	ld (hl),90
	jp objectSetVisible83

@agonize:
	call interactionAnimate
	ld a,(wBalladeRhythmStage)
	cp $03
	ret c
	; Le coup de grâce : Marine l'a touché (sinon, un moment après)
	ld e,Interaction.var30
	ld a,(de)
	or a
	jr nz,+
	call interactionDecCounter2
	ret nz
+
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),100
	ld a,SND_BOSS_DEAD
	call playSound
	ld a,40
	jp setScreenShakeCounter

; Il clignote et explose de partout, puis disparaît
@dying:
	ld b,$01
	call objectFlickerVisibility
	call interactionDecCounter1
	jp z,interactionDelete
	ld a,(hl)
	and $07
	ret nz
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_EXPLOSION
	push hl
	call getRandomNumber
	pop hl
	ld b,a
	and $0f
	sub $08
	ld e,Interaction.yh
	ld c,a
	ld a,(de)
	add c
	ld l,Interaction.yh
	ld (hl),a
	ld a,b
	swap a
	and $1f
	sub $10
	ld c,a
	ld e,Interaction.xh
	ld a,(de)
	add c
	ld l,Interaction.xh
	ld (hl),a
	ret

;;
; La plongée : 5:d0 (1 m), avec le souffle que Link a repris, en fondu, avec un plouf
fosseDive:
	ld a,$85
	ld (wWarpDestGroup),a
	ld a,$d0
	ld (wWarpDestRoom),a
	ld a,$17
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld (wDisabledObjects),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ld a,SND_SPLASH
	jp playSound


; ==================================================================================================
; Le Sablier (ITEM_14, harpFluteParent.s ; la Lune qui tombe le laisse en 5:c1). On le retourne : le
; temps s'arrête 5 secondes (les ennemis et leurs tirs figés, le décor assombri, un tic-tac) et Link
; frappe à volonté (figés, ils ne le blessent pas : Enemy.stunCounter). À la fin, tous les coups
; éclatent en crescendo : la terre tremble de plus en plus, une grande explosion, et
; chaque coup compte de plus en plus (le k-ième coup reçu par un ennemi ajoute k-1 de dégâts). Puis le
; sable retombe (8 secondes) avant qu'on puisse le retourner encore.
; L'interaction (subid $33) garde, pour chaque ennemi ($d0-$df) : ses coups reçus (var30-var3f) et
; sa vie (y-relatedObj2, $0a-$19 : inutiles pour un objet invisible).
; ==================================================================================================
.define SABLIER_SUBID $33
.define SABLIER_FRAMES 300 ; 5 secondes : deux fois 150 images (counter1, counter2)
.define SABLIER_RECHARGE 8 ; secondes
.define SABLIER_HITS Interaction.var30
.define SABLIER_HEALTH Interaction.y
.define SABLIER_FROZEN DISABLE_ENEMIES|DISABLE_8

;;
; Le bouton du Sablier (appelé par l'objet parent, parentItemCode_sablier)
useSablier:
	ld a,(wTextIsActive)
	or a
	ret nz
	; (un seul à la fois : déjà retourné, ou le sable n'est pas retombé)
	ld h,FIRST_INTERACTION_INDEX
-
	ld l,Interaction.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp INTERAC_BALLADE_OBJECT
	jr nz,+
	inc l
	ld a,(hl)
	cp SABLIER_SUBID
	jr nz,+
	ld a,SND_ERROR
	jp playSound
+
	inc h
	ld a,h
	cp LAST_INTERACTION_INDEX+1
	jr c,-

	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_OBJECT
	inc l
	ld (hl),SABLIER_SUBID
	ret

;;
sablier:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @frozen
	.dw @crescendo
	.dw @recharge

@init:
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),SABLIER_FRAMES/2
	ld l,Interaction.counter2
	ld (hl),$02
	; La vie de chaque ennemi, aucun coup
	ld b,$00
-
	ld a,b
	add FIRST_ENEMY_INDEX
	ld h,a
	ld l,Enemy.health
	ld c,(hl)
	ld a,b
	add SABLIER_HEALTH
	ld e,a
	ld a,c
	ld (de),a
	ld a,b
	add SABLIER_HITS
	ld e,a
	xor a
	ld (de),a
	inc b
	bit 4,b
	jr z,-

	; (on ne sort pas de la salle pendant ce temps)
	ld a,$01
	ld (wDisableScreenTransitions),a
	call sablierHold
	ld a,SND_TIMEWARP_INITIATED
	call playSound
	; Le décor s'assombrit (pas dans une salle sombre : elle l'est déjà)
	ld a,(wPaletteThread_parameter)
	or a
	ret nz
	ld e,Interaction.var03
	inc a
	ld (de),a
	jp darkenRoomLightly

@frozen:
	call sablierHold
	call interactionDecCounter1
	jr nz,+
	ld (hl),SABLIER_FRAMES/2
	ld l,Interaction.counter2
	dec (hl)
	jr z,@release
	ld l,Interaction.counter1
+
	; le tic-tac
	ld a,(hl)
	and $1f
	ret nz
	ld a,SND_CLINK2
	jp playSound

@release:
	call interactionIncState
	; Autant de coups de tonnerre que de coups reçus (12 au plus), un toutes les 8 images
	ld e,SABLIER_HITS
	ld c,$00
-
	ld a,(de)
	add c
	ld c,a
	inc e
	ld a,e
	cp SABLIER_HITS+$10
	jr c,-
	ld a,c
	cp 12
	jr c,+
	ld a,12
+
	ld e,Interaction.counter2
	ld (de),a
	ld e,Interaction.counter1
	ld a,$01
	ld (de),a
	ret

@crescendo:
	call sablierHold
	call interactionDecCounter1
	ret nz
	ld (hl),8
	ld l,Interaction.counter2
	ld a,(hl)
	or a
	jr z,@burst
	dec (hl)
	; la terre tremble de plus en plus
	ld b,a
	ld a,14
	sub b
	add a
	call setScreenShakeCounter
	ld a,SND_STRIKE
	jp playSound

@burst:
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),60
	ld l,Interaction.counter2
	ld (hl),SABLIER_RECHARGE
	ld a,SND_BIG_EXPLOSION_2
	call playSound
	ld a,30
	call setScreenShakeCounter

	ld b,$00
--
	ld a,b
	add FIRST_ENEMY_INDEX
	ld h,a
	; (le tir ou l'ennemi figé par nous redevient dangereux)
	ld l,Part.stunCounter
	ld a,(hl)
	dec a
	jr nz,+
	ld (hl),a
+
	ld l,Enemy.stunCounter
	ld a,(hl)
	dec a
	jr nz,+
	ld (hl),a
+
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@nextEnemy
	ld a,b
	add SABLIER_HITS
	ld e,a
	ld a,(de)
	or a
	jr z,@nextEnemy
	; (Ganon ne craint que la Master Sword : ganonGuard)
	ld c,a
	ld l,Enemy.id
	ld a,(hl)
	cp ENEMY_GANON
	jr nz,+
	ld a,(wSwordLevel)
	cp $03
	jr c,@nextEnemy
+
	ld a,c

	; Le crescendo : n coups reçus = 1 + 2 + ... + (n-1) de dégâts en plus
	push bc
	ld b,a
	xor a
-
	dec b
	jr z,+
	add b
	jr nc,-
	ld a,$ff
+
	ld c,a
	ld l,Enemy.health
	ld a,(hl)
	sub c
	jr nc,+
	xor a
+
	; (Dark Link ne saute pas son mode berserker)
	ld c,a
	ld l,Enemy.id
	ld a,(hl)
	ld l,Enemy.health
	cp ENEMY_LINK_MIMIC
	jr nz,+
	ld a,(hl)
	cp DARKLINK_BERSERK+1
	jr c,+
	ld a,c
	cp DARKLINK_BERSERK
	jr nc,+
	ld c,DARKLINK_BERSERK
+
	ld (hl),c
	; une explosion sur lui
	ld l,Enemy.yh
	ld b,(hl)
	ld l,Enemy.xh
	ld c,(hl)
	call getFreeInteractionSlot
	jr nz,+
	ld (hl),INTERAC_EXPLOSION
	ld l,Interaction.yh
	ld (hl),b
	ld l,Interaction.xh
	ld (hl),c
+
	pop bc
@nextEnemy:
	inc b
	bit 4,b
	jr z,--

	; Le temps repart
	ld hl,wDisabledObjects
	ld a,(hl)
	and $ff-SABLIER_FROZEN
	ld (hl),a
	xor a
	ld (wDisableScreenTransitions),a
	ld e,Interaction.var03
	ld a,(de)
	or a
	ret z
	jp brightenRoom

@recharge:
	call interactionDecCounter1
	ret nz
	ld (hl),60
	call interactionDecCounter2
	ret nz
	jp interactionDelete

;;
; Le temps arrêté, une image : les ennemis et leurs tirs restent figés et ne blessent pas Link ; les
; coups qui portent (la vie qui baisse) sont comptés.
sablierHold:
	ld hl,wDisabledObjects
	ld a,(hl)
	or SABLIER_FROZEN
	ld (hl),a
	ld b,$00
@next:
	ld a,b
	add FIRST_ENEMY_INDEX
	ld h,a
	ld l,Part.enabled
	ld a,(hl)
	or a
	jr z,+
	ld l,Part.stunCounter
	ld a,(hl)
	or a
	jr nz,+
	inc (hl)
+
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@skip
	ld l,Enemy.stunCounter
	ld a,(hl)
	or a
	jr nz,+
	inc (hl)
+
	; Le coup suivant peut porter (ce que fait updateEnemies, arrêté)
	ld l,Enemy.var2a
	res 7,(hl)
	inc l
	ld a,(hl)
	or a
	jr z,++
	rlca
	jr c,+
	dec (hl)
	jr ++
+
	inc (hl)
++
	; Un coup qui porte : la vie a baissé
	ld l,Enemy.health
	ld c,(hl)
	ld a,b
	add SABLIER_HEALTH
	ld e,a
	ld a,(de)
	sub c
	jr z,@skip
	ld a,c
	ld (de),a
	jr c,@skip
	ld a,b
	add SABLIER_HITS
	ld e,a
	ld a,(de)
	cp 15
	jr nc,@skip
	inc a
	ld (de),a
@skip:
	inc b
	bit 4,b
	jr z,@next
	ret


; ==================================================================================================
; La Fosse de Bulle (5:d0-d7, story/salles/fosse.txt). Vue de côté, comme
; les salles sous l'eau de Link's Awakening DX : une salle par mètre (5:d0 = 1 m ... 5:d7 = 8 m ; la
; barre d'état le montre, balladeMarine.drawNoctambuleTimer). Bulle y emmène Link
; (surfInstructor). Sous l'eau, les cœurs sont le souffle : le souffle (subid $34, dans chaque
; salle) en retire un quart toutes les FOSSE_FRAMES images ; à une demi-coeur, Bulle tire sur la
; corde (TX_5ae2) : retour au club (3:24), où les cœurs reviennent. Link peut aussi remonter par la surface
; de 1 m. Il descend aussi bas qu'il a de couplets de Marine (essences, 7 m au plus) : un mètre
; plus bas, « l'eau est noire » (TX_5ae7),
; l'écran devient noir et Bulle remonte Link ; au club, elle se moque de lui (« t'es pas un vrai
; Bubulle », TX_5be6 ; GLOBALFLAG_BALLADE_SYNCOPE). La Master Sword (subid $35) est au fond, à
; 8 m : il faut huit couplets.
; Un labyrinthe : chaque salle a deux trous, à gauche et à droite ; un seul est le bon (FOSSE_WAY). Par le mauvais, la même
; syncope, mais Bulle parle du chemin (TX_5cf4 ; GLOBALFLAG_BALLADE_EGARE).
; ==================================================================================================
.define FOSSE_FRAMES 90 ; (un quart de cœur toutes les 1,5 s)
.define FOSSE_FIRST_ROOM $d0
.define FOSSE_MAX_DEPTH 8
; Le bon trou de chaque mètre, du bit 0 (1 m) au bit 6 (7 m) ; 1 : à droite
.define FOSSE_WAY %01000110

;;
; @param[out]	a	Profondeur de la salle, en mètres (1 = 5:d0)
fosseDepth:
	ld a,(wActiveRoom)
	sub FOSSE_FIRST_ROOM-1
	ret

;;
; @param[out]	a	Profondeur permise : le nombre de couplets (essences) ; Dark Link battu, le huitième compte toujours
fosseMaxDepth:
	ld a,(wGroup5RoomFlags+$c4)
	and $80
	ld b,a
	ld a,(wEssencesObtained)
	or b
	jp getNumSetBits

;;
; Link arrive-t-il d'au-dessus par le mauvais trou ?
; @param[out]	zflag	nz : oui
fosseWrongWay:
	ld a,(wScreenTransitionDirection)
	cp DIR_DOWN
	jr nz,@no
	call fosseDepth
	dec a
	ret z
	ld b,a
	ld a,FOSSE_WAY
-
	rrca
	dec b
	jr nz,-
	; (le bit du mètre d'au-dessus est dans cflag, et dans le bit 7 de a)
	and $80
	ld b,a
	ld a,(w1Link.xh)
	cp LARGE_ROOM_WIDTH<<3
	ld a,$00
	jr c,+
	ld a,$80
+
	xor b
	ret
@no:
	xor a
	ret

fosseAir:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @breathe
	.dw fosseSurface
	.dw @tooDeep
	.dw @darken
	.dw @faint

@init:
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),FOSSE_FRAMES
	; Plus bas que les couplets ne le permettent : l'écran noir
	call fosseMaxDepth
	ld b,a
	call fosseDepth
	dec a
	cp b
	ld a,GLOBALFLAG_BALLADE_EGARE
	jr nc,@lost
	call fosseWrongWay
	jr z,+
	ld a,GLOBALFLAG_BALLADE_EGARE
	call setGlobalFlag
	jr ++
@lost:
	call unsetGlobalFlag
++
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	ret
+
	; À la 3e profondeur (5:d2), Link a trouvé le calme : Bulle lui apprendra le contre parfait
	ld a,(wActiveRoom)
	cp $d2
	ret c
	ld a,GLOBALFLAG_BALLADE_CONTRE_PRET
	jp setGlobalFlag

@breathe:
	ld a,(wTextIsActive)
	or a
	ret nz
	; (pas pendant que Link tient un trésor au-dessus de sa tête)
	ld a,(wDisabledObjects)
	and $81
	ret nz

	; Remonter par la surface (en haut de 1 m, en nageant vers le haut : sinon Link, qui flotte,
	; ressortirait dès son arrivée)
	ld a,(wActiveRoom)
	cp FOSSE_FIRST_ROOM
	jr nz,+
	ld a,(w1Link.yh)
	cp $0c
	jr nc,+
	ld a,(wGameKeysPressed)
	and BTN_UP
	jr nz,++
	; (pas plus haut : il n'y a pas de salle au-dessus)
	ld a,$0c
	ld (w1Link.yh),a
	jr +
++
	call interactionIncState
	jp fosseSurface
+
	call interactionDecCounter1
	ret nz
	ld (hl),FOSSE_FRAMES
	ld hl,wLinkHealth
	ld a,(hl)
	cp $03
	jr c,+
	dec (hl)
	ret
+
	; À bout de souffle
	ld a,GLOBALFLAG_BALLADE_RATE
	call setGlobalFlag
	call interactionIncState
	ld bc,TX_5ae2
	jp showText

; Trop bas : « l'eau est noire » (une fois Link arrivé dans la salle : sinon la boîte est refusée)
@tooDeep:
	ld a,(wScrollMode)
	and $01
	ret z
	call interactionIncState
	ld bc,TX_5ae7
	jp showText

; Le texte lu : l'écran devient noir, Link ne bouge plus
@darken:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),75
	ld a,$01
	ld (wDisabledObjects),a
	jp fadeoutToBlack

; Une syncope : Bulle remonte Link (et s'en moquera au club)
@faint:
	call interactionDecCounter1
	ret nz
	ld a,GLOBALFLAG_BALLADE_SYNCOPE
	call setGlobalFlag
	ld a,GLOBALFLAG_BALLADE_RATE
	call setGlobalFlag
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	ret

;;
; Attendre la fin du texte, puis Bulle remonte Link : le club de plongée (3:24), devant elle ; il y reprend son souffle
; (fossePool)
fosseSurface:
	ld a,(wTextIsActive)
	or a
	ret nz
	; (après une syncope, l'écran est déjà noir : pas de fondu au blanc, il se rallume au club)
	ld a,GLOBALFLAG_BALLADE_SYNCOPE
	call checkGlobalFlag
	ld b,$03 ; fondu
	jr z,+
	ld b,$01 ; d'un coup
+
	ld a,$83
	ld (wWarpDestGroup),a
	ld a,$24
	ld (wWarpDestRoom),a
	; avec la Master Sword : au milieu de la pièce, pas sous Bulle (la lame levée la cacherait)
	ld a,(wSwordLevel)
	cp $03
	ld a,$53
	jr nz,+
	ld a,$65
+
	ld (wWarpDestPos),a
	xor a
	ld (wWarpTransition),a
	ld (wDisabledObjects),a
	ld (wDisableScreenTransitions),a
	ld a,b
	ld (wWarpTransition2),a
	ld a,SND_SPLASH
	call playSound
	jp interactionDelete


; ==================================================================================================
; La Master Sword (subid $35), plantée dans le sable au fond de la Fosse (5:d7, 8 m) : Link la
; touche (ou A) -> elle passe au-dessus de sa tête (TREASURE_SWORD, niveau 3, TX_001e), puis Bulle le
; remonte (TX_5ae4). Partie si Link l'a déjà. Pour descendre à 8 m, il faut huit couplets (fosseAir).
; ==================================================================================================
masterSword:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @textOn
	.dw @textOff
	.dw @text
	.dw fosseSurface
	.dw npcWaitText

@init:
	ld a,(wSwordLevel)
	cp $03
	jp nc,interactionDelete
	call npcInit
	; (sous l'eau, Link ne s'approche pas autant : une boîte plus grande pour A)
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$0c
	inc l
	ld (hl),$08
	ret

@idle:
	; (en vue de côté, il suffit de la toucher ; A marche aussi)
	call objectCheckCollidedWithLink
	jr c,+
	call npcCheckTalk
	ret z
+
	xor a
	ld (wDisabledObjects),a
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),30
	call objectSetInvisible
	call objectUnmarkSolidPosition
	ld a,TREASURE_SWORD
	ld c,$02
	jp giveTreasureAboveLinkSubid

@textOn:
	; (le texte du trésor commence... ; en vue de côté, l'objet ne tourne pas pendant le texte :
	; on attend un peu, puis la fin du texte)
	call interactionDecCounter1
	ret nz
	jp interactionIncState

@textOff:
	; (... et finit)
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),40
	ret

@text:
	call interactionDecCounter1
	ret nz
	call interactionIncState
	ld a,GLOBALFLAG_BALLADE_LEGENDE
	call setGlobalFlag
	ld bc,TX_5ae4
	jp showText


; ==================================================================================================
; Un trésor flottant de la Fosse (subid $55 ; 5:d1 : 20 rubis, 5:d2 : le quart de cœur, 5:d3 : 30
; rubis). En vue de côté, plus de coffres : INTERAC_TREASURE, posé dans l'eau ; il met le drapeau $20
; de la salle quand Link le prend (ses données ont le bit 3), le même que les anciens coffres (déjà
; pris : rien). Le quart de cœur scintille.
; ==================================================================================================
fosseTreasure:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@sparkle
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	jp nz,interactionDelete
	call interactionIncState
	ld l,Interaction.counter1
	ld (hl),20
	ld a,(wActiveRoom)
	ld bc,TREASURE_OBJECT_HEART_PIECE_00
	cp $d2
	jr z,+
	ld bc,TREASURE_OBJECT_RUPEES_0b
	cp $d1
	jr z,+
	ld bc,TREASURE_OBJECT_RUPEES_0c
+
	call createTreasure
	ret nz
	jp objectCopyPosition

; Une étincelle de temps en temps autour du quart de cœur, tant qu'il est là
@sparkle:
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	jp nz,interactionDelete
	ld a,(wActiveRoom)
	cp $d2
	ret nz
	call interactionDecCounter1
	ret nz
	ld (hl),40
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_SPARKLE
	inc l
	ld (hl),$00
	push hl
	call getRandomNumber
	pop hl
	ld b,a
	and $0f
	sub $08
	ld e,Interaction.yh
	ld c,a
	ld a,(de)
	add c
	ld l,Interaction.yh
	ld (hl),a
	ld a,b
	swap a
	and $0f
	sub $08
	ld c,a
	ld e,Interaction.xh
	ld a,(de)
	add c
	ld l,Interaction.xh
	ld (hl),a
	ret


; ==================================================================================================
; Ganon (subid $36, dans 5:c7 ; il pose son arène 5:f5) ne craint que la Master Sword. Sans elle,
; son mode de collision devient celui d'un ennemi invincible (ENEMYCOLLISION_PODOBOO : l'épée
; rebondit, « bump », au lieu de le faire souffrir pour rien) ; sa vie revient quand même
; s'il en perdait. Au premier coup, Marine parle de la Fosse (TX_5ae5) et propose de sortir ($52) ;
; la tour garde le souvenir de l'essai (bit 5 de la salle 5:c7), effacé quand Link revient avec l'épée
; (Ganon est alors couvert de boue : balladePrison.ganonTalk, ganonMud).
; Il est bien trop fort : au premier coup reçu, il ne reste qu'un demi-cœur, et Marine crie qu'il faut partir (TX_5cf1),
; puis TX_5ae5 ; le deuxième achève Link.
; Avec l'épée, au premier coup reçu, une fois : le temps est avec Link (TX_5cf0, le Sablier).
; var30 : sa vie de départ ; var31 : Marine a parlé de la Fosse ; var32 : les cœurs de Link à l'image d'avant ;
; var33 : les coups reçus ; var34 : 2 quand Link a eu son répit (@respite).
; ==================================================================================================
ganonGuard:
	ld a,(wSwordLevel)
	cp $03
	jr c,@noSword
	ld hl,wGroup5RoomFlags+$c7
	bit 5,(hl)
	jr z,@sword
	ld a,(wTextIsActive)
	ld b,a
	ld a,(wDisabledObjects)
	or b
	ret nz
	res 5,(hl)
	ret

; Avec la Master Sword : le conseil de Marine, au premier coup reçu
@sword:
	ld a,GLOBALFLAG_BALLADE_TEMPS
	call checkGlobalFlag
	jp nz,interactionDelete
	ld a,TREASURE_14
	call checkTreasureObtained
	jp nc,interactionDelete
	call @linkHurt
	ret nc
	ld a,(wLinkHealth)
	or a
	ret z
	ld a,GLOBALFLAG_BALLADE_TEMPS
	call setGlobalFlag
	ld bc,TX_5cf0
	jp showText

; Link vient-il de perdre des cœurs ?
; @param[out]	b	les cœurs d'avant
; @param[out]	cflag	c : oui
@linkHurt:
	ld e,Interaction.var32
	ld a,(de)
	ld b,a
	ld a,(wLinkHealth)
	ld (de),a
	cp b
	ret

@noSword:
	call @linkHurt
	jr nc,@guard
	ld hl,wLinkHealth
	ld e,Interaction.var33
	ld a,(de)
	inc a
	ld (de),a
	dec a
	jr z,+
	; le deuxième coup : c'est fini ; au retour, Marine le console (balladePrison.kidnap)
	ld (hl),$00
	ld hl,wBalladeTreeArrival
	set 6,(hl)
	ret
+
	; le premier : un demi-cœur
	ld a,$02
	ld (hl),a
	ld e,Interaction.var32
	ld (de),a
	ld a,SND_BALLADE_GULL
	call playSound
	ld bc,TX_5cf1
	jp showText

@guard:
	; (le cri de Marine lu : la Fosse, si elle n'en a pas encore parlé)
	ld e,Interaction.var33
	ld a,(de)
	or a
	jr z,+
	ld a,(wTextIsActive)
	or a
	ret nz
	call @hit
	call @respite
+
	ld h,FIRST_ENEMY_INDEX
-
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,+
	inc l
	ld a,(hl)
	cp ENEMY_GANON
	jr z,@found
+
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,-
	ret

; Après le premier coup reçu, les textes de Marine lus : Link clignote deux secondes, invincible (le temps
; de s'écarter de Ganon, ou d'ouvrir le menu). À la première image, le texte de la Fosse va s'ouvrir
@respite:
	ld h,d
	ld l,Interaction.var34
	ld a,(hl)
	cp $02
	ret z
	inc (hl)
	or a
	ret z
	ld a,120
	ld (w1Link.invincibilityCounter),a
	ret

@found:
	; Invincible : le mode de Ganon (bit 7 : ses phases ouvrent et ferment les coups) devient celui
	; d'un podoboo
	ld l,Enemy.enemyCollisionMode
	ld a,(hl)
	ld b,a
	and $7f
	cp ENEMYCOLLISION_GANON
	jr nz,+
	ld a,b
	and $80
	or ENEMYCOLLISION_PODOBOO
	ld (hl),a
+
	; Frappé ? (invincible, il ne note plus les coups : l'épée de Link contre lui, à 20 pixels)
	ld a,(w1WeaponItem.enabled)
	or a
	jr z,@health
	ld a,(w1WeaponItem.id)
	cp ITEM_SWORD
	jr nz,@health
	ld l,Enemy.yh
	ld a,(w1WeaponItem.yh)
	sub (hl)
	call @abs
	cp 20
	jr nc,@health
	ld l,Enemy.xh
	ld a,(w1WeaponItem.xh)
	sub (hl)
	call @abs
	cp 20
	jr c,@hit
@health:
	ld l,Enemy.health
	ld e,Interaction.var30
	ld a,(de)
	or a
	jr nz,+
	ld a,(hl)
	ld (de),a
	ret
+
	ld b,a
	ld a,(hl)
	cp b
	ret nc
	ld (hl),b
@hit:
	ld e,Interaction.var31
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	ld hl,wGroup5RoomFlags+$c7
	set 5,(hl)
	ld b,$52
	jp ganonEscapeSpawn

@abs:
	bit 7,a
	ret z
	cpl
	inc a
	ret

;;
; Crée l'interaction de la sortie : b = $51 (la question seule), $52 (la Fosse, puis la question)
ganonEscapeSpawn:
	call getFreeInteractionSlot
	ret nz
	ld (hl),INTERAC_BALLADE_OBJECT
	inc l
	ld (hl),b
	ret

; ==================================================================================================
; Devant Ganon sans la Master Sword (subids $51, $52) :
; Marine casse le quatrième mur, TX_5ae5 : « Moi, à ta place, je ferais Sauvegarder et Quitter...
; on n'a jamais eu cette discussion ! Va trouver la Master Sword, le Zora en sait quelque chose ». Le
; joueur sauvegarde et quitte : il reprend au début de la tour (le point de retour est l'entrée
; depuis que Marine est libre : balladePrison.cagedMarine). $52 : le premier coup sur Ganon ;
; $51 : Select (marineTalk), devant Ganon sans l'épée.
; ==================================================================================================
ganonEscape:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call interactionIncState
	ld hl,wGroup5RoomFlags+$c7
	set 5,(hl)
	; (au prochain chargement de la partie, elle félicitera Link : balladePrison.kidnap)
	ld hl,wBalladeTreeArrival
	set 7,(hl)
	ld bc,TX_5ae5
	jp showText
+
	ld a,(wTextIsActive)
	or a
	ret nz
	jp interactionDelete


; ==================================================================================================
; L'auberge (subid $54, 3:9e) : après le chapitre 5, tant que le quiz n'est pas réussi,
; Marine, en mouette, veut parler à Link « en face à face » : va dormir ! (TX_5b7b, à chaque entrée).
; Le lit mène à l'auberge du Songe (2:9e), où elle a son corps : elle fouille les poches de Link
; (photoScene), puis le quiz (marineQuiz). L'aubergiste n'est pas là (balladeNpc.s) : ils sont seuls.
; ==================================================================================================
inviteDream:
	call waitRoomReady
	ret nz
	call innSceneDue
	jp nz,interactionDelete
	ld bc,TX_5b7b
	call showText
	jp interactionDelete

;;
; z : la scène de l'auberge est à venir (après le chapitre 5, le quiz pas encore réussi, pas
; pendant la fin d'un chapitre)
innSceneDue:
	ld a,(wEssencesObtained)
	and $10
	jr z,@no
	ld a,(wBalladeEnding)
	or a
	ret nz
	ld a,GLOBALFLAG_BALLADE_QUIZ
	jp checkGlobalFlag
@no:
	or $01
	ret


; ==================================================================================================
; Les photos de Cocolint (subid $37, à l'auberge du Songe 2:9e) : une fois le
; chapitre 5 fini (l'essence 5, le souvenir de la maison de Tarkin), Link vient dormir (inviteDream) ;
; Marine, humaine, fouille ses poches (« fais voir... », elle s'agite contre lui, ça froisse) :
; « J'AI TROUVÉ ÇA DANS TES POCHES ! », les photos de Link's Awakening (TX_5ae8), une fois
; (GLOBALFLAG_BALLADE_PHOTOS) ; puis CUTSCENE_BALLADE_PHOTOS (code/ages/cutscenes/photos.s), qui
; ramène Link sur sa case. La première fois dans l'auberge du Songe, Marine serre d'abord Link dans
; ses bras (marineHumanScript, le drapeau $40 de la salle) : les photos attendent la visite suivante.
; ==================================================================================================
photoScene:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @look
	.dw @rummage
	.dw @waitText

@init:
	call waitRoomReady
	ret nz
	ld a,(wEssencesObtained)
	and $10
	jp z,interactionDelete
	ld a,(wBalladeEnding)
	or a
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_PHOTOS
	call checkGlobalFlag
	jp nz,interactionDelete
	call getThisRoomFlags
	and $40
	jp z,interactionDelete
	; (entré par la porte et non par le lit : elle attend que Link soit près d'elle pour le fouiller)
	ld a,(w1Link.yh)
	cp $48
	ret nc
	ld a,(w1Link.xh)
	cp $50
	ret c
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld bc,TX_5b7c
	jp showText

@look:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	ld e,Interaction.counter1
	ld a,72
	ld (de),a
	ret

	; Elle fouille : elle s'agite contre Link (2 pixels à droite, à gauche, toutes les 8 images :
	; elle revient à sa place), ça froisse
@rummage:
	call interactionDecCounter1
	jr z,@found
	ld a,(hl)
	and $07
	ret nz
	ld b,(hl)
	ld a,SND_MENU_MOVE
	call playSound
	call findHumanMarine
	ret nz
	ld l,Interaction.xh
	ld a,$02
	bit 3,b
	jr nz,+
	ld a,-$02
+
	add (hl)
	ld (hl),a
	ret
@found:
	call interactionIncState
	ld a,SND_PICKUP
	call playSound
	ld bc,TX_5ae8
	jp showText

@waitText:
	ld a,(wTextIsActive)
	or a
	ret nz
	; (seulement maintenant : le quiz, dans la même salle, attend les photos)
	ld a,GLOBALFLAG_BALLADE_PHOTOS
	call setGlobalFlag
	; (la case de Link, pour y revenir après les photos)
	ld a,(w1Link.yh)
	and $f0
	ld b,a
	ld a,(w1Link.xh)
	swap a
	and $0f
	or b
	ld (wTmpcbbf),a
	ld a,CUTSCENE_BALLADE_PHOTOS
	ld (wCutsceneTrigger),a
	jp interactionDelete


; ==================================================================================================
; Les gardes de la Tour Sans-Nuit (subid $38, balladeGardes.s) : les Veilleurs (ENEMY_AMBI_GUARD) y sont des fantômes de cauchemar : palette 6
; (PALH_FANTOME), ils scintillent ; s'ils voient Link (leur état $0f : le « ! »), Marine crie
; « Link? Link?! LIIINK! » (TX_5aec, une fois par entrée), puis Link se réveille à l'escalier
; (ambiGuard.s, donjon 8). var30 : Marine a crié.
; ==================================================================================================
ghostVeil:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,+
	call interactionIncState
	ld a,PALH_FANTOME
	call loadPaletteHeader
+
	ld h,FIRST_ENEMY_INDEX
@nextEnemy:
	ld l,Enemy.enabled
	ld a,(hl)
	or a
	jr z,@skip
	inc l
	ld a,(hl)
	cp ENEMY_AMBI_GUARD
	jr nz,@skip
	; leur couleur
	ld l,Enemy.oamFlagsBackup
	ld a,(hl)
	and $f8
	or $06
	ldi (hl),a
	ld (hl),a
	; ils scintillent (cachés une image sur quatre)
	ld l,Enemy.visible
	ld a,(wFrameCounter)
	and $03
	jr nz,+
	res 7,(hl)
	jr ++
+
	set 7,(hl)
++
	; vu ?
	ld l,Enemy.state
	ld a,(hl)
	cp $0f
	jr c,@skip
	ld e,Interaction.var30
	ld a,(de)
	or a
	jr nz,@skip
	inc a
	ld (de),a
	push hl
	; (Link prisonnier : Marine est en cage ; c'est le garde qui crie, balladePrison.s)
	ld a,GLOBALFLAG_BALLADE_PRISON
	call checkGlobalFlag
	ld bc,TX_5aec
	jr z,+
	ld bc,TX_5c37
+
	call showText
	pop hl
@skip:
	inc h
	ld a,h
	cp LAST_ENEMY_INDEX+1
	jr c,@nextEnemy
	ret


; ==================================================================================================
; Le quiz de Marine (subid $39, à l'auberge du Songe 2:9e) : juste après les photos
; (GLOBALFLAG_BALLADE_PHOTOS), « on va voir si tu as tout oublié de l'île Cocolint ! » : six
; questions sur Link's Awakening (@questions : le texte, la bonne réponse ; $ff = pas notée : sa
; mère, Marine raconte), la blague de Tarkin (Mario) et sa tirade (« ne joue pas avec mon cœur »).
; Tout juste : un bisou (GLOBALFLAG_BALLADE_QUIZ) ; sinon, on recommence à la prochaine visite.
; Musique : MUS_BALLADE_QUIZ (music/quiz.txt, « Qui veut gagner des millions »), lancée sur
; « QUESTION ! » (le début de la première question), puis celle de l'auberge.
; var30 : la question ; var31 : les bonnes réponses ; var32 : la tirade est dite.
; ==================================================================================================
.define QUIZ_QUESTIONS 6
.define QUIZ_SCORED 5

marineQuiz:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @ask
	.dw @answer
	.dw @react
	.dw @kiss
	.dw @end

@init:
	call waitRoomReady
	ret nz
	ld a,(wBalladeEnding)
	or a
	jp nz,interactionDelete
	ld a,GLOBALFLAG_BALLADE_PHOTOS
	call checkGlobalFlag
	jp z,interactionDelete
	ld a,GLOBALFLAG_BALLADE_QUIZ
	call checkGlobalFlag
	jp nz,interactionDelete
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld bc,TX_5aee
	jp showText

	; La question suivante, ou la fin
@ask:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var30
	ld a,(de)
	cp QUIZ_QUESTIONS
	jr nc,@finish
	; (la musique part sur « QUESTION ! », au début de la première)
	or a
	jr nz,+
	ld a,MUS_BALLADE_QUIZ
	call playSound
	xor a
+
	add a
	ld hl,@questions
	rst_addAToHl
	ld c,(hl)
	ld b,>TX_5aef
	call interactionIncState
	jp showText

@finish:
	ld e,Interaction.var31
	ld a,(de)
	cp QUIZ_SCORED
	ld bc,TX_5a49
	ld a,$05
	jr c,+
	ld bc,TX_5afe
	ld a,$04
+
	ld e,Interaction.state
	ld (de),a
	jp showText

	; La réponse : bonne, mauvaise, ou pas notée (sa mère : Marine raconte)
@answer:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var30
	ld a,(de)
	ld c,a
	inc a
	ld (de),a
	ld a,c
	add a
	inc a
	ld hl,@questions
	rst_addAToHl
	ld a,(hl)
	ld b,a
	ld e,Interaction.state
	ld a,$03
	ld (de),a
	ld a,b
	cp $ff
	ld bc,TX_5af8
	jp z,showText
	ld a,(wSelectedTextOption)
	cp (hl)
	ld bc,TX_5afd
	jp nz,showText
	ld e,Interaction.var31
	ld a,(de)
	inc a
	ld (de),a
	; (Tarkin : la blague de Mario)
	ld e,Interaction.var30
	ld a,(de)
	cp QUIZ_QUESTIONS
	ld bc,TX_5afa
	jp z,showText
	ld bc,TX_5afc
	jp showText

	; Après la dernière question, la tirade (« comme si ta vie était un jeu ! »)
@react:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.var30
	ld a,(de)
	cp QUIZ_QUESTIONS
	jr c,@next
	ld e,Interaction.var32
	ld a,(de)
	or a
	jr nz,@next
	inc a
	ld (de),a
	ld bc,TX_5afb
	jp showText
@next:
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ret

	; Tout juste : « ferme les yeux »... un bisou
@kiss:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld a,GLOBALFLAG_BALLADE_QUIZ
	call setGlobalFlag
	ld a,(wLinkMaxHealth)
	ld (wLinkHealth),a
	ld a,SND_FAIRYCUTSCENE
	call playSound
	call interactionIncState
	ld bc,TX_5aff
	jp showText

@end:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	; (la musique de la salle revient)
	ld a,(wActiveMusic)
	call playSound
	jp interactionDelete

; Les questions : le texte (bas), la bonne réponse ($ff : pas notée)
@questions:
	.db <TX_5aef, $02 ; le village où Marine a chanté : des Animaux
	.db <TX_5af4, $01 ; le morse : il a plongé
	.db <TX_5af5, $00 ; le noble au château : Richard
	.db <TX_5af6, $00 ; l'animal totem : le Coq Volant
	.db <TX_5af7, $ff ; sa mère (personne ne le sait)
	.db <TX_5af9, $00 ; Tarkin fait penser à : Mario


; ==================================================================================================
; Hameau-Grelot (île 2), le Songe. Tic et Tac (subids $3c et $3d,
; le terrain de jeu 1:20) jouent à cache-cache sans se cacher ; leur parler lance le jeu
; (GLOBALFLAG_BALLADE_CACHE). Dans le Songe, un jumeau se cache dans cinq salles (subid $3e) ; trouvé,
; c'est le drapeau $40 de sa salle du Songe (groupe 0). Les cinq trouvés : Tic donne un quart de
; cœur (ROOMFLAG_ITEM de 1:20). Le cerf-volant ($3f) dit où ils sont.
; ==================================================================================================

; Les salles du Songe (groupe 0) où un jumeau se cache : le bois, le manège, le jardin des toupies, la
; colline (sous l'arbre du cerf-volant), l'îlot du château de sable (par le pont-levis du Songe)
twinRooms:
	.db $10, $02, $23, $01, $13, $ff

;;
; @param[out]	c	Le nombre de cachettes trouvées (0 à 5)
countFoundTwins:
	ld hl,twinRooms
	ld c,$00
@next:
	ldi a,(hl)
	cp $ff
	ret z
	push hl
	push bc
	ld b,a
	xor a
	call getRoomFlags
	pop bc
	pop hl
	and $40
	jr z,@next
	inc c
	jr @next

;;
; Le nombre a (0 à 99), en BCD, pour \num1
setTextNumber:
	call hexToDec
	ld (wTextNumberSubstitution),a
	xor a
	ld (wTextNumberSubstitution+1),a
	ret

;;
; Tic ($3c) et Tac ($3d), au terrain de jeu (1:20)
twins:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw npcInit
	.dw @idle
	.dw npcWaitText
	.dw @gift

@idle:
	call interactionAnimateAsNpc
	call npcCheckTalk
	ret z
	ld e,Interaction.subid
	ld a,(de)
	cp $3d
	jr z,@tac
	; Tic. Le quart de cœur déjà donné : ils jouent
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	ld bc,TX_5b52
	jr nz,@say
	; La première fois : le jeu commence
	ld a,GLOBALFLAG_BALLADE_CACHE
	call checkGlobalFlag
	jr nz,+
	ld a,GLOBALFLAG_BALLADE_CACHE
	call setGlobalFlag
	ld bc,TX_5b4f
	jr @say
+
	call countFoundTwins
	ld a,c
	cp $05
	jr nc,@allFound
	call setTextNumber
	ld bc,TX_5b50
@say:
	ld a,$02
	jp npcSay
@allFound:
	ld a,$03
	ld bc,TX_5b51
	jp npcSay
@tac:
	call getThisRoomFlags
	and ROOMFLAG_ITEM
	ld bc,TX_5b54
	jr nz,@say
	ld bc,TX_5b53
	jr @say

@gift:
	ld a,(wTextIsActive)
	or a
	ret nz
	call getThisRoomFlags
	set 5,(hl) ; ROOMFLAG_ITEM
	ldbc TREASURE_HEART_PIECE, $00
	call giveTreasureAtLink
	; et l'Anneau d'Armure
	ld a,ARMOR_RING_L1
	ld bc,TREASURE_OBJECT_RING_2a
	call balladeRingReward
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.state
	inc a
	ld (de),a
	ret

;;
; Un jumeau caché ($3e), dans le Songe. On ne le voit pas : de temps en
; temps, un petit mouvement le trahit, des feuilles qui bougent au-dessus d'un buisson ou le bout de
; son bonnet qui dépasse (twinHints). Là seulement quand le jeu a commencé et qu'il n'a pas encore
; été trouvé ici. A devant sa cachette : trouvé ! Il se montre pendant qu'il parle,
; puis un petit nuage, il file.
; var30 : sa hauteur de départ ; var34 : 1 pendant le petit mouvement (surtout pas var31 : c'est
; pressedAButton ; les jumeaux se trouvaient tout seuls au bout de deux secondes) ; var32-33 : son image et sa
; palette à lui (avant l'indice)
hidingTwin:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @found

@init:
	ld a,GLOBALFLAG_BALLADE_CACHE
	call checkGlobalFlag
	jp z,interactionDelete
	call getThisRoomFlags
	and $40
	jp nz,interactionDelete
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$0c
	inc l
	ld (hl),$0a
	ld l,Interaction.yh
	ld a,(hl)
	ld l,Interaction.var30
	ld (hl),a
	ld l,Interaction.oamTileIndexBase
	ld a,(hl)
	ld l,Interaction.var32
	ldi (hl),a
	ld l,Interaction.oamFlags
	ld a,(hl)
	ld l,Interaction.var33
	ld (hl),a
	; Son indice : des feuilles (image 6, palette 0) ou le bonnet (image 7, palette 1)
	ld a,(wActiveRoom)
	ld b,a
	ld hl,twinHints
-
	ldi a,(hl)
	cp b
	jr z,+
	inc hl
	inc hl
	jr -
+
	; (dessiné plus haut, sans bouger la cachette : Interaction.zh)
	ldi a,(hl)
	ld e,a
	ld a,(hl)
	ld l,e
	ld e,Interaction.zh
	ld (de),a
	ld a,l
	ld b,$18
	ld c,$00
	or a
	jr z,+
	ld b,$1c
	ld c,$01
+
	ld h,d
	ld l,Interaction.oamTileIndexBase
	ld a,(hl)
	add b
	ld (hl),a
	ld l,Interaction.oamFlags
	ld a,(hl)
	and $f8
	or c
	ld (hl),a
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	call objectSetInvisible
	jr @wait

@idle:
	; (pas solide : son buisson l'est déjà ; invisible, il arrêtait Link devant rien)
	call npcCheckTalkNotSolid
	jr nz,@foundHere
	ld h,d
	ld l,Interaction.counter1
	dec (hl)
	jr z,@phase
	; Pendant le mouvement : il monte d'un pixel toutes les huit images
	ld l,Interaction.var34
	ld a,(hl)
	or a
	ret z
	ld l,Interaction.counter1
	ld a,(hl)
	and $07
	ret nz
	ld l,Interaction.yh
	dec (hl)
	ret

; Fin d'une attente : le petit mouvement ; fin du mouvement : on attend de nouveau
@phase:
	ld l,Interaction.var34
	ld a,(hl)
	xor $01
	ld (hl),a
	jr z,@wait
	ld l,Interaction.var30
	ld a,(hl)
	ld l,Interaction.yh
	ld (hl),a
	ld l,Interaction.counter1
	ld (hl),32
	jp objectSetVisible82

; De 1,5 à 3 secondes sans rien
@wait:
	call objectSetInvisible
	call getRandomNumber
	and $5f
	add 90
	ld e,Interaction.counter1
	ld (de),a
	ret

@foundHere:
	call getThisRoomFlags
	set 6,(hl)
	; il se montre, lui, dans sa cachette
	ld h,d
	ld l,Interaction.var32
	ldi a,(hl)
	ld b,(hl)
	ld l,Interaction.oamTileIndexBase
	ld (hl),a
	ld l,Interaction.oamFlags
	ld (hl),b
	ld l,Interaction.var30
	ld a,(hl)
	ld l,Interaction.yh
	ld (hl),a
	ld l,Interaction.zh
	ld (hl),$00
	call objectSetVisible82
	ld a,SND_SOLVEPUZZLE
	call playSound
	call countFoundTwins
	ld a,$05
	sub c
	ld bc,TX_5b56
	jr z,+
	call setTextNumber
	ld bc,TX_5b55
+
	ld a,$02
	jp npcSay

@found:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	ld e,Interaction.start
	call objectRemoveFromAButtonSensitiveObjectList
	; un petit nuage, il file
	call objectCreatePuff
	jp interactionDelete

; Les cachettes : salle du Songe, son indice (0 : des feuilles qui bougent ; 1 : le bout d'un
; bonnet qui dépasse), sa hauteur de dessin (zh : le bonnet dépasse du haut de la cachette)
twinHints:
	.db $01, $00, $00 ; la colline : le buisson sous l'arbre du cerf-volant
	.db $10, $00, $00 ; le bois : un buisson
	.db $23, $00, $00 ; le jardin des toupies : les fleurs
	.db $02, $01, $f4 ; le manège : derrière le plateau
	.db $13, $01, $e6 ; l'îlot : derrière le grand château de sable (deux briques de haut)

;;
; Le vieux cerf-volant ($3f), dans l'arbre de la colline (1:01, 0:01). Dans le Réel, il est coincé ;
; dans le Songe, le vent le fait bouger et il parle : il voit où se cachent les jumeaux.
kite:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw npcWaitText

@init:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$0a
	inc l
	ld (hl),$08
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisible82

@idle:
	; Dans le Songe, le vent le balance (deux pixels, deux fois par seconde)
	ld a,(wActiveGroup)
	or a
	jr nz,+
	ld a,(wFrameCounter)
	and $1f
	jr nz,+
	ld h,d
	ld l,Interaction.xh
	ld a,(hl)
	xor $02
	ld (hl),a
+
	call npcCheckTalk
	ret z
	ld a,(wActiveGroup)
	or a
	ld bc,TX_5b57
	jr nz,@say
	ld a,GLOBALFLAG_BALLADE_CACHE
	call checkGlobalFlag
	ld bc,TX_5b58
	jr z,@say
	call countFoundTwins
	ld a,c
	cp $05
	ld bc,TX_5b59
	jr c,@say
	ld bc,TX_5b5a
@say:
	ld a,$02
	jp npcSay

;;
; Marine, la première fois qu'on entre dans ces salles du Songe ($40, invisible) : le jeu de l'oie
; (0:11), le pont-levis (0:13). Drapeau $80 de la salle du Songe.
dreamComment:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@wait
	call waitRoomReady
	ret nz
	ld a,(wTextIsActive)
	or a
	ret nz
	call getThisRoomFlags
	bit 7,(hl)
	jp nz,interactionDelete
	set 7,(hl)
	call interactionIncState
	ld a,$91
	ld (wDisabledObjects),a
	ld a,(wActiveRoom)
	cp $11
	ld bc,TX_5b5b
	jr z,+
	ld bc,TX_5b5c
+
	jp showText

@wait:
	ld a,(wTextIsActive)
	or a
	ret nz
	xor a
	ld (wDisabledObjects),a
	jp interactionDelete


; ==================================================================================================
; L'Œil de l'Insomnis (île 8) : la tour n'apparaît que quand le soleil et la lune sont dans le
; ciel en même temps. Deux vasques, sur les paupières : le soleil (subid $41, 1:c8) ne s'allume que
; dans le Réel, la lune ($42, 1:ca) que dans le Songe ; une graine de feu (le Lance-Graines) les
; allume. Allumées, elles le restent (drapeau $40 de 1:c8 pour le soleil, de 0:ca pour la lune) ; la
; porte de la tour attend les deux (towerDoor).
; ==================================================================================================

;;
; @param[out]	zflag	nz si le soleil et la lune brillent tous les deux
checkSunAndMoon:
	ld a,$01
	ld b,$c8
	call getRoomFlags
	and $40
	ret z
	xor a
	ld b,$ca
	call getRoomFlags
	and $40
	ret

;;
; Une vasque : le soleil ($41) ou la lune ($42)
brazier:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw npcWaitText

@init:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	call @flags
	and $40
	call nz,@showLit
	jp objectSetVisible82

;;
; @param[out]	a	Les drapeaux de sa salle (le soleil : 1:c8 ; la lune : 0:ca)
; @param[out]	hl	Leur adresse
@flags:
	ld e,Interaction.subid
	ld a,(de)
	cp $41
	ld a,$01
	ld b,$c8
	jr z,+
	xor a
	ld b,$ca
+
	jp getRoomFlags

; L'image allumée (l'image suivante de spr_ballade_grelot)
@showLit:
	ld h,d
	ld l,Interaction.oamTileIndexBase
	ld a,(hl)
	add $04
	ld (hl),a
	ret

@idle:
	call objectPreventLinkFromPassing
	call @flags
	and $40
	jr z,@unlit
	call npcCheckTalk
	ret z
	ld e,Interaction.subid
	ld a,(de)
	cp $41
	ld bc,TX_5b5e
	jr z,@say
	ld bc,TX_5b60
@say:
	ld a,$02
	jp npcSay

@unlit:
	call @findEmberSeed
	jr nz,@seed
	call npcCheckTalk
	ret z
	ld e,Interaction.subid
	ld a,(de)
	cp $41
	ld bc,TX_5b5d
	jr z,@say
	ld bc,TX_5b5f
	jr @say

; Une graine de feu la touche. Dans son monde (le soleil dans le Réel, la lune dans le Songe), elle
; s'allume ; sinon la flamme s'éteint, et Marine le remarque (une fois par visite)
@seed:
	ld e,Interaction.subid
	ld a,(de)
	cp $41
	ld a,(wActiveGroup)
	jr z,+
	xor $01
+
	cp $01
	jr nz,@wrongWorld
	call @flags
	set 6,(hl)
	call @showLit
	ld a,SND_LIGHTTORCH
	call playSound
	ld a,$91
	ld (wDisabledObjects),a
	; Les deux : Marine s'en réjouit
	call checkSunAndMoon
	ld bc,TX_5b61
	jr nz,@say
	ld e,Interaction.subid
	ld a,(de)
	cp $41
	ld bc,TX_5b5e
	jr z,@say
	ld bc,TX_5b60
	jr @say

@wrongWorld:
	ld e,Interaction.var30
	ld a,(de)
	or a
	ret nz
	inc a
	ld (de),a
	ld a,SND_ERROR
	call playSound
	ld a,$91
	ld (wDisabledObjects),a
	ld e,Interaction.subid
	ld a,(de)
	cp $41
	ld bc,TX_5b63
	jr z,@say
	ld bc,TX_5b62
	jr @say

;;
; @param[out]	zflag	nz si une graine de feu est tout près de la vasque
@findEmberSeed:
	ld h,FIRST_ITEM_INDEX
@nextItem:
	ld l,Item.enabled
	ld a,(hl)
	or a
	jr z,@notThis
	ld l,Item.id
	ld a,(hl)
	cp ITEM_EMBER_SEED
	jr nz,@notThis
	ld l,Item.yh
	ld e,Interaction.yh
	ld a,(de)
	sub (hl)
	add $0a
	cp $15
	jr nc,@notThis
	ld l,Item.xh
	ld e,Interaction.xh
	ld a,(de)
	sub (hl)
	add $0a
	cp $15
	jr nc,@notThis
	or $01
	ret
@notThis:
	inc h
	ld a,h
	cp LAST_ITEM_INDEX+1
	jr c,@nextItem
	xor a
	ret


;;
; Un coquillage-écho du Récif ($43) : le dessin (le coquillage de l'île de Marine), solide, sur une
; des cases que regarde echoShells (le grand, les trois petits)
echoShellSprite:
	ld e,Interaction.state
	ld a,(de)
	or a
	jp nz,objectPreventLinkFromPassing
	inc a
	ld (de),a
	call interactionInitGraphics
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	jp objectSetVisible82


; ==================================================================================================
; Les trois couleurs de Pinceau (Mont-Braise). Images : spr_ballade_braise (art/braise.txt).
; ==================================================================================================

;;
; Le cristal de soufre ($45), au milieu de la source chaude (1:1b) : on l'atteint à la nage (les
; Palmes de Zora) ; Link tout contre -> le jaune
sulphurCrystal:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	ld a,(wGroup1RoomFlags+$19)
	and PAINT_YELLOW
	jp nz,interactionDelete
	call interactionInitGraphics
	call interactionIncState
	jp objectSetVisible82

@idle:
	ld c,$0c
	call objectCheckLinkWithinDistance
	ret nc
	ld hl,wGroup1RoomFlags+$19
	set 1,(hl)
	ld a,SND_GETSEED
	call playSound
	ld bc,TX_5b6b
	call showText
	jp interactionDelete

;;
; Le foyer de la forge de Brasia ($46, 1:2a). A devant : trop chaud pour les mains ; le Boomerang
; qui passe dedans rapporte une braise -> l'orange. Les braises scintillent (glowImage).
forgeHearth:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw npcWaitText

@init:
	call glowInit
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisible82

@idle:
	call glowImage
	call objectPreventLinkFromPassing
	ld a,(wGroup1RoomFlags+$19)
	and PAINT_ORANGE
	jr nz,@taken
	ld b,ITEM_BOOMERANG
	call findItemNear
	jr nz,@ember
	call npcCheckTalk
	ret z
	ld bc,TX_5b6c
@say:
	ld a,$02
	jp npcSay

@taken:
	call npcCheckTalk
	ret z
	ld bc,TX_5b6f
	jr @say

@ember:
	ld hl,wGroup1RoomFlags+$19
	set 2,(hl)
	ld a,SND_GETSEED
	call playSound
	ld a,$91
	ld (wDisabledObjects),a
	ld bc,TX_5b6d
	jr @say

;;
; La pierre de lave ($47), sur l'îlot de la coulée du belvédère (1:2c). L'îlot est entouré de lave :
; on y arrive par le Songe (la lave y dort), puis la Lanterne. A devant -> le rouge.
lavaStone:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@idle
	ld a,(wGroup1RoomFlags+$19)
	and PAINT_RED
	jp nz,interactionDelete
	call glowInit
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	jp objectSetVisible82

@idle:
	call glowImage
	call objectPreventLinkFromPassing
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	ld e,Interaction.start
	call objectRemoveFromAButtonSensitiveObjectList
	ld hl,wGroup1RoomFlags+$19
	set 7,(hl)
	ld a,SND_GETSEED
	call playSound
	ld bc,TX_5b6e
	call showText
	jp interactionDelete

;;
; Un objet qui rougeoie : son image, solide (une case)
glowInit:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	ret

;;
; Les braises qui scintillent, la lave qui rougeoie : l'image suivante une fois sur deux (toutes les
; 16 images). En relatif (+4 / -4, var32 = l'image montrée ; pas var31 : c'est pressedAButton) :
; le jeu recale oamTileIndexBase quand les images changent de place en mémoire vidéo
; (updateTileIndexBaseForAllObjects)
glowImage:
	ld a,(wFrameCounter)
	swap a
	and $01
	ld h,d
	ld l,Interaction.var32
	cp (hl)
	ret z
	ld (hl),a
	or a
	ld l,Interaction.oamTileIndexBase
	ld a,(hl)
	jr z,+
	add $04
	ld (hl),a
	ret
+
	sub $04
	ld (hl),a
	ret

;;
; @param	b	L'objet de Link cherché (ITEM_BOOMERANG...)
; @param[out]	zflag	nz s'il est tout près (à moins de 12 pixels)
findItemNear:
	ld h,FIRST_ITEM_INDEX
@next:
	ld l,Item.enabled
	ld a,(hl)
	or a
	jr z,@notThis
	ld l,Item.id
	ld a,(hl)
	cp b
	jr nz,@notThis
	ld l,Item.yh
	ld e,Interaction.yh
	ld a,(de)
	sub (hl)
	add $0c
	cp $19
	jr nc,@notThis
	ld l,Item.xh
	ld e,Interaction.xh
	ld a,(de)
	sub (hl)
	add $0c
	cp $19
	jr nc,@notThis
	or $01
	ret
@notThis:
	inc h
	ld a,h
	cp LAST_ITEM_INDEX+1
	jr c,@next
	xor a
	ret


; ==================================================================================================
; L'entrée du Terrier des Serpents (subid $44, invisible, le cimetière de l'ouest 1:60) : la
; tombe-chapelle de travers (d9, en $37 ; la pancarte : « Une tombe n'est pas à sa place ici. »).
; Poussée, elle découvre l'escalier (dc) du Terrier (comme dans Ages : pushableTiles.s) ; le drapeau
; $40 de la salle s'en souvient, et en revenant, la tombe est poussée (au-dessus) et l'escalier
; ouvert. (C'est la seule tombe-chapelle du jeu : ailleurs, l'escalier n'irait nulle part.)
; ==================================================================================================
terrierTomb:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@watch
	call waitRoomReady
	ret nz
	call interactionIncState
	call getThisRoomFlags
	bit 6,a
	ret z
	ld c,$27
	ld a,$02
	call setTile
	ld c,$37
	ld a,$dc
	call setTile
	jp interactionDelete

@watch:
	ld a,(wRoomLayout+$37)
	cp $dc
	ret nz
	call getThisRoomFlags
	set 6,(hl)
	jp interactionDelete


; ==================================================================================================
; L'Easter Egg : la bague que Marine donne quand tout est fini (balladeFin.islandMarine).
; Portée, le miroir de sa maison ($48, à coté de l'armoire, 3:2a) se traverse : on fonce dedans
; (haut, un moment) et on se retrouve derrière, dans la salle secrète (5:ef, story/salles/
; ile_marine.txt) : les remerciements ($49, l'étagère), le sound test et le music test ($4a, $4b :
; un choix +1, -1, Jouer, Fin), et tout le monde ($4c : la foule et le bestiaire, balladeFoule.s). La porte de la
; salle secrète ramène chez Marine. Sans la bague, ce n'est qu'un miroir.
; ==================================================================================================

;;
; Le miroir ($48). var30 le temps que Link pousse contre lui. C'est la porte tournante de Link's
; Awakening DX : avec la bague, Link le pousse, le panneau tourne avec lui (les poses de DX,
; art/miroir.txt : Link pousse, aplati, le panneau de biais, la face, de biais) et il passe de
; l'autre côté. var31 : les images du tour ; var32 : l'image montrée (4 x la pose).
; Dès que la bague est au doigt, le bruit d'énigme résolue des donjons, le miroir
; disparaît, et la porte tournante de DX, avec sa silhouette (image 6), est là. var33 : 1 = la porte.
; Bague retirée : le miroir. Une fois la salle secrète vue, plus de bruit : la porte est déjà là en
; entrant. var34 : le temps d'arriver, avant que le miroir change.
easterMirror:
	; dans la salle secrète : sa porte à elle
	ld a,(wActiveGroup)
	cp $05
	jp z,@secretDoor
	ld e,Interaction.state
	ld a,(de)
	dec a
	jr z,@idle
	dec a
	jp z,@turn
	dec a
	jp z,@change
	ld a,$01
	ld (de),a
	call interactionInitGraphics
	ld e,Interaction.var34
	ld a,40
	ld (de),a
	ld a,(wGroup5RoomFlags+$ef)
	and ROOMFLAG_VISITED
	jr z,+
	ld a,(wActiveRing)
	cp BALLADE_EASTER_RING
	jr nz,+
	ld e,Interaction.var33
	ld a,$01
	ld (de),a
	ld a,$18
	call @setPose
+
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	; (la palette 7 : la 6 est celle de Tarkin, dans la pièce d'à côté)
	ld l,Interaction.oamFlagsBackup
	ld a,(hl)
	xor $01
	ldi (hl),a
	ld (hl),a
	ld a,PALH_TERRIER_SNAKES
	call loadPaletteHeader
	jp objectSetVisible82

@idle:
	call objectPreventLinkFromPassing
	ld h,d
	ld l,Interaction.var34
	ld a,(hl)
	or a
	jr z,+
	dec (hl)
	ret
+
	dec l ; var33
	ld a,(wActiveRing)
	cp BALLADE_EASTER_RING
	jr z,+
	; la bague n'est pas (ou plus) au doigt : un miroir
	bit 0,(hl)
	ret z
	ld (hl),$00
	xor a
	jp @setPose
+
	bit 0,(hl)
	jr nz,+
	; la bague vient d'être mise
	inc (hl)
	ld l,Interaction.state
	ld (hl),$03
	ld l,Interaction.var31
	ld (hl),$00
	ld a,SND_SOLVEPUZZLE
	jp playSound
+
	ld e,Interaction.var30
	; Link juste en dessous, tourné vers le haut, qui pousse
	ld a,(w1Link.direction)
	or a
	jp nz,@reset
	ld a,(wGameKeysPressed)
	and BTN_UP
	jp z,@reset
	ld h,d
	ld l,Interaction.xh
	ld a,(w1Link.xh)
	sub (hl)
	add $08
	cp $11
	jp nc,@reset
	ld l,Interaction.yh
	ld a,(w1Link.yh)
	sub (hl)
	cp $18
	jp nc,@reset
	ld a,(de)
	inc a
	ld (de),a
	cp 30
	ret c
	; il passe à travers : le panneau tourne avec lui (Link, caché, est dans les images du miroir)
	ld h,d
	ld l,Interaction.state
	ld (hl),$02
	ld l,Interaction.var31
	ld (hl),$00
	ld a,DISABLE_LINK
	ld (wDisabledObjects),a
	ld hl,w1Link.visible
	res 7,(hl)
	ld a,SND_SWORDSPIN
	jp playSound

; Le tour : 8 images par pose, comme DX (Link pousse, aplati, de biais, la face, la face, de
; biais de l'autre côté, de biais), puis le passage
@turn:
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	inc (hl)
	cp 7*8
	jr nc,@through
	rrca
	rrca
	rrca
	and $07
	ld hl,@turnPoses
	rst_addAToHl
	ld a,(hl)
;;
; L'image A (4 x la pose)
@setPose:
	; en relatif (var32 = l'image montrée) : le jeu recale oamTileIndexBase selon la place des
	; images en mémoire vidéo
	ld h,d
	ld l,Interaction.var32
	ld b,(hl)
	ld (hl),a
	sub b
	ld l,Interaction.oamTileIndexBase
	add (hl)
	ld (hl),a
	ret

@turnPoses:
	.db $04, $08, $0c, $14, $14, $10, $0c

; Le miroir s'efface en clignotant (24 images), et la porte apparaît
@change:
	call objectPreventLinkFromPassing
	ld h,d
	ld l,Interaction.var31
	ld a,(hl)
	inc (hl)
	cp 48
	jr c,+
	ld l,Interaction.state
	ld (hl),$01
	xor a
	jr @blink
+
	cp 24
	ld c,$00
	jr c,+
	ld c,$18
+
	push af
	ld a,c
	call @setPose
	pop af
@blink:
	and $04
	jp z,objectSetVisible82
	jp objectSetInvisible

@secretDoor:
	jpab balladeFoule.door

@through:
	xor a
	ld (wDisabledObjects),a
	ld hl,w1Link.visible
	set 7,(hl)
	ld a,$9c		; chez Marine -> la salle secrète (5:ef), en bas à droite, devant la porte
	ld (wWarpDestPos),a
	ld a,$85
	ld (wWarpDestGroup),a
	ld a,$ef
	ld (wWarpDestRoom),a
	xor a
	ld (wWarpTransition),a
	ld a,$03 ; fondu
	ld (wWarpTransition2),a
	ld a,SND_ENERGYTHING
	call playSound
	jp interactionDelete
@reset:
	xor a
	ld (de),a
	ret

;;
; La première image d'une étagère, d'un buste : A devant lui le fait parler (pressedAButton)
easterSensitive:
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$08
	inc l
	ld (hl),$08
	ld e,Interaction.pressedAButton
	jp objectAddToAButtonSensitiveObjectList

;;
; A devant lui : cf
easterPressed:
	ld e,Interaction.pressedAButton
	ld a,(de)
	or a
	ret z
	xor a
	ld (de),a
	scf
	ret

;;
; Les remerciements ($49), sur l'étagère
easterThanks:
	ld e,Interaction.state
	ld a,(de)
	or a
	jp z,easterSensitive
	call easterPressed
	ret nc
	ld bc,TX_5b73
	jp showText

;;
; Marine parle (Select, ailleurs que dans une salle qui a sa réplique ; balladeMarine.marineTalk) :
;
; Une vanne au hasard (TX_5beb-5bf4), puis
; « Bon, sérieux... » et l'indice du chapitre (TX_5bf5 + le nombre de couplets ; après la fin, 5bfd).
marineChat:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @joke
	.dw @hint
	.dw @end

@joke:
	call interactionIncState
	; Une fois sur deux, tant que l'épée est rouillée et que Brasia a encore son vinaigre
	; (le bit 7 du hasard : le bit 0 ne change pas à chaque tirage)
	call getRandomNumber
	rlca
	jr c,+
	ld a,(wSwordLevel)
	dec a
	jr nz,+
	ld a,TREASURE_BRACELET
	call checkTreasureObtained
	jr nc,+
	ld a,TREASURE_10
	call checkTreasureObtained
	ld bc,TX_5ccf
	jp nc,showText
+
	call getRandomNumber
	and $0f
	cp 10
	jr c,+
	sub 6
+
	add <TX_5beb
	ld c,a
	ld b,>TX_5beb
	jp showText

@hint:
	ld a,(wTextIsActive)
	or a
	ret nz
	call interactionIncState
	jpab balladeChante.hint

@end:
	ld a,(wTextIsActive)
	or a
	ret nz
	jp interactionDelete

;;
; Les coffres du forain ($5f la bombe, le démineur ; $60 le monstre, le Mamono ; $61 le Lynel, le
; Labyrinthe), sur sa plage (1:ac).
; Le jeu gagné en Dur (GLOBALFLAG_BALLADE_FORAIN_*), A : le
; coffre s'ouvre, le quart de cœur de ce jeu (son drapeau : le même qu'avant, pour la progression et
; la carte) ; sinon : « Fermé ». Le coffre : le vrai, une brique du décor ($41 fermé, $42 ouvert :
; copies des coffres d'Ages, tools/make_mamono.py, qui ne s'ouvrent pas tout seuls) ; l'objet n'est que
; son icône (art/forain.txt : la bombe ; le vrai Moblin masqué, le vrai Lynel ; animations $12 + n).
forainChest:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw npcWaitText

@init:
	call interactionInitGraphics
	call interactionIncState
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$06
	inc l
	ld (hl),$06
	call objectMarkSolidPosition
	ld e,Interaction.pressedAButton
	call objectAddToAButtonSensitiveObjectList
	call @index
	add $12
	call interactionSetAnimation
	call @showLid
	jp objectSetVisible82

@idle:
	call npcCheckTalk
	ret z
	call @heartFlag
	and (hl)
	jr nz,@empty
	; le jeu gagné en Dur ?
	call @index
	add GLOBALFLAG_BALLADE_FORAIN_CREUSE
	call checkGlobalFlag
	ld a,$02
	ld bc,TX_5c34
	jp z,npcSay
	; il s'ouvre : le quart de cœur
	call @heartFlag
	or (hl)
	ld (hl),a
	call @showLid
	ld a,SND_OPENCHEST
	call playSound
	ldbc TREASURE_HEART_PIECE, $00
	call giveTreasureAtLink
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	ret
@empty:
	xor a
	ld (wDisabledObjects),a
	ret

; Sa brique : le coffre fermé, ou ouvert (le quart pris)
@showLid:
	call @heartFlag
	and (hl)
	ld a,$41
	jr z,+
	inc a
+
	push af
	call objectGetShortPosition
	ld c,a
	pop af
	jp setTile

; @param[out]	a	0 la bombe, 1 le monstre, 2 le Lynel
@index:
	ld e,Interaction.subid
	ld a,(de)
	sub $5f
	ret

; @param[out]	hl	L'octet du drapeau de son quart de cœur
; @param[out]	a	Son masque ($80)
@heartFlag:
	call @index
	ld hl,@heartFlags
	rst_addDoubleIndex
	ldi a,(hl)
	ld h,(hl)
	ld l,a
	ld a,$80
	ret

@heartFlags:
	.dw wGroup1RoomFlags+$ac	; le démineur (le quart du Creuse-Rubis, en Difficile)
	.dw wGroup5RoomFlags+$ea	; le Mamono (l'arène)
	.dw wGroup5RoomFlags+$ee	; le grand huit des Lynels

;;
; Un moulin à vent ($5d, le Nid des Vents 1:66 et son Songe) :
; art/moulin.txt, 32 x 32, solide (sa tour). Ses ailes sont arrêtées ; la
; Sérénade du Vent les relance à la fin du chapitre 6 (l'essence 6) : elles tournent.
windmill:
	ld e,Interaction.state
	ld a,(de)
	or a
	jr nz,@run
	inc a
	ld (de),a
	call interactionInitGraphics
	ld h,d
	ld l,Interaction.collisionRadiusY
	ld (hl),$10
	inc l
	ld (hl),$08
	ld l,Interaction.var30
	ld (hl),$ff
	call objectSetVisible82
@run:
	call objectPreventLinkFromPassing
	ld a,(wEssencesObtained)
	and $20
	ld a,$10
	jr z,+
	inc a
+
	ld e,Interaction.var30
	ld b,a
	ld a,(de)
	cp b
	jp z,interactionAnimate
	ld a,b
	ld (de),a
	jp interactionSetAnimation

;;
; Les clins d'œil de la maison de Marine ($59-$5c, 3:2a) :
; A devant la commode (sa robe de Cocolint), la jarre (le
; champignon qui a changé Tarkin en raton laveur), la caisse (les coquillages secrets), la table
; (l'œuf, la Ballade du Poisson-Rêve) : TX_5be7 + (subid - $59)
marineWink:
	ld e,Interaction.state
	ld a,(de)
	or a
	jp z,easterSensitive
	call easterPressed
	ret nc
	ld e,Interaction.subid
	ld a,(de)
	sub $59
	add <TX_5be7
	ld c,a
	ld b,>TX_5be7
	jp showText

;;
; Le sound test ($4a) et le music test ($4b) : var30 le numéro, state 1 rien, 2 le choix affiché
easterJukebox:
	ld e,Interaction.state
	ld a,(de)
	rst_jumpTable
	.dw @init
	.dw @idle
	.dw @choice

@init:
	call easterSensitive
	ld e,Interaction.subid
	ld a,(de)
	cp $4a
	ld a,$4c		; (les bruitages : $4c-$d6)
	jr z,+
	ld a,$01		; (les musiques : $01-$4b)
+
	ld e,Interaction.var30
	ld (de),a
	ret

@idle:
	call easterPressed
	ret nc
@show:
	; le numéro pour \num1 (en BCD : les centaines dans l'octet haut)
	ld e,Interaction.var30
	ld a,(de)
	call hexToDec		; b les centaines, c les dizaines, a les unités
	ld l,a
	ld a,c
	swap a
	or l
	ld (wTextNumberSubstitution),a
	ld a,b
	ld (wTextNumberSubstitution+1),a
	ld e,Interaction.subid
	ld a,(de)
	cp $4a
	ld bc,TX_5b75
	jr z,+
	ld bc,TX_5b74
+
	call showText
	ld e,Interaction.state
	ld a,$02
	ld (de),a
	ret

@choice:
	ld a,(wTextIsActive)
	or a
	ret nz
	ld e,Interaction.state
	ld a,$01
	ld (de),a
	ld e,Interaction.var30
	ld a,(wSelectedTextOption)
	or a
	jr z,@plus
	dec a
	jr z,@minus
	dec a
	ret nz			; Fin
	; Jouer
	ld a,(de)
	call playSound
	jr @show
@plus:
	call @range
	ld a,(de)
	cp c
	jr nc,+
	inc a
	ld (de),a
	jr @show
+
	ld a,b
	ld (de),a
	jr @show
@minus:
	call @range
	ld a,(de)
	cp b
	jr z,+
	dec a
	ld (de),a
	jr @show
+
	ld a,c
	ld (de),a
	jr @show

; b, c = le premier et le dernier numéro
@range:
	push de
	ld e,Interaction.subid
	ld a,(de)
	pop de
	cp $4a
	ld bc,($4c<<8)|SND_BALLADE_GULL	; (plus loin, la table des sons est finie : le jeu plantait)
	ret z
	ld bc,$014b
	ret

;;
; La foule de la salle secrète, et les monstres du bestiaire ($4c, invisible)
easterBestiary:
	jpab balladeFoule.crowd
