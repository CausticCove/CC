//mothfolk base
/mob/living/carbon/human/species/moth/npc
	name = "fluvian"
	skin_tone = DARKBROWN_FUR
	hairstyle = "Bald"
	facial_hairstyle = "Shaved"

	threat_point = THREAT_HIGH

	race = /datum/species/moth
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
	ai_controller = /datum/ai_controller/human_npc/archer

	var/moth_outfit = /datum/outfit/job/roguetown/moth_npc

/mob/living/carbon/human/species/moth/npc/Initialize()
	. = ..()
	set_species(/datum/species/moth)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/moth/npc/after_creation()
	..()
	var/obj/item/organ/wings/moth/wings = src.getorganslot(ORGAN_SLOT_WINGS)
	if(wings)
		wings.Remove(src,1)
		QDEL_NULL(wings)
	wings = new /obj/item/organ/wings/moth
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)

	if(organ_eyes)
		organ_eyes.eye_color = "#FF0000"
		organ_eyes.accessory_colors = "#FF0000#FF0000"
	skin_tone = "281d17"
	AddComponent(/datum/component/ai_aggro_system)
	src.set_patron(/datum/patron/inhumen/baotha)
	equipOutfit(new moth_outfit)
	gender = pick(MALE, FEMALE)
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 24

	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	dna.species.handle_body(src)

/datum/outfit/job/roguetown/moth_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/advanced
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather

	H.STASTR = 12
	H.STASPD = 13
	H.STACON = 6
	H.STAWIL = 12
	H.STAINT = 15
	var/loadout = rand(1,3)
	switch(loadout)
		if(1)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
			backl = /obj/item/quiver/randomfill/skeleton
		if(2)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/crossbow
			backl = /obj/item/quiver/bolt/npc
		if(3)
			backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
			backl = /obj/item/quiver/randomfill/highwayman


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
	H.adjust_skillrank(/datum/skill/misc/climbing, 4, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 4, TRUE)

//miniboss baotha mobs
/mob/living/carbon/human/species/moth/npc/baotha_champ

	a_intent = INTENT_HELP
	d_intent = INTENT_DODGE
	ai_controller = /datum/ai_controller/human_npc

	moth_outfit = /datum/outfit/job/roguetown/moth_baotha_npc

/datum/outfit/job/roguetown/moth_baotha_npc/pre_equip(mob/living/carbon/human/H)
	head = /obj/item/clothing/head/roguetown/helmet/baotha
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/baotha
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/baotha
	pants = /obj/item/clothing/under/roguetown/skirt/baotha
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/baotha
	gloves = /obj/item/clothing/gloves/roguetown/plate/baotha
	neck = /obj/item/clothing/neck/roguetown/coif/baotha
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/baotha
	backr = /obj/item/rogueweapon/spear/partizan/baotha
	belt = /obj/item/storage/belt/rogue/leather
	beltl = /obj/item/storage/belt/rogue/pouch/treasure
	beltr = /obj/item/storage/belt/rogue/pouch/treasure

	H.STASTR = 14
	H.STASPD = 14
	H.STACON = 14
	H.STAWIL = 16

	H.STAPER = 16
	H.STAINT = 16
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
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
