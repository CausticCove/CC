/obj/effect/landmark/mapGenerator/rogue/cavernzone
	mapGeneratorType = /datum/mapGenerator/cavernzone
	endTurfX = 300
	endTurfY = 300
	startTurfX = 1
	startTurfY = 1

/datum/mapGenerator/cavernzone
	modules = list(/datum/mapGeneratorModule/mistygrovegen, /datum/mapGeneratorModule/saltbasin, /datum/mapGeneratorModule/mushroomspawning, /datum/mapGeneratorModule/dankdepths, /datum/mapGeneratorModule/sakuratunnels, /datum/mapGeneratorModule/restinggrounds, /datum/mapGeneratorModule/ironlake, /datum/mapGeneratorModule/frozendeath, /datum/mapGeneratorModule/townflora)

/datum/mapGeneratorModule/mistygrovegen
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/floor/rogue/grass)
	spawnableAtoms = list(/obj/structure/flora/newtree = 4,
							/obj/structure/flora/roguegrass/bush = 2.5,
							/obj/structure/flora/roguegrass = 10,
							/obj/structure/flora/roguegrass/herb/rosa = 1,
							/obj/structure/flora/roguegrass/herb/taraxacum = 1,
							/obj/structure/flora/roguegrass/herb/calendula = 1,
							/obj/structure/flora/roguegrass/herb/artemisia = 1,
							/obj/structure/flora/roguegrass/herb/matricaria = 1,
							/obj/structure/flora/roguegrass/bush/westleach = 7,
							/obj/structure/flora/roguegrass/maneater = 1,
							/obj/item/natural/stone = 8,
							/obj/item/natural/rock = 3,
							/obj/item/grown/log/tree/stick = 8,
							/obj/structure/flora/roguetree/stump/log = 2,
							/obj/structure/flora/roguetree/stump = 2,
							/obj/structure/leyline/normal/grove = 0.5,
							/obj/structure/closet/dirthole/closed/loot = 2,
							/obj/structure/flora/roguegrass/maneater/real = 1,
							/obj/effect/particle_effect/smoke/mistygrove = 6,
							/mob/living/simple_animal/hostile/retaliate/rogue/fae/sprite = 0.05,
							/mob/living/simple_animal/hostile/retaliate/rogue/fae/glimmerwing = 0.01,
						)
	spawnableTurfs = list(/turf/open/floor/rogue/dirt = 5, /turf/open/floor/rogue/dirt = 3)
	allowed_areas = list(/area/rogue/under/mistygrove)

/obj/effect/particle_effect/smoke/mistygrove
	lifetime = 14400
	color = "#87ebc0"

/datum/mapGeneratorModule/saltbasin
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/floor/rogue/snowrough)
	spawnableAtoms = list(/obj/structure/flora/roguegrass/water = 1,
							/obj/item/natural/stone = 2,
							/obj/item/natural/rock = 2,
							/obj/structure/leyline/normal/coast = 0.5,
							/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 0.15,
							/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 0.05,
						)
	allowed_areas = list(/area/rogue/under/saltbasin)

/datum/mapGeneratorModule/mushroomspawning
	clusterCheckFlags = CLUSTER_CHECK_SAME_ATOMS
	allowed_areas = list(/area/rogue/under/infestedcitadel, /area/rogue/under/cavemaze, /area/rogue/under/unfinishedcanal)
	allowed_turfs = list(/turf/open/floor/rogue/grasspurple)
	spawnableAtoms = list(/obj/structure/flora/mushroomcluster = 10,
							/obj/structure/flora/roguegrass/thorn_bush = 10,
							/obj/effect/spawner/lootdrop/rogueshroom/happy/random = 20,
							/obj/structure/flora/mushroomcluster = 15,
							/obj/structure/flora/tinymushrooms = 15,
							/obj/structure/glowshroom = 2,
							/obj/structure/zizo_bane = 1,
							/obj/structure/flora/roguegrass = 30,
							/mob/living/carbon/human/species/elf/dark/drowraider/ambush = 0.05,
							/obj/item/natural/rock = 1,
							/obj/structure/flora/roguegrass/herb/mentha = 0.5,
							/obj/structure/flora/roguegrass/herb/urtica = 0.5,
							/obj/structure/flora/roguegrass/herb/hypericum = 0.5,)

/datum/mapGeneratorModule/dankdepths
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/water/swamp, /turf/open/water/swamp/deep, /turf/open/floor/rogue/dirt)
	spawnableAtoms = list(/obj/structure/flora/roguegrass/water = 30,
							/obj/structure/flora/roguegrass/swampweed = 5,
							/obj/structure/glowshroom = 2,
							/obj/item/restraints/legcuffs/beartrap/armed = 2,
							/mob/living/simple_animal/hostile/retaliate/rogue/troll/cave = 0.25,
							/obj/effect/spawner/lootdrop/rogueshroom/happy/random = 15,
							/obj/structure/flora/roguegrass/swampweed = 0.5
						)
	allowed_areas = list(/area/rogue/under/dankdepths, /area/rogue/under/infestedcitadel)

