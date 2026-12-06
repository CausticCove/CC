/mob/living/carbon/human/species/akula/npc/dreamer
	axian_outfit = /datum/outfit/job/roguetown/akula_dreamer_npc

/mob/living/carbon/human/species/akula/npc/dreamer/after_creation()
	ADD_TRAIT(src, TRAIT_DREAMWALKER, TRAIT_GENERIC)
	..()

/datum/outfit/job/roguetown/akula_dreamer_npc/pre_equip(mob/living/carbon/human/H)
	H.set_patron(/datum/patron/divine/abyssor)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_COUNTERCOUNTERSPELL, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_COUNTERCOUNTERSPELL, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)

	H.STASTR = 16
	H.STASPD = 16
	H.STACON = 14
	H.STAWIL = 14

	H.STAPER = 16
	H.STAINT = 16

	head =  /obj/item/clothing/head/roguetown/helmet/bascinet/dreamwalker
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dreamwalker
	wrists = /obj/item/clothing/wrists/roguetown/bracers/dreamwalker
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/dreamwalker
	pants = /obj/item/clothing/under/roguetown/platelegs/dreamwalker
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dreamwalker
	gloves = /obj/item/clothing/gloves/roguetown/plate/dreamwalker
	neck = /obj/item/clothing/neck/roguetown/bevor/dreamwalker
	var/loadout = rand(1,5)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/greataxe/dreamscape/active
		if(2)
			r_hand = /obj/item/rogueweapon/halberd/glaive/dreamscape/active
		if(3)
			r_hand = /obj/item/rogueweapon/greatsword/bsword/dreamscape/active
		if(4)
			r_hand = /obj/item/rogueweapon/spear/trident/dreamscape_trident/active
		if(5)
			r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff/steel/paint

	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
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

/mob/living/carbon/human/species/akula/npc/dreamer/boss
	axian_outfit = /datum/outfit/job/roguetown/akula_boss_dreamer_npc

/datum/outfit/job/roguetown/akula_boss_dreamer_npc/pre_equip(mob/living/carbon/human/H)
	H.set_patron(/datum/patron/divine/abyssor)
	name = "The Sinking Dreamer"
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_COUNTERCOUNTERSPELL, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_COUNTERCOUNTERSPELL, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)

	H.STASTR = 18
	H.STASPD = 18
	H.STACON = 16
	H.STAWIL = 16

	H.STAPER = 16
	H.STAINT = 16

	head =  /obj/item/clothing/head/roguetown/helmet/bascinet/dreamwalker
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/dreamwalker
	wrists = /obj/item/clothing/wrists/roguetown/bracers/dreamwalker
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/dreamwalker
	pants = /obj/item/clothing/under/roguetown/platelegs/dreamwalker
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/dreamwalker
	gloves = /obj/item/clothing/gloves/roguetown/plate/dreamwalker
	neck = /obj/item/clothing/neck/roguetown/bevor/dreamwalker
	r_hand = /obj/item/rogueweapon/spear/trident/dreamscape_trident/active //wanted to give them the anchor but the anchor breaks the mob's brain

	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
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
