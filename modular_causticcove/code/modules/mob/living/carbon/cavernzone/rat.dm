/mob/living/carbon/human/species/anthromorphsmall/npc
	name = "verminvolk"
	skin_tone = "#281d17"
	hairstyle = "Bald"
	facial_hairstyle = "Shaved"

	threat_point = THREAT_HIGH

	race = /datum/species/anthromorphsmall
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

	var/rat_outfit = /datum/outfit/job/roguetown/rat_npc

/mob/living/carbon/human/species/anthromorphsmall/npc/Initialize()
	. = ..()
	set_species(/datum/species/anthromorphsmall)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/anthromorphsmall/npc/after_creation()
	..()
	var/obj/item/organ/tail/anthro/tail = src.getorganslot(ORGAN_SLOT_TAIL)
	if(tail)
		tail.Remove(src,1)
		QDEL_NULL(tail)
	tail = new /obj/item/organ/tail/anthro
	tail.Insert(src)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)

	if(organ_eyes)
		organ_eyes.eye_color = "#FF0000"
		organ_eyes.accessory_colors = "#FF0000#FF0000"
	skin_tone = "281d17"
	AddComponent(/datum/component/ai_aggro_system)
	src.set_patron(/datum/patron/inhumen/baotha)
	equipOutfit(new rat_outfit)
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

/datum/outfit/job/roguetown/rat_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/advanced
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather

	H.STASTR = 11
	H.STASPD = 13
	H.STACON = 9
	H.STAWIL = 12
	H.STAINT = 14
	var/loadout = rand(1,6)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/sword/sabre/hook
		if(2)
			ADD_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			r_hand = /obj/item/rogueweapon/huntingknife/idagger
			l_hand = /obj/item/rogueweapon/huntingknife/idagger
		if(3)
			ADD_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			r_hand = /obj/item/rogueweapon/huntingknife/idagger/silver
			l_hand = /obj/item/rogueweapon/huntingknife/idagger/silver
		if(4)
			r_hand = /obj/item/rogueweapon/sword/cutlass
		if(5)
			r_hand = /obj/item/rogueweapon/sword/rapier/silver
		if(6)
			r_hand = /obj/item/rogueweapon/sword/rapier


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
	ADD_TRAIT(src, TRAIT_DODGEEXPERT, INNATE_TRAIT)

/mob/living/carbon/human/species/anthromorphsmall/npc/ringleader
	rat_outfit = /datum/outfit/job/roguetown/rat_ringleader_npc

/datum/outfit/job/roguetown/rat_ringleader_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/advanced
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	armor = /obj/item/clothing/suit/roguetown/armor/leather/studded
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/trou/leather/explorer
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced

	H.STASTR = 12
	H.STASPD = 14
	H.STACON = 10
	H.STAWIL = 13
	H.STAINT = 16
	var/loadout = rand(1,8)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/sword/sabre/hook
		if(2)
			r_hand = /obj/item/rogueweapon/sword/sabre/stalker
		if(3)
			r_hand = /obj/item/rogueweapon/sword/sabre/wodao
		if(4)
			r_hand = /obj/item/rogueweapon/sword/cutlass
		if(5)
			r_hand = /obj/item/rogueweapon/sword/rapier/silver
		if(6)
			r_hand = /obj/item/rogueweapon/sword/rapier/wideguard
		if(7)
			r_hand = /obj/item/rogueweapon/sword/amber
		if(8)
			r_hand = /obj/item/rogueweapon/sword/falchion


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
