/area/rogue/outdoors/town/caverntown
	name = "Cavern Town Outdoors"
	icon_state = "town"
	soundenv = 16
	ambientsounds = AMB_TOWNDAY
	ambientnight = AMB_TOWNNIGHT
	spookysounds = SPOOKY_GEN
	spookynight = SPOOKY_GEN
	droning_sound = 'sound/music/area/desert/Iberia1.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	first_time_text = null
	town_area = TRUE
	warden_area = FALSE

//Indoor Town Areas here
/area/rogue/indoors/town/caverntown
	name = "Cavern Town Indoors"
	icon_state = "town"
	droning_sound = 'sound/music/area/desert/TheRoad.ogg'
	droning_sound_dusk = 'sound/music/area/desert/NightPrayer.ogg'
	droning_sound_night = 'sound/music/area/desert/Moonrise.ogg'
	converted_type = /area/rogue/outdoors/exposed/town
	town_area = TRUE

/area/rogue/under/cavemaze
	name = "winding tunels"
	warden_area = TRUE
	icon_state = "cave"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/simple_animal/hostile/retaliate/rogue/bigrat = 30,
				/mob/living/carbon/human/species/goblin/npc/ambush/cave = 20,
				/mob/living/carbon/human/species/goblin/npc/archer/cave = 5,
				/mob/living/carbon/human/species/skeleton/npc/ambush = 10,
				/mob/living/carbon/human/species/human/northern/highwayman/ambush = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/direbear = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob = 10)
	converted_type = /area/rogue/outdoors/caves

/area/rogue/under/saltbasin
	name = "Salt Basin"
	first_time_text = "Salt Basin"
	warden_area = TRUE
	icon_state = "cave"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/skeleton/npc/easy = 45,
				/mob/living/carbon/human/species/skeleton/npc/medium = 30,
				/mob/living/carbon/human/species/skeleton/npc/hard = 15,
				/mob/living/carbon/human/species/skeleton/npc/miner = 30,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/behemoth = 1,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/colossus = 1,)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_SALT_BASIN

/area/rogue/under/mistygrove
	name = "Misty Grove"
	first_time_text = "Misty Grove"
	warden_area = TRUE
	icon_state = "rtfield"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/tabaxi/npc = 20,
				/mob/living/carbon/human/species/tabaxi/npc/archer = 20,
				/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 20,
				/mob/living/simple_animal/hostile/retaliate/rogue/fox = 20,
				/mob/living/simple_animal/hostile/retaliate/rogue/boar = 20,
				/mob/living/simple_animal/hostile/retaliate/rogue/direbear = 20,
				/mob/living/simple_animal/hostile/retaliate/rogue/fae/sprite = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/fae/glimmerwing = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/fae/dryad = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/fae/sylph = 1,)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_MISTY_GROVE

/area/rogue/under/infestedcitadel
	name = "Infested Land"
	first_time_text = "Infested Land"
	warden_area = TRUE
	icon_state = "cavewet"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/simple_animal/hostile/retaliate/rogue/bigrat = 30,
				/mob/living/carbon/human/species/goblin/npc/ambush/cave = 20,
				/mob/living/carbon/human/species/goblin/npc/archer/cave = 5,
				/mob/living/carbon/human/species/skeleton/npc/ambush = 10,
				/mob/living/carbon/human/species/human/northern/highwayman/ambush = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/direbear = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/minotaur = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/ooze_blob = 10)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_INFESTED_CITY
	var/list/recent_intruders = list()

/area/rogue/under/infestedcitadel/Entered(atom/movable/AM)
	..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players += L.real_name

	if(recent_intruders[L] && recent_intruders[L] > world.time)
		return

	recent_intruders[L] = world.time + 1 MINUTES
	for(var/mob/living/H in GLOB.active_hags)
		to_chat(H, span_boldwarning("The roots of your sanctum shiver... a soul named [L.name] has stepped within [src.name]."))

/area/rogue/under/infestedcitadel/Exited(atom/movable/AM)
	. = ..()
	if(!GLOB.active_hags.len)
		return

	var/mob/living/L = AM
	if(!istype(L) || !L.client || L.stat == DEAD)
		return

	if(L in GLOB.active_hags)
		return

	GLOB.bogged_players -= L.real_name

/area/rogue/under/ironlake
	name = "Iron Lake"
	first_time_text = "Iron Lake"
	warden_area = TRUE
	icon_state = "cave"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/dwarf/mountain/npc/copper = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc/bronzedwarf = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc = 20,
				/mob/living/carbon/human/species/dwarf/mountain/npc/paalloy= 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc/golden = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/fiend = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/watcher = 5,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/fiend = 5)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_IRON_LAKE

/area/rogue/under/ironlake/Entered(atom/movable/AM)
	. = ..()
	if(!ishuman(AM))
		return
	var/mob/living/carbon/human/guy = AM
	guy.apply_status_effect(/datum/status_effect/debuff/intenseheat)