/datum/mapGeneratorModule/sakuratunnels
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/floor/rogue/grassred, /turf/open/floor/rogue/grassyel)
	spawnableAtoms = list(/obj/structure/flora/roguegrass/herb/salvia = 0.5,
							/obj/structure/eoran_pomegranate_tree = 0.1,
							/obj/structure/flora/ausbushes/ywflowers = 5,
							/obj/structure/flora/ausbushes/brflowers = 5,
							/obj/structure/flora/roguegrass/bush = 5,
							/obj/structure/flora/roguegrass/bush/wall = 5,
						)
	allowed_areas = list(/area/rogue/under/sakuratunnels)
	spawnableTurfs = list(/turf/open/floor/rogue/grassyel = 15)

/datum/mapGeneratorModule/restinggrounds
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/floor/rogue/dirt/road)
	spawnableAtoms = list(/obj/structure/closet/dirthole/closed/loot = 5,
							/obj/structure/roguerock = 16,
							/obj/structure/flora/roguegrass = 8,
							/obj/item/natural/rock = 3,
							/obj/structure/flora/roguegrass = 25,
							/mob/living/carbon/human/species/human/northern/mad_touched_treasure_hunter = 0.5,
							/obj/effect/spawner/lootdrop/rogueshroom/happy/random = 5,
							/obj/structure/flora/roguegrass/herb/atropa = 1,
							/obj/structure/flora/roguegrass/herb/matricaria = 1,
							/obj/structure/flora/roguegrass/herb/symphitum = 1,
						)
	allowed_areas = list(/area/rogue/under/restinggrounds)
	spawnableTurfs = list(/turf/closed/mineral/random/rogue/high = 9)

/datum/mapGeneratorModule/ironlake
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/floor/rogue/volcanic)
	spawnableAtoms = list(/obj/structure/leyline/normal/decap = 0.25,
							/obj/structure/roguerock = 1,
							/obj/item/natural/rock = 1,
							/mob/living/simple_animal/hostile/retaliate/rogue/infernal/imp = 0.15,
							/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 0.15,
							/obj/structure/flora/roguetree/underworld = 0.1,
						)
	spawnableTurfs = list(/turf/open/lava = 45)
	allowed_areas = list(/area/rogue/under/ironlake)

/datum/mapGeneratorModule/frozendeath
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/floor/rogue/snow)
	spawnableAtoms = list(/obj/structure/leyline/powerful = 0.25,
							/obj/structure/voidstoneobelisk = 0.5,
							/obj/structure/flora/grass/brown = 3,
							/obj/structure/flora/grass/green = 3,
							/obj/structure/flora/roguegrass/pyroclasticflowers = 1,
							/obj/structure/flora/roguegrass/herb/random = 3,
							/obj/structure/flora/roguetree/pine = 2,
							/mob/living/carbon/human/species/moth/npc/husk = 0.15,
							/mob/living/carbon/human/species/anthromorphsmall/npc/husk = 0.15,
							/mob/living/carbon/human/species/tabaxi/npc/husk = 0.15,
							/obj/structure/flora/roguegrass/herb/benedictus = 1,
							/obj/structure/flora/roguegrass/herb/valeriana = 1,
							/obj/structure/flora/roguegrass/herb/manabloom = 1,
						)
	allowed_areas = list(/area/rogue/outdoors/fridgepass, /area/rogue/outdoors/frozensettlement)
	spawnableTurfs = list(/turf/open/floor/rogue/grasscold = 20, /turf/open/floor/rogue/dirt = 20, /turf/open/floor/rogue/grassgrey = 20)

/datum/mapGeneratorModule/townflora
	clusterCheckFlags = CLUSTER_CHECK_NONE
	allowed_turfs = list(/turf/open/floor/rogue/grasscold)
	spawnableAtoms = list(/obj/structure/flora/grass/brown = 3,
							/obj/structure/flora/grass/green = 3,
							/obj/structure/flora/roguetree/pine = 2,
							/obj/structure/flora/roguegrass/bush = 4,
							/obj/structure/flora/roguegrass = 30,
							/obj/structure/flora/roguegrass/herb/euphrasia = 1,
							/obj/structure/flora/roguegrass/herb/paris = 1,
						)
	allowed_areas = list(/area/rogue/outdoors/town)
	spawnableTurfs = list(/turf/open/floor/rogue/snow = 10, /turf/open/floor/rogue/dirt = 10)
