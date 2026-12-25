/mob/living/carbon/human/species/kobold/npc
	name = "kobold"
	skin_tone = DARKBROWN_FUR
	hairstyle = "Bald"
	facial_hairstyle = "Shaved"

	race = /datum/species/kobold
	gender = MALE
	blood_toll_bucket = STATS_KILLED_HIGHWAYMEN
	bodyparts = list(/obj/item/bodypart/chest, /obj/item/bodypart/head, /obj/item/bodypart/l_arm,
					/obj/item/bodypart/r_arm, /obj/item/bodypart/r_leg, /obj/item/bodypart/l_leg)
	ambushable = FALSE

	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	d_intent = INTENT_DODGE
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)
	faction = list(FACTION_ORCS, FACTION_STATION)
	ai_controller = /datum/ai_controller/human_npc
	cmode_music = FALSE

	ai_controller = /datum/ai_controller/human_npc

	var/kobold_outfit = /datum/outfit/job/roguetown/kobold_npc

/mob/living/carbon/human/species/kobold/npc/Initialize()
	. = ..()
	set_species(/datum/species/kobold)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/kobold/npc/after_creation()
	..()
	var/obj/item/organ/tail/kobold/tail = src.getorganslot(ORGAN_SLOT_TAIL)
	var/obj/item/organ/snout/lizard/snout = src.getorganslot(ORGAN_SLOT_SNOUT)
	if(tail)
		tail.Remove(src,1)
		QDEL_NULL(tail)
	tail = new /obj/item/organ/tail/kobold
	tail.Insert(src)
	if(snout)
		snout.Remove(src,1)
		QDEL_NULL(snout)
	snout = new /obj/item/organ/snout/lizard
	snout.Insert(src)

	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)

	if(organ_eyes)
		organ_eyes.eye_color = "#FF0000"
		organ_eyes.accessory_colors = "#FF0000#FF0000"
	AddComponent(/datum/component/ai_aggro_system)
	equipOutfit(new kobold_outfit)
	gender = pick(MALE, FEMALE)
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 30

	src.set_patron(/datum/patron/inhumen/zizo)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CABAL, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_LIGHT_STEP, TRAIT_GENERIC)
	dna.species.get_random_features()
	dna.species.handle_body(src)

/datum/outfit/job/roguetown/kobold_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/advanced
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	mask = /obj/item/clothing/mask/rogue/facemask/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	var/loadout = rand(1,6)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/fishspear
		if(2)
			r_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel
		if(3)
			r_hand = /obj/item/rogueweapon/halberd/bardiche
		if(4)
			r_hand = /obj/item/rogueweapon/whip/bronze
		if(5)
			r_hand = /obj/item/rogueweapon/sword/rapier
		if(6)
			r_hand = /obj/item/rogueweapon/flail/sflail

	H.STASTR = 13
	H.STASPD = 14
	H.STACON = 14
	H.STAWIL = 16
	H.STAPER = 12
	H.STAINT = 16
	H.STALUC = 18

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
	ADD_TRAIT(src, TRAIT_DODGEEXPERT, INNATE_TRAIT)
	if(prob(20))
		beltl = /obj/item/storage/belt/rogue/pouch/kobold_loot

/mob/living/carbon/human/species/kobold/npc/champion
	d_intent = INTENT_PARRY
	kobold_outfit = /datum/outfit/job/roguetown/kobold_champion_npc

/datum/outfit/job/roguetown/kobold_champion_npc/pre_equip(mob/living/carbon/human/H)
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/storage/belt/rogue/pouch/kobold_loot
	if(prob(50))
		shoes = /obj/item/clothing/shoes/roguetown/boots/armor/avantyne
		armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/avantyne
		gloves = /obj/item/clothing/gloves/roguetown/plate/avantyne
		head =  /obj/item/clothing/head/roguetown/helmet/heavy/avantyne
		pants = /obj/item/clothing/under/roguetown/platelegs/avantyne
	else
		head =  /obj/item/clothing/head/roguetown/helmet/heavy/volfplate
		armor = /obj/item/clothing/suit/roguetown/armor/plate/full
		shoes = /obj/item/clothing/shoes/roguetown/boots/armor
		gloves = /obj/item/clothing/gloves/roguetown/plate
		pants = /obj/item/clothing/under/roguetown/platelegs
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	mask = /obj/item/clothing/mask/rogue/facemask/maille
	var/loadout = rand(1,11)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/sword/long/blacksteel
			l_hand = /obj/item/rogueweapon/shield/tower/metal/blacksteel
		if(2)
			r_hand = /obj/item/rogueweapon/stoneaxe/battle/blacksteel
		if(3)
			r_hand = /obj/item/rogueweapon/halberd/bardiche
		if(4)
			r_hand = /obj/item/rogueweapon/spear/lance/blacksteel
		if(5)
			r_hand = /obj/item/rogueweapon/flail/blacksteel
		if(6)
			r_hand = /obj/item/rogueweapon/spear/blacksteel
		if(7)
			r_hand = /obj/item/rogueweapon/mace/blacksteel
		if(8)
			r_hand = /obj/item/rogueweapon/sword/long/avantyne
			l_hand = /obj/item/rogueweapon/shield/tower/metal/avantyne
		if(9)
			r_hand = /obj/item/rogueweapon/sword/avantyne
			l_hand = /obj/item/rogueweapon/shield/tower/metal/avantyne
		if(10)
			r_hand = /obj/item/rogueweapon/spear/billhook/avantyne
		if(11)
			r_hand = /obj/item/rogueweapon/greatsword/avantyne

	H.STASTR = 14
	H.STASPD = 14
	H.STACON = 14
	H.STAWIL = 16
	H.STAPER = 14
	H.STAINT = 16
	H.STALUC = 18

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
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	if(prob(20))
		ADD_TRAIT(src, TRAIT_NOBREATH, TRAIT_GENERIC)
		ADD_TRAIT(src, TRAIT_TOXIMMUNE, TRAIT_GENERIC)
		ADD_TRAIT(src, TRAIT_BLOODLOSS_IMMUNE, TRAIT_GENERIC)
		beltr = /obj/item/storage/belt/rogue/pouch/kobold_loot

/mob/living/carbon/human/species/kobold/npc/archer
	kobold_outfit = /datum/outfit/job/roguetown/koboldArcherNpc

/datum/outfit/job/roguetown/koboldArcherNpc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/advanced
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	mask = /obj/item/clothing/mask/rogue/facemask/leather
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	var/loadout = rand(1,6)
	switch(loadout)
		if(1)
			backl = /obj/item/quiver/randomfill/skeleton
		if(2)
			backl = /obj/item/quiver/randomfill/reaver
		if(3)
			backl = /obj/item/quiver/silver
		if(4)
			backl = /obj/item/quiver/bronzearrows
		if(5)
			backl = /obj/item/quiver/pyroarrows
		if(6)
			backl = /obj/item/quiver/poisonarrows

	H.STASTR = 14
	H.STASPD = 13
	H.STACON = 12
	H.STAWIL = 12
	H.STAPER = 18
	H.STAINT = 16
	H.STALUC = 18
