//The matthios salt mines
/mob/living/carbon/human/species/dracon/npc
	name = "drakian"
	skin_tone = DARKBROWN_FUR
	hairstyle = "Bald"
	facial_hairstyle = "Shaved"

	race = /datum/species/dracon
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

	ai_controller = /datum/ai_controller/human_npc

	var/dracon_outfit = /datum/outfit/job/roguetown/dracon_npc

/mob/living/carbon/human/species/dracon/npc/Initialize()
	. = ..()
	set_species(/datum/species/dracon)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/dracon/npc/after_creation()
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
	equipOutfit(new dracon_outfit)
	gender = pick(MALE, FEMALE)
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 30

	src.set_patron(/datum/patron/inhumen/matthios)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)
	dna.species.get_random_features()
	dna.species.handle_body(src)

/datum/outfit/job/roguetown/dracon_npc/pre_equip(mob/living/carbon/human/H)
	cloak = /obj/item/clothing/cloak/ordinatorcape/lirvas
	if(prob(10))
		head =  /obj/item/clothing/head/roguetown/helmet/heavy/sheriff/gold
	else
		head =  /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/grinning
	neck = /obj/item/clothing/neck/roguetown/chaincoif/bronze
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/fluted/decorated
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather/heavy
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/bronze
	gloves = /obj/item/clothing/gloves/roguetown/plate
	mask = /obj/item/clothing/mask/rogue/facemask/steel

	var/loadout = rand(1,7)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/mace/gold
			l_hand = /obj/item/rogueweapon/shield/tower/metal/gold
		if(2)
			r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff/gold
		if(3)
			r_hand = /obj/item/rogueweapon/stoneaxe/woodcut/steel/decorated
			l_hand = /obj/item/rogueweapon/shield/tower/metal/gold
		if(4)
			r_hand = /obj/item/rogueweapon/sword/sabre/elf
			l_hand = /obj/item/rogueweapon/shield/tower/metal/gold
		if(5)
			r_hand = /obj/item/rogueweapon/sword/gold
			l_hand = /obj/item/rogueweapon/shield/tower/metal/gold
		if(6)
			r_hand = /obj/item/rogueweapon/sword/silver/decorated
			l_hand = /obj/item/rogueweapon/shield/tower/metal/gold
		if(7)
			/obj/item/rogueweapon/contraption/linker/mace/big/master

	H.STASTR = 13
	H.STASPD = 10
	H.STACON = 13
	H.STAWIL = 13
	H.STAPER = 10
	H.STAINT = 16


	H.adjust_skillrank(/datum/skill/combat/staves, 4, TRUE)
	H.adjust_skillrank(/datum/skill/combat/arcyne, 4, TRUE)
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
	ADD_TRAIT(src, TRAIT_BLOOD_RESISTANCE, TRAIT_GENERIC)


/mob/living/carbon/human/species/dracon/npc/thiefchampion
	dracon_outfit = /datum/outfit/job/roguetown/dracon_thief_champion_npc

/mob/living/carbon/human/species/dracon/npc/thiefchampion/after_creation()
	ADD_TRAIT(src, TRAIT_FREEMAN, TRAIT_GENERIC)
	..()

/datum/outfit/job/roguetown/dracon_thief_champion_npc/pre_equip(mob/living/carbon/human/H)
	cloak = /obj/item/clothing/cloak/ordinatorcape/lirvas
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/matthios
	belt = /obj/item/storage/belt/rogue/leather/plaquegold
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/matthios
	pants = /obj/item/clothing/under/roguetown/platelegs/matthios
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/matthios
	wrists = /obj/item/clothing/wrists/roguetown/bracers/matthios
	gloves = /obj/item/clothing/gloves/roguetown/plate/matthios
	head = /obj/item/clothing/head/roguetown/helmet/heavy/matthios
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/matthios
	id = /obj/item/clothing/neck/roguetown/psicross/inhumen/matthios
	var/loadout = rand(1,10)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/sword/long/undivided
		if(2)
			r_hand = /obj/item/rogueweapon/sword/long/exe/astrata
		if(3)
			r_hand = /obj/item/rogueweapon/sword/sabre/nockhopesh
		if(4)
			r_hand = /obj/item/rogueweapon/flail/sflail/necraflail
		if(5)
			r_hand = /obj/item/rogueweapon/halberd/pestran
		if(6)
			r_hand = /obj/item/rogueweapon/greatsword/grenz/flamberge/malum
		if(7)
			r_hand = /obj/item/rogueweapon/halberd/bardiche/scythe
		if(8)
			r_hand = /obj/item/rogueweapon/whip/xylix
		if(9)
			r_hand = /obj/item/rogueweapon/mace/goden/steel/ravox
		if(10)
			r_hand = /obj/item/rogueweapon/sword/rapier/eora
		if(11)
			r_hand = /obj/item/rogueweapon/stoneaxe/battle/abyssoraxe
		if(12)
			r_hand = /obj/item/rogueweapon/sword/long/psysword

	H.STASTR = 16
	H.STASPD = 10
	H.STACON = 16
	H.STAWIL = 18
	H.STAPER = 18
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
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BLOOD_RESISTANCE, TRAIT_GENERIC)
