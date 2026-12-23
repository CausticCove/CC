/datum/quest_faction/manhunter
	id = QUEST_FACTION_MANHUNTERS
	name_singular = "manhunter"
	name_plural = "manhunters"
	group_word = "gathering"
	faction_tag = FACTION_BANDITS
	can_blockade = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/tabaxi/npc = 70,
		/mob/living/carbon/human/species/tabaxi/npc/archer = 15,
		/mob/living/simple_animal/hostile/retaliate/rogue/wolf = 5,
		/mob/living/simple_animal/hostile/retaliate/rogue/fox = 5,
		/mob/living/simple_animal/hostile/retaliate/rogue/boar = 5,
	)
	boss_mob_types = list(
			/mob/living/carbon/human/species/tabaxi/npc/boss = 40,
		)

/datum/quest_faction/dwarfoutlaw
	id = QUEST_FACTION_DWARVEN_OUTLAWS
	name_singular = "dwarf outlaw"
	name_plural = "dwarfen outlaws"
	group_word = "gang"
	faction_tag = FACTION_BANDITS
	can_blockade = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/dwarf/mountain/npc = 10,
		/mob/living/carbon/human/species/dwarf/mountain/npc/bronzedwarf = 10,
		/mob/living/carbon/human/species/dwarf/mountain/npc/paalloy = 10,
		/mob/living/carbon/human/species/dwarf/mountain/npc/copper = 10,
		/mob/living/carbon/human/species/dwarf/mountain/npc/golden = 10,
	)
	boss_mob_types = list(
			/mob/living/carbon/human/species/dwarf/mountain/npc/contractboss = 40,
		)

/datum/quest_faction/dustrunners
	id = QUEST_FACTION_DUSTRUNNERS
	name_singular = "tunnelrobber"
	name_plural = "tunnelrobbers"
	group_word = "gang"
	faction_tag = FACTION_BANDITS
	can_blockade = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/moth/npc = 20,
		/mob/living/carbon/human/species/anthromorphsmall/npc = 20,
	)
	boss_mob_types = list(
			/mob/living/carbon/human/species/anthromorphsmall/npc/ringleader = 40,
		)

/datum/quest_faction/husks
	id = QUEST_FACTION_HUSKS
	name_singular = "husk"
	name_plural = "husks"
	group_word = "horde"
	faction_tag = FACTION_BANDITS
	can_blockade = TRUE
	category = FACTION_CAT_HUMANOID
	mob_types = list(
		/mob/living/carbon/human/species/tabaxi/npc/husk = 10,
		/mob/living/carbon/human/species/anthromorphsmall/npc/husk = 10,
		/mob/living/carbon/human/species/moth/npc/husk = 10
	)
