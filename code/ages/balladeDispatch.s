; ==================================================================================================
; BALLADE: INTERAC_BALLADE_CREUSE ($eb) : chaque sous-type a son code, dans sa propre section
; (object_code/ages/interactions/balladeCreuse.s saute ici : la banque $10 est presque pleine).
; ==================================================================================================
dispatch:
	ld e,Interaction.subid
	ld a,(de)
	rst_jumpTable
	.dw @creuse		; $00 le Creuse-Rubis du forain (code/ages/balladeCreuse.s)
	.dw @pac		; $01 PAC-LINK, la borne de Tarkin (balladePac.s)
	.dw @mamono		; $02 l'arène du Mamono (balladeMamono.s)
	.dw @tresor		; $03 la carte au trésor (balladeTresor.s)
	.dw @box		; $04-$07 la boîte en carton, les gardes de la Tour (balladeGardes.s)
	.dw @ghostController
	.dw @gaze
	.dw @question
	.dw @cristal		; $08 l'énigme du Palais Givré, dans le Songe (balladeCristal.s)
	.dw @cage		; $09 la cage de Marine, dans la Tour (balladePrison.s)
	.dw @terrier		; $0a-$0f le Terrier des Serpents (balladeTerrier.s)
	.dw @soul
	.dw @rex
	.dw @gauntlet
	.dw @jar
	.dw @terrierGhost
	.dw @fin		; $10-$1f la fin du jeu et l'après-jeu (balladeFin.s)
	.dw @zelda
	.dw @epilogue
	.dw @marine
	.dw @islandMarine
	.dw @shell
	.dw @volley
	.dw @volleyBall
	.dw @volleyMarine
	.dw @follower		; $19-$1b Marine suit Link, avec son épée (balladeFin.s, balladeEpee.s)
	.dw @followSpawner
	.dw @marineSword
	.dw @songesNest		; $1c-$22 les Songes des Héros (balladeSonges.s)
	.dw @songesBubble
	.dw @songesForest
	.dw @songesFairy
	.dw @songesMasks
	.dw @songesMask
	.dw @songesSky
	.dw @vinaigre		; $23 le vinaigre dérouille l'épée (balladeVinaigre.s)
	.dw @zeldaVisit		; $24 Zelda en visite sur l'île de Marine (balladeFin.s)
	.dw @tarkinNeighbor	; $25 Tarkin, le voisin de Marine (balladeFin.s)
	.dw @ringGiver		; $26 un anneau gagné, donné quand la voie est libre (balladeFin.s)
	.dw @danseArrow		; $27-$28 le boss du Terrier en rythme : une flèche, les cibles (balladeTerrier.s)
	.dw @danseTargets
	.dw @dark		; $29 l'étage dans le noir (balladeDark.s)
	.dw @pattern		; $2a une énigme de blocs (balladePuzzles.s)
	.dw @refill		; $2b un pot : toujours des bombes (balladePuzzles.s)
	.dw @refill		; $2c un pot : toujours des graines de feu (balladePuzzles.s)
	.dw @volleyUmpire	; $2d-$2f le volley : Zelda arbitre, un chiffre du score, un cœur (balladeFin.s)
	.dw @volleyDigit
	.dw @volleyHeart
	.dw @friend		; $30-$32 la salle secrète : Marine, Zelda, Tarkin (balladeFoule.s)
	.dw @friend
	.dw @friend
	.dw @campfire		; $33 son feu de camp
	.dw @roulo		; $34-$38 le casse-pierres des Gorons : Roulo, la partie, la balle, la poutre, un rubis (balladeBriques.s)
	.dw @briques
	.dw @briquesBall
	.dw @briquesBeam
	.dw @briquesGem
	.dw @zeldaBoat		; $39 le bateau de Zelda (balladeFin.s)
	.dw @issen		; $3a le tuto du contre parfait : la salle, son bouton A (balladeLecon.s)
	.dw @piscine		; $3b-$3d la piscine de Marine : les bouées et la scène, Marine, une bouée portée (balladePiscine.s)
	.dw @piscineMarine
	.dw @piscineBouee
	.dw @hamac		; $3e Zelda dans son hamac (balladePiscine.s)
	.dw @follower		; $3f Marine qui suit Link, à la nage (balladeNage.s)
	.dw @soulDrain		; $40-$41 le Bracelet des Âmes : il tient les ennemis, un cœur qui vole (balladeTerrier.s)
	.dw @soulHeart
	.dw @showcase		; $42-$43 les deux vitrines de Bulle : le gantelet, l'épée (balladeLecon.s)
	.dw @showcase
	.dw @boude		; $44-$45 Marine humaine se fâche, puis boude (balladeBoude.s)
	.dw @boude
	.dw @piscineMarine	; $46 Zelda dans sa bouée (balladePiscine.s)