/area/rogue/under/ironlake/Exited(atom/movable/AM)
	. = ..()
	if(!ishuman(AM))
		return
	var/mob/living/carbon/human/guy = AM
	guy.remove_status_effect(/datum/status_effect/debuff/intenseheat)

/datum/status_effect/debuff/intenseheat
	id = "ironlakedebuff"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/intenseheat
	effectedstats = list(STATKEY_WIL = -2)

/atom/movable/screen/alert/status_effect/debuff/intenseheat
	name = "Intense Heat"
	desc = "<span class='warning'>The heat makes it hard to move.</span>\n"

/area/rogue/under/undersea
	name = "Undersea"
	first_time_text = "The Undersea"
	warden_area = TRUE
	icon_state = "cave"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/moth/npc = 20,
				/mob/living/carbon/human/species/anthromorphsmall/npc = 20,
				/mob/living/carbon/human/species/human/northern/searaider/ambush = 10,
				/mob/living/carbon/human/species/human/northern/searaider/archer/ambush = 5,
				/mob/living/carbon/human/species/goblin/npc/ambush/sea = 15,
				/mob/living/carbon/human/species/hobgoblin/npc/ambush = 10,
				/mob/living/carbon/human/species/goblin/npc/archer/sea = 15,)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_UNDERSEA

/area/rogue/outdoors/frozensettlement
	name = "Frozen Settlement"
	loot_budget = LOOT_BUDGET_AZURE_COAST
	loot_pool_key = "azure_coast"
	icon_state = "woods"
	ambientsounds = AMB_FORESTDAY
	ambientnight = AMB_FORESTNIGHT
	spookysounds = SPOOKY_CROWS
	spookynight = SPOOKY_FOREST
	droning_sound = 'sound/music/area/forest.ogg'
	droning_sound_dusk = 'sound/music/area/septimus.ogg'
	droning_sound_night = 'sound/music/area/sleeping.ogg'
	soundenv = 15
	allow_extreme_weather = TRUE
	ambush_mobs = list(
				/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 30,
				/mob/living/simple_animal/hostile/retaliate/rogue/mole = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/bobcat = 20,
				/mob/living/simple_animal/hostile/retaliate/rogue/direbear = 15,
				/mob/living/carbon/human/species/human/northern/searaider/ambush = 10,
				/mob/living/carbon/human/species/human/northern/searaider/archer/ambush = 3,
				/mob/living/carbon/human/species/human/northern/highwayman/ambush = 30,
				/mob/living/carbon/human/species/orc/npc/footsoldier = 10,
				/mob/living/carbon/human/species/orc/npc/archer = 3,
				/mob/living/carbon/human/species/orc/npc/berserker = 10,
				/mob/living/carbon/human/species/orc/npc/marauder = 10,
				/mob/living/carbon/human/species/goblin/npc/ambush/sea = 40,
				/mob/living/carbon/human/species/hobgoblin/npc/ambush = 12,
				/mob/living/carbon/human/species/goblin/npc/archer/sea = 10)
	first_time_text = "THE FROZEN SETTLEMENT"
	converted_type = /area/rogue/indoors/shelter/woods
	deathsight_message = "somewhere lost to the void"
	threat_region = THREAT_REGION_FROZEN_SETTLEMENT

/area/rogue/under/sakuratunnels
	name = "Sakura Tunnels"
	first_time_text = "Sakura Tunnels"
	warden_area = TRUE
	icon_state = "eora"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/simple_animal/hostile/retaliate/rogue/mirespider = 10,
				/mob/living/simple_animal/hostile/rogue/mirespider_lurker = 10,
				/mob/living/simple_animal/hostile/rogue/mirespider_lurker/mushroom = 10,
				/mob/living/simple_animal/hostile/rogue/mirespider_paralytic = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/spider = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/spider/rock = 10)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_FROZEN_SETTLEMENT //so ambushes within the side tunnels are extreme

/area/rogue/under/dankdepths
	name = "Dank Depths"
	first_time_text = "Dank Depths"
	warden_area = TRUE
	icon_state = "bog"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/dwarf/mountain/npc/copper = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc/bronzedwarf = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc = 20,
				/mob/living/carbon/human/species/dwarf/mountain/npc/paalloy= 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/fiend = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 10)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_FROZEN_SETTLEMENT //so ambushes within the side tunnels are extreme

/area/rogue/under/restinggrounds
	name = "Resting Grounds"
	first_time_text = "Resting Grounds"
	warden_area = TRUE
	icon_state = "eora"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/moth/npc = 20,
				/mob/living/carbon/human/species/human/northern/mad_touched_treasure_hunter = 50,
				/mob/living/carbon/human/species/human/northern/deranged_knight/hedgeknight = 10,
				/mob/living/carbon/human/species/anthromorphsmall/npc = 20,
				)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_FROZEN_SETTLEMENT //so ambushes within the side tunnels are extreme

/area/rogue/under/fridgepass

