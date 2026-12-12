/mob/living/carbon/human/species/tabaxi/npc
	name = "tabaxi"
	skin_tone = "#281d17"
	hairstyle = "Bald"
	facial_hairstyle = "Shaved"

	race = /datum/species/tabaxi
	gender = MALE
	blood_toll_bucket = STATS_KILLED_HIGHWAYMEN
	bodyparts = list(/obj/item/bodypart/chest, /obj/item/bodypart/head, /obj/item/bodypart/l_arm,
					/obj/item/bodypart/r_arm, /obj/item/bodypart/r_leg, /obj/item/bodypart/l_leg)
	ambushable = FALSE

	threat_point = THREAT_MODERATE

	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	d_intent = INTENT_DODGE
	m_intent = MOVE_INTENT_SNEAK
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)
	faction = list(FACTION_ORCS, FACTION_STATION)
	ai_controller = /datum/ai_controller/human_npc
	cmode_music = FALSE

	var/tabaxi_outfit = /datum/outfit/job/roguetown/tabaxi_npc

/mob/living/carbon/human/species/tabaxi/npc/Initialize()
	. = ..()
	set_species(/datum/species/tabaxi)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/tabaxi/npc/after_creation()
	..()
	var/obj/item/organ/tail/cat/tail = src.getorganslot(ORGAN_SLOT_TAIL)
	var/obj/item/organ/snout/cat/snout = src.getorganslot(ORGAN_SLOT_SNOUT)
	if(tail)
		tail.Remove(src,1)
		QDEL_NULL(tail)
	tail = new /obj/item/organ/tail/cat
	tail.Insert(src)
	if(snout)
		snout.Remove(src,1)
		QDEL_NULL(snout)
	snout = new /obj/item/organ/snout/cat
	snout.Insert(src)
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)

	if(organ_eyes)
		organ_eyes.eye_color = "#FF0000"
		organ_eyes.accessory_colors = "#FF0000#FF0000"
	skin_tone = "281d17"
	AddComponent(/datum/component/ai_aggro_system)
	equipOutfit(new tabaxi_outfit)
	gender = pick(MALE, FEMALE)
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 12

	src.set_patron(/datum/patron/divine/dendor)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)

/datum/outfit/job/roguetown/tabaxi_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/volfhelm
	cloak = /obj/item/clothing/cloak/tabard/devotee/dendor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/natural_armor(H)
	if(prob(50))
		mask = /obj/item/clothing/mask/rogue/wildguard

	H.STASTR = 11
	H.STASPD = 12
	H.STACON = 9
	H.STAWIL = 10
	H.STAINT = 12
	var/loadout = rand(1,9)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff
		if(2)
			ADD_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/bone
			l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/bone
		if(3)
			r_hand = /obj/item/rogueweapon/huntingknife/idagger/silver
		if(4)
			r_hand = /obj/item/rogueweapon/spear/boar
		if(5)
			r_hand = /obj/item/rogueweapon/spear/bonespear
		if(6)
			r_hand = /obj/item/rogueweapon/halberd/bone
		if(7)
			r_hand = /obj/item/rogueweapon/stoneaxe/handaxe/silver
		if(8)
			ADD_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_GENERIC)
			r_hand = /obj/item/rogueweapon/stoneaxe/handaxe
			l_hand = /obj/item/rogueweapon/stoneaxe/handaxe
		if(9)
			r_hand = /obj/item/rogueweapon/stoneaxe/obsidian


	H.adjust_skillrank(/datum/skill/combat/polearms, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 3, TRUE)

/mob/living/carbon/human/species/tabaxi/npc/archer
	tabaxi_outfit = /datum/outfit/job/roguetown/tabaxi_archer_npc
	ai_controller = /datum/ai_controller/human_npc/archer

/datum/outfit/job/roguetown/tabaxi_archer_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/volfhelm
	cloak = /obj/item/clothing/cloak/tabard/devotee/dendor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	pants = /obj/item/clothing/under/roguetown/trou
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/bow/recurve
	H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/natural_armor(H)
	if(prob(50))
		mask = /obj/item/clothing/mask/rogue/wildguard

	H.STASTR = 11
	H.STASPD = 12
	H.STACON = 9
	H.STAWIL = 10
	H.STAINT = 12
	var/loadout = rand(1,4)
	switch(loadout)
		if(1)
			backl = /obj/item/quiver/randomfill/skeleton
		if(2)
			backl = /obj/item/quiver/npc/stone
		if(3)
			backl = /obj/item/quiver/bolt/paalloy
		if(4)
			backl = /obj/item/quiver/bolt/bronze

	H.adjust_skillrank(/datum/skill/combat/bows, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 3, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 3, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 3, TRUE)

/mob/living/carbon/human/species/tabaxi/npc/boss
	tabaxi_outfit = /datum/outfit/job/roguetown/tabaxi_boss_npc
	d_intent = INTENT_PARRY

/datum/outfit/job/roguetown/tabaxi_boss_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/volfhelm
	cloak = /obj/item/clothing/cloak/tabard/devotee/dendor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	pants = /obj/item/clothing/under/roguetown/trou
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather
	H.skin_armor = new /obj/item/clothing/suit/roguetown/armor/regenerating/skin/natural_armor/dense(H)
	mask = /obj/item/clothing/mask/rogue/wildguard

	H.STASTR = 14
	H.STASPD = 12
	H.STACON = 14
	H.STAWIL = 14
	H.STAPER = 14
	H.STAINT = 14
	ADD_TRAIT(src, TRAIT_CIVILIZEDBARBARIAN, TRAIT_GENERIC)
	gloves = /obj/item/clothing/gloves/roguetown/bandages/pugilist

	H.adjust_skillrank(/datum/skill/combat/wrestling, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