@zeldaBoat:
	jpab balladeFin.zeldaBoat
@issen:
	jpab balladeLecon.issen
@cage:
	jpab balladePrison.cage
@creuse:
	jpab balladeCreuse.main
@pac:
	jpab balladePac.cabinet
@mamono:
	jpab balladeMamono.main
@tresor:
	jpab balladeTresor.main
@box:
	jpab balladeGardes.box
@ghostController:
	jpab balladeGardes.controller
@gaze:
	jpab balladeGardes.gaze
@question:
	jpab balladeGardes.question
@unused:
	jp interactionDelete
@cristal:
	jpab balladeCristal.main
@vinaigre:
	jpab balladeVinaigre.main
@terrier:
	jpab balladeTerrier.controller
@soul:
	jpab balladeTerrier.soul
@boude:
	jpab balladeVinaigre.marine
@showcase:
	jpab balladeLecon.showcase
@soulDrain:
	jpab balladeTerrier.soulDrain
@soulHeart:
	jpab balladeTerrier.soulHeart
@rex:
	jpab balladeTerrier.rex
@gauntlet:
	jpab balladeTerrier.gauntlet
@jar:
	jpab balladeTerrier.jar
@terrierGhost:
	jpab balladeTerrier.ghost
@fin:
	jpab balladeFin.towerEnding
@zelda:
	jpab balladeFin.zelda
@epilogue:
	jpab balladeFin.epilogue
@marine:
	jpab balladeFin.marine
@islandMarine:
	jpab balladeFin.islandMarine
@shell:
	jpab balladeFin.shell
@volley:
	jpab balladeFin.volley
@volleyBall:
	jpab balladeFin.volleyBall
@volleyMarine:
	jpab balladeFin.volleyMarine
@volleyUmpire:
	jpab balladeFin.volleyUmpire
@volleyDigit:
	jpab balladeFin.volleyDigit
@friend:
	jpab balladeFoule.friend
@campfire:
	jpab balladeFoule.campfire
@volleyHeart:
	jpab balladeFin.volleyHeart
@roulo:
	jpab balladeBriques.roulo
@briques:
	jpab balladeBriques.game
@briquesBall:
	jpab balladeBriques.ball
@briquesBeam:
	jpab balladeBriques.beam
@briquesGem:
	jpab balladeBriques.gem
@follower:
	jpab balladeFin.follower
@followSpawner:
	jpab balladeFin.followSpawner
@marineSword:
	jpab balladeEpee.sword
@songesNest:
	jpab balladeSonges.nest
@songesBubble:
	jpab balladeSonges.bubble
@songesForest:
	jpab balladeSonges.forest
@songesFairy:
	jpab balladeSonges.fairy
@songesMasks:
	jpab balladeSonges.masks
@songesMask:
	jpab balladeSonges.mask
@songesSky:
	jpab balladeSonges.sky
@zeldaVisit:
	jpab balladeFin.zeldaVisit
@tarkinNeighbor:
	jpab balladeFin.tarkinNeighbor
@ringGiver:
	jpab balladeFin.ringGiver
@danseArrow:
	jpab balladeTerrier.danseArrow
@danseTargets:
	jpab balladeTerrier.danseTargets
@dark:
	jpab balladeDark.controller
@pattern:
	jpab balladePuzzles.pattern
@refill:
	jpab balladePuzzles.refill
@piscine:
	jpab balladePiscine.pool
@piscineMarine:
	jpab balladePiscine.girl
@piscineBouee:
	jpab balladePiscine.ring
@hamac:
	jpab balladePiscine.hammock