/area/rogue/outdoors/fridgepass
	name = "Fridge Pass"
	first_time_text = "Fridge Pass"
	warden_area = TRUE
	icon_state = "woods"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/dwarf/mountain/npc/copper = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc/bronzedwarf = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc = 20,
				/mob/living/carbon/human/species/dwarf/mountain/npc/paalloy= 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/fiend = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 10)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_FROZEN_SETTLEMENT //so ambushes within the side tunnels are extreme

/area/rogue/under/unfinishedcanal
	name = "Unfinished Canal"
	first_time_text = "Unfinished Canal"
	warden_area = TRUE
	icon_state = "bog"
	loot_budget = LOOT_BUDGET_CAVE_DEFAULT
	ambientsounds = AMB_GENCAVE
	ambientnight = AMB_GENCAVE
	spookysounds = SPOOKY_CAVE
	spookynight = SPOOKY_CAVE
	droning_sound = 'sound/music/area/caves.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	ambush_mobs = list(
				/mob/living/carbon/human/species/dwarf/mountain/npc/copper = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc/bronzedwarf = 10,
				/mob/living/carbon/human/species/dwarf/mountain/npc = 20,
				/mob/living/carbon/human/species/dwarf/mountain/npc/paalloy= 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/fiend = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/infernal/hellhound = 10,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/crawler = 15,
				/mob/living/simple_animal/hostile/retaliate/rogue/elemental/warden = 10)
	converted_type = /area/rogue/under/cavemaze
	threat_region = THREAT_REGION_FROZEN_SETTLEMENT //so ambushes within the side tunnels are extreme

//major dungeons
/area/rogue/under/cave/dendor_temple_raid
	name = "Dendor Temple"
	icon_state = "decap"
	first_time_text = "Temple Of Dendor"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a wild place tainted by vile magic"
	threat_region = THREAT_REGION_MISTY_GROVE
	area_sniff_message = "You smell hounds and explosives."

/area/rogue/under/cave/dwarf_fortress
	name = "Melting Forge"
	icon_state = "decap"
	first_time_text = "Melting Forge"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a molten sea"
	threat_region = THREAT_REGION_IRON_LAKE
	area_sniff_message = "You smell sulfur and ash."

/area/rogue/under/cave/dwarf_fortress/Entered(atom/movable/AM)
	. = ..()
	if(!ishuman(AM))
		return
	var/mob/living/carbon/human/guy = AM
	guy.apply_status_effect(/datum/status_effect/debuff/intenseheat)

/area/rogue/under/cave/dwarf_fortress/Exited(atom/movable/AM)
	. = ..()
	if(!ishuman(AM))
		return
	var/mob/living/carbon/human/guy = AM
	guy.remove_status_effect(/datum/status_effect/debuff/intenseheat)

/area/rogue/under/cave/salt_mines
	name = "Gold Mines"
	icon_state = "decap"
	first_time_text = "Sinking Gold Mines"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a salty place tainted by greed"
	threat_region = THREAT_REGION_SALT_BASIN
	area_sniff_message = "You smell gilded salt."

/area/rogue/under/cave/abyssor_tower
	name = "Dreamers Tower"
	icon_state = "decap"
	first_time_text = "Dreamers Tower"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a place held within the dreamer's grasp"
	threat_region = THREAT_REGION_MISTY_GROVE
	area_sniff_message = "You smell fish."
//minour dungeons
/area/rogue/under/cave/eora_sauna_house
	name = "Steam Lake House"
	icon_state = "decap"
	first_time_text = "Steam Lake House"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "eora's paradise tainted by the spider"
	threat_region = THREAT_REGION_MISTY_GROVE

/area/rogue/under/cave/hidden_harbour
	name = "Hidden Harbour"
	icon_state = "decap"
	first_time_text = "Hidden Harbour"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a hidden dock"
	threat_region = THREAT_REGION_UNDERSEA

/area/rogue/under/cave/orc_harbour
	name = "Hunting Outpost"
	icon_state = "decap"
	first_time_text = "Hunting Outpost"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a hidden dock"
	threat_region = THREAT_REGION_SALT_BASIN

/area/rogue/under/cave/potion_factory
	name = "Hidden Academy"
	icon_state = "decap"
	first_time_text = "Hidden Academy"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a hidden place of forbidden knowledge"
	threat_region = THREAT_REGION_MISTY_GROVE

/area/rogue/under/cave/frostguard
	name = "Frostguard Tomb"
	icon_state = "decap"
	first_time_text = "Frostguard Tomb"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a place of frozen souls"
	threat_region = THREAT_REGION_INFESTED_CITY

/area/rogue/under/cave/infestedbastion
	name = "Glory's Remnants"
	icon_state = "decap"
	first_time_text = "Glory's Remnants"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a place of flickering glory"
	threat_region = THREAT_REGION_INFESTED_CITY

/area/rogue/under/cave/stolenflamedungeon
	name = "Palace Of The Holy Flame"
	icon_state = "decap"
	first_time_text = "Palace Of The Holy Flame"
	droning_sound = 'sound/music/area/dungeon2.ogg'
	droning_sound_dusk = null
	droning_sound_night = null
	deathsight_message = "a place of stolen fire"
	threat_region = THREAT_REGION_SALT_BASIN
