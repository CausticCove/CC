//Medium Danger zones are
//Iron Lake - Malum Dwarfs
//Undersea - Underdark Traders
/mob/living/carbon/human/species/dwarf/mountain/npc
	name = "dwarf"
	skin_tone = DARKBROWN_FUR
	hairstyle = "Bald"
	facial_hairstyle = "Shaved"

	threat_point = THREAT_MODERATE

	race = /datum/species/dwarf/mountain
	gender = MALE
	blood_toll_bucket = STATS_KILLED_HIGHWAYMEN
	bodyparts = list(/obj/item/bodypart/chest, /obj/item/bodypart/head, /obj/item/bodypart/l_arm,
					/obj/item/bodypart/r_arm, /obj/item/bodypart/r_leg, /obj/item/bodypart/l_leg)
	ambushable = FALSE

	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)
	faction = list(FACTION_ORCS, FACTION_STATION)
	ai_controller = /datum/ai_controller/human_npc
	cmode_music = FALSE

	var/dwarf_outfit = /datum/outfit/job/roguetown/dwarf_npc

/mob/living/carbon/human/species/dwarf/mountain/npc/Initialize()
	. = ..()
	set_species(/datum/species/dwarf/mountain)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/dwarf/mountain/npc/after_creation()
	..()
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)

	if(organ_eyes)
		organ_eyes.eye_color = "#FF0000"
		organ_eyes.accessory_colors = "#FF0000#FF0000"
	AddComponent(/datum/component/ai_aggro_system)
	equipOutfit(new dwarf_outfit)
	gender = pick(MALE, FEMALE)
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 24

	src.set_patron(/datum/patron/divine/malum)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)

/datum/outfit/job/roguetown/dwarf_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/heavy/barbute
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/iron
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	gloves = /obj/item/clothing/gloves/roguetown/plate/dwarven
	mask = /obj/item/clothing/mask/rogue/facemask/maille

	H.STASTR = 14
	H.STASPD = 8
	H.STACON = 12
	H.STAWIL = 12
	H.STAINT = 14
	var/loadout = rand(1,6)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/mace/cudgel/flanged
			l_hand = /obj/item/rogueweapon/shield/tower/metal
		if(2)
			r_hand = /obj/item/rogueweapon/pick/militia/steel/warpick
			l_hand = /obj/item/rogueweapon/shield/tower/metal
		if(3)
			r_hand = /obj/item/rogueweapon/greataxe
		if(4)
			r_hand = /obj/item/rogueweapon/greataxe/steel/knight/silver
		if(5)
			r_hand = /obj/item/rogueweapon/flail/bronze
			l_hand = /obj/item/rogueweapon/shield/tower/metal
		if(6)
			r_hand = /obj/item/rogueweapon/greatsword/zwei


	H.adjust_skillrank(/datum/skill/combat/polearms, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/crossbows, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/bows, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 2, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 3, TRUE)

/mob/living/carbon/human/species/dwarf/mountain/npc/paalloy
	dwarf_outfit = /datum/outfit/job/roguetown/paalloydwarf_npc
	threat_point = THREAT_HIGH

/datum/outfit/job/roguetown/paalloydwarf_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/heavy/paalloy
	neck = /obj/item/clothing/neck/roguetown/chaincoif/paalloy
	armor = /obj/item/clothing/suit/roguetown/armor/plate/paalloy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/paalloy
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/paalloy
	pants = /obj/item/clothing/under/roguetown/platelegs/paalloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/iron
	gloves = /obj/item/clothing/gloves/roguetown/plate/paalloy
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	cloak = /obj/item/clothing/cloak/tabard/devotee/malum
	id = /obj/item/clothing/neck/roguetown/psicross/malum
	var/loadout = rand(1,4)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/mace/warhammer/steel/paalloy
		if(2)
			r_hand = /obj/item/rogueweapon/halberd/bardiche/paalloy
		if(3)
			r_hand = /obj/item/rogueweapon/spear/paalloy
		if(4)
			r_hand = /obj/item/rogueweapon/greatsword/paalloy

	H.STASTR = 14
	H.STASPD = 10
	H.STACON = 16
	H.STAWIL = 16
	H.STAPER = 14

	H.STAINT = 16

	H.adjust_skillrank(/datum/skill/combat/staves, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/arcyne, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/crossbows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/bows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)

/mob/living/carbon/human/species/dwarf/mountain/npc/bronzedwarf
	dwarf_outfit = /datum/outfit/job/roguetown/bronzedwarf_npc

/datum/outfit/job/roguetown/bronzedwarf_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/heavy/bronze
	neck = /obj/item/clothing/neck/roguetown/chaincoif/bronze
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/bronze
	wrists = /obj/item/clothing/wrists/roguetown/bracers/bronze
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/bronze
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/bronze
	gloves = /obj/item/clothing/gloves/roguetown/plate/iron
	mask = /obj/item/clothing/mask/rogue/facemask/bronze
	cloak = /obj/item/clothing/cloak/tabard/devotee/malum
	id = /obj/item/clothing/neck/roguetown/psicross/malum
	var/loadout = rand(1,4)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/sword/bronze
			l_hand = /obj/item/rogueweapon/shield/bronze/great
		if(2)
			r_hand = /obj/item/rogueweapon/mace/bronze
			l_hand = /obj/item/rogueweapon/shield/bronze/great
		if(3)
			r_hand = /obj/item/rogueweapon/mace/warhammer/bronze
			l_hand = /obj/item/rogueweapon/shield/bronze/great
		if(4)
			r_hand = /obj/item/rogueweapon/flail/bronze
	H.STASTR = 16
	H.STASPD = 10
	H.STACON = 16
	H.STAWIL = 16
	H.STAPER = 14

	H.STAINT = 16

	H.adjust_skillrank(/datum/skill/combat/staves, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/arcyne, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/crossbows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/bows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/whipsflails, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)

/mob/living/carbon/human/species/dwarf/mountain/npc/copper
	ai_controller = /datum/ai_controller/human_npc/archer
	dwarf_outfit = /datum/outfit/job/roguetown/copperdwarf_npc

/datum/outfit/job/roguetown/copperdwarf_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/coppercap
	neck = /obj/item/clothing/neck/roguetown/gorget/copper
	armor = /obj/item/clothing/suit/roguetown/armor/plate/scale/copper
	wrists = /obj/item/clothing/wrists/roguetown/bracers/copper
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/paalloy
	pants = /obj/item/clothing/under/roguetown/platelegs/paalloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/maille/copper
	gloves = /obj/item/clothing/gloves/roguetown/plate/paalloy
	mask = /obj/item/clothing/mask/rogue/facemask/copper
	cloak = /obj/item/clothing/cloak/tabard/devotee/malum
	id = /obj/item/clothing/neck/roguetown/psicross/malum
	var/loadout = rand(1,5)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/stoneaxe/handaxe/copper
		if(2)
			r_hand = /obj/item/rogueweapon/mace/cudgel/copper
		if(3)
			r_hand = /obj/item/rogueweapon/sword/short/messer/copper
		if(4)
			r_hand = /obj/item/rogueweapon/spear/stone/copper
		if(5)
			r_hand = /obj/item/rogueweapon/sword/long/rhomphaia/copper

	H.STASTR = 14
	H.STASPD = 10
	H.STACON = 16
	H.STAWIL = 16
	H.STAPER = 14

	H.STAINT = 16

	H.adjust_skillrank(/datum/skill/combat/staves, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/arcyne, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/crossbows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/bows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)

/mob/living/carbon/human/species/dwarf/mountain/npc/malum
	dwarf_outfit = /datum/outfit/job/roguetown/malum_dwarf_npc

/datum/outfit/job/roguetown/malum_dwarf_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/heavy/malum
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dwarven
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dwarven
	gloves = /obj/item/clothing/gloves/roguetown/plate/dwarven
	mask = /obj/item/clothing/mask/rogue/facemask/maille
	id = /obj/item/clothing/neck/roguetown/psicross/malum

	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_FORGEBLESSED, TRAIT_GENERIC)

	H.STASTR = 16
	H.STASPD = 10
	H.STACON = 14
	H.STAWIL = 14
	H.STAPER = 14
	H.STAINT = 16
	var/loadout = rand(1,2)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/mace/maul/grand/malum
			l_hand = /obj/item/rogueweapon/shield/tower/metal
		if(2)
			r_hand = /obj/item/rogueweapon/greatsword/grenz/flamberge/malum

/mob/living/carbon/human/species/dwarf/mountain/npc/golden
	ai_controller = /datum/ai_controller/human_npc/archer
	dwarf_outfit = /datum/outfit/job/roguetown/goldendwarf_npc

/datum/outfit/job/roguetown/goldendwarf_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/heavy/knight/gold
	neck = /obj/item/clothing/neck/roguetown/gorget/gold
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/gold
	wrists = /obj/item/clothing/wrists/roguetown/bracers/gold
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/paalloy
	pants = /obj/item/clothing/under/roguetown/platelegs/paalloy
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/gold
	gloves = /obj/item/clothing/gloves/roguetown/plate/paalloy
	mask = /obj/item/clothing/mask/rogue/facemask/goldmask
	cloak = /obj/item/clothing/cloak/tabard/devotee/malum
	id = /obj/item/clothing/neck/roguetown/psicross/malum
	var/loadout = rand(1,5)
	switch(loadout)
		if(1)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
			backl = /obj/item/quiver/bolt/npc
		if(2)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
			backl = /obj/item/quiver/bolt/paalloy
		if(3)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
			backl = /obj/item/quiver/bolt/holy
		if(4)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
			backl = /obj/item/quiver/bolt/pyro
		if(5)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
			backl = /obj/item/quiver/bolt/bronze

	H.STASTR = 14
	H.STASPD = 10
	H.STACON = 16
	H.STAWIL = 16
	H.STAPER = 14

	H.STAINT = 16

	H.adjust_skillrank(/datum/skill/combat/staves, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/arcyne, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/crossbows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/bows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)

/mob/living/carbon/human/species/dwarf/mountain/npc/contractboss
	dwarf_outfit = /datum/outfit/job/roguetown/contractboss_dwarf_npc

/datum/outfit/job/roguetown/contractboss_dwarf_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/heavy/dwarven
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dwarven
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/platelegs/iron
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dwarven
	gloves = /obj/item/clothing/gloves/roguetown/plate/dwarven
	mask = /obj/item/clothing/mask/rogue/facemask/steel
	id = /obj/item/clothing/neck/roguetown/psicross/malum

	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)

	H.STASTR = 16
	H.STASPD = 10
	H.STACON = 14
	H.STAWIL = 14
	H.STAPER = 14
	H.STAINT = 16
	var/loadout = rand(1,3)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/pick/militia
		if(2)
			r_hand = /obj/item/rogueweapon/pick/steel
		if(3)
			r_hand = /obj/item/rogueweapon/pick/militia/steel
