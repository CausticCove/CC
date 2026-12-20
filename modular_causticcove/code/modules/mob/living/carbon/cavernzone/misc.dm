/obj/item/storage/belt/rogue/pouch/dwarf_loot
	name = "Golden Pouch"
	desc = "A pouch full of a myriad of riches! It's your lucky day! What's inside?!"
	icon_state = "pouch_merchant"
	component_type = /datum/component/storage/concrete/roguetown/treasure

/obj/item/storage/belt/rogue/pouch/dwarf_loot/PopulateContents()
	new /obj/effect/spawner/lootdrop/valuable_jewelry_spawner(src)
	new /obj/effect/spawner/lootdrop/valuable_jewelry_spawner(src)
	if(prob(15))
		new /obj/item/ingot/blacksteel(src)
	if(prob(8))
		new /obj/item/ingot/draconic(src)
	if(prob(1))
		new /obj/item/ingot/ketryl(src)

/obj/item/storage/belt/rogue/pouch/kobold_loot
	name = "Golden Pouch"
	desc = "A pouch full of a myriad of riches! It's your lucky day! What's inside?!"
	icon_state = "pouch_merchant"
	component_type = /datum/component/storage/concrete/roguetown/treasure

/obj/item/storage/belt/rogue/pouch/kobold_loot/PopulateContents()
	new /obj/effect/spawner/lootdrop/random_gem(src)
	new /obj/effect/spawner/lootdrop/random_gem(src)
	new /obj/effect/spawner/lootdrop/random_gem(src)
	new /obj/effect/spawner/lootdrop/random_gem(src)
	if(prob(35))
		new /obj/effect/spawner/lootdrop/roguetown/dungeon/spells(src)
	if(prob(35))
		new /obj/effect/spawner/lootdrop/roguetown/dungeon/spells(src)
	if(prob(5))
		new /obj/item/book/granter/arcane_aspect/magic/major(src)

//placeholder place for items
/obj/item/clothing/head/roguetown/helmet/heavy/ravoxartifact
	name = "sentry helmet"
	desc = "Adorned with powerful ox horns and a seamless blindfold, this helm embodies the steadfast resolve of Ravox. It shuts out the physical world so that judgment may be delivered without bias or hesitation."
	icon_state = "ravoxclerichelmet"
	item_state = "ravoxclerichelmet"
	armor = ARMOR_BRIGANDINE
	max_integrity = ARMOR_INT_HELMET_STEEL
	armor_class = ARMOR_CLASS_MEDIUM
	material_category = ARMOR_MAT_PLATE
	body_parts_covered = FULL_HEAD
	smeltresult = /obj/item/ingot/steelholy
	color = "#ebf64d"
	var/active_item

/obj/item/clothing/head/roguetown/helmet/heavy/ravoxartifact/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(active_item)
		return
	else if(slot == SLOT_HEAD)
		active_item = TRUE
		user.viewcone_override = TRUE
		user.hide_cone()
		user.update_cone_show()
	return

/obj/item/clothing/head/roguetown/helmet/heavy/ravoxartifact/dropped(mob/living/carbon/human/user)
	..()
	if(active_item)
		user.viewcone_override = FALSE
		user.hide_cone()
		user.update_cone_show()
		active_item = FALSE
	return

/obj/item/book/granter/spell/locatedead
	name = "Scroll of Locate Dead"
	spell = /obj/effect/proc_holder/spell/self/locate_dead
	spellname = "Locate Dead"
	icon = 'icons/roguetown/items/misc.dmi'
	icon_state = "scrolldarkred"
	oneuse = TRUE
	drop_sound = 'sound/foley/dropsound/paper_drop.ogg'
	pickup_sound = 'sound/blank.ogg'
	remarks = list("Mediolanum ventis..", "Sana damnatorum..", "Frigidus ossa mortuorum..")

/obj/item/clothing/suit/roguetown/armor/plate/sunrelic
	name = "molten coat"
	icon_state = "goldcuirass"
	desc = "A resplendant cuirass of pure gold, fitted with tassets for additional coverage. It is dressed atop a besilked arming \
	jacket to ensure the absolute comfort of its wearer, and the holy sigil has been meticulously formed from its slanted plates."
	armor = ARMOR_SUN_PLATE
	max_integrity = ARMOR_INT_CHEST_PLATE_STEEL
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	equip_delay_self = 12 SECONDS
	unequip_delay_self = 12 SECONDS
	equip_delay_other = 3 SECONDS
	strip_delay = 6 SECONDS
	armor_class = ARMOR_CLASS_HEAVY
	smeltresult = /obj/item/ingot/steelholy
	color = "#FF4500"

/obj/item/rogueweapon/flail/anchor
	force = 20
	force_wielded = 30
	possible_item_intents = list(/datum/intent/flail/anchorwhirl, /datum/intent/flail/anchorcrush)
	gripped_intents = list(/datum/intent/flail/anchorwhirl, /datum/intent/flail/anchorwave, /datum/intent/flail/anchorstrike, /datum/intent/flail/anchorcrush)
	name = "odd anchor"
	desc = "An old anchor made of blue metal. Unaffected by rust, and seemingly adjusted for use as a flail."
	icon_state = "anchor"
	icon = 'modular_causticcove/icons/weapons/polearms64.dmi'
	sharpness = IS_BLUNT
	drop_sound = 'sound/foley/dropsound/chain_drop.ogg'
	pickup_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	equip_sound = 'sound/foley/equip/equip_armor_chain.ogg'
	max_integrity = 250
	bigboy = TRUE
	gripsprite = TRUE
	wlength = WLENGTH_GREAT
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = null
	minstr = 9
	wbalance = WBALANCE_HEAVY
	slot_flags = ITEM_SLOT_BACK
	pixel_y = -16
	pixel_x = -16
	inhand_x_dimension = 64
	inhand_y_dimension = 64
	associated_skill = /datum/skill/combat/whipsflails
	anvilrepair = /datum/skill/craft/weaponsmithing
	smeltresult = /obj/item/ingot/sylveric
	parrysound = list('sound/combat/parry/parrygen.ogg')
	swingsound = BLUNTWOOSH_LARGE
	wdefense = 5
	minstr = 12
	grid_width = 64
	grid_height = 64
	special = /datum/special_intent/flail_sweep

/datum/intent/flail/anchorwhirl
	name = "whirling strike"
	blade_class = BCLASS_BLUNT
	attack_verb = list("strikes", "sweeps")
	hitsound = list('sound/combat/hits/blunt/flailhit.ogg')
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_CHARGED
	damfactor = 1
	penfactor = PEN_NONE
	icon = 'modular_causticcove/icons/mob/rogueintents.dmi'
	icon_state = "whirl"
	item_d_type = "blunt"
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	cleave = /datum/cleave_pattern/circle

/datum/intent/flail/anchorwave
	name = "wave toss"
	blade_class = BCLASS_BLUNT
	attack_verb = list("strikes", "sweeps")
	hitsound = list('sound/combat/hits/blunt/flailhit.ogg')
	swingdelay_type = SWINGDELAY_PENALTY
	clickcd = CLICK_CD_CHARGED
	damfactor = 1
	penfactor = PEN_NONE
	icon = 'modular_causticcove/icons/mob/rogueintents.dmi'
	icon_state = "wave"
	item_d_type = "blunt"
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	reach = 1
	cleave = /datum/cleave_pattern/wavecrash

/datum/cleave_pattern/circle
	tile_offsets = list(list(-1, 0), list(1, 0), list(0, 0), list(-1, -1), list(1, -1), list(-1, -2), list(1, -2), list(0, -2))
	max_targets = 12 //just in case of corpses
	desc = "Strike all foes around you."

/datum/cleave_pattern/wavecrash
	tile_offsets = list(list(0, 0), list(0, 1), list(-1, 2), list(1, 2), list(0, 2), list(-1, 3), list(1, 3), list(0, 3),  list(-2, 3), list(2, 3))
	max_targets = 12 //just in case of corpses
	desc = "Strike all foes around you."

/datum/intent/flail/anchorstrike
	name = "depth strike"
	blade_class = BCLASS_BLUNT
	attack_verb = list("strikes", "sweeps")
	hitsound = list('sound/combat/hits/blunt/flailhit.ogg')
	swingdelay_type = SWINGDELAY_NORMAL
	clickcd = CLICK_CD_FAST
	damfactor = 0.8
	penfactor = PEN_NONE
	icon = 'modular_causticcove/icons/mob/rogueintents.dmi'
	icon_state = "strike"
	item_d_type = "blunt"
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	reach = 3

/datum/intent/flail/anchorcrush
	name = "depth crush"
	blade_class = BCLASS_BLUNT
	attack_verb = list("strikes", "sweeps")
	hitsound = list('sound/combat/hits/blunt/flailhit.ogg')
	swingdelay_type = SWINGDELAY_CANCEL
	clickcd = CLICK_CD_HEAVY
	damfactor = 1.5
	penfactor = PEN_NONE
	icon = 'modular_causticcove/icons/mob/rogueintents.dmi'
	icon_state = "crush"
	item_d_type = "blunt"
	intent_intdamage_factor = BLUNT_DEFAULT_INT_DAMAGEFACTOR
	reach = 1

/obj/item/rogueweapon/halberd/bardiche/antidivine
	name = "unholy scythe"
	desc = "Summer's verdancy runs through the head of this scythe. All the more to sow."
	icon = 'modular_causticcove/icons/weapons/polearms64.dmi'
	icon_state = "ds_scythe"
	force_wielded = 32
	max_integrity = 300
	possible_item_intents = list(/datum/intent/spear/thrust/bad)
	gripped_intents = list(/datum/intent/spear/cut/bardiche/antidivine, /datum/intent/spear/cut/bardiche/cleave/antidivine, /datum/intent/spear/cut/glaive/sweep/antidivine, /datum/intent/axe/chop/scythe/antidivine)

/datum/intent/spear/cut/bardiche/antidivine
	intent_effect = /datum/status_effect/debuff/divine_bane

/datum/intent/spear/cut/bardiche/cleave/antidivine
	intent_effect = /datum/status_effect/debuff/divine_bane

/datum/intent/spear/cut/glaive/sweep/antidivine
	intent_effect = /datum/status_effect/debuff/divine_bane

/datum/intent/axe/chop/scythe/antidivine
	intent_effect = /datum/status_effect/debuff/divine_bane

/datum/status_effect/debuff/divine_bane
	id = "divinebane"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/divine_bane
	duration = 0.1 MINUTES

/atom/movable/screen/alert/status_effect/debuff/divine_bane
	name = "Unholy Mark"
	desc = "<span class='warning'>A hateful gaze of eternal malice bares on me. My connection with my faith wanes.</span>\n"
	icon_state = "zizospite"

/datum/status_effect/debuff/divine_bane/on_apply()
	. = ..()

	RegisterSignal(owner, COMSIG_LIVING_LIFE, PROC_REF(on_life))

/datum/status_effect/debuff/divine_bane/on_remove()
	. = ..()

	UnregisterSignal(owner, COMSIG_LIVING_LIFE)

/datum/status_effect/debuff/divine_bane/proc/on_life()
	SIGNAL_HANDLER
	var/mob/living/carbon/human/H = owner
	if(istype(H) || H.devotion || H.devotion.devotion > 0)
		H.devotion.devotion -= 5
/*
var/mob/living/carbon/human/H = user
	if(!istype(H) || !H.devotion || H.devotion.devotion
*/

/mob/living/carbon/human/species/dracon/npc/strength_ringholder
	dracon_outfit = /datum/outfit/job/roguetown/strength_ringholder_npc

/datum/outfit/job/roguetown/strength_ringholder_npc/pre_equip(mob/living/carbon/human/H)
	head = /obj/item/clothing/head/roguetown/helmet/heavy/astratan
	cloak = /obj/item/clothing/cloak/templar/astratan
	armor = /obj/item/clothing/suit/roguetown/armor/plate/full/fluted
	shirt = /obj/item/clothing/suit/roguetown/armor/chainmail/hauberk/fluted
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	gloves = /obj/item/clothing/gloves/roguetown/plate
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle

	r_hand = /obj/item/rogueweapon/sword/long/exe/berserk
	id = /obj/item/clothing/ring/statrontz

	H.STASTR = 20
	H.STASPD = 20
	H.STACON = 20
	H.STAWIL = 20
	H.STAPER = 20
	H.STAINT = 20

	H.adjust_skillrank(/datum/skill/combat/wrestling, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 6, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 6, TRUE)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_STRENGTH_UNCAPPED, TRAIT_GENERIC)

/mob/living/carbon/human/species/anthromorphsmall/npc/ringholder
	rat_outfit = /datum/outfit/job/roguetown/speed_ringholder_npc
	d_intent = INTENT_DODGE
	m_intent = MOVE_INTENT_SNEAK

/datum/outfit/job/roguetown/speed_ringholder_npc/pre_equip(mob/living/carbon/human/H)
	head = /obj/item/clothing/head/roguetown/helmet/leather/volfhelm
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/heavy_leather_pants
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather/reinforced
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	gloves = /obj/item/clothing/gloves/roguetown/leather
	neck = /obj/item/clothing/neck/roguetown/coif/padded

	r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel
	l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel
	id = /obj/item/clothing/ring/statgemerald

	H.STASTR = 20
	H.STASPD = 20
	H.STACON = 20
	H.STAWIL = 20
	H.STAPER = 20
	H.STAINT = 20

	H.adjust_skillrank(/datum/skill/combat/wrestling, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 6, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 6, TRUE)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DODGEEXPERT, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_DUALWIELDER, TRAIT_GENERIC)

/mob/living/carbon/human/species/akula/npc/ringholder
	axian_outfit = /datum/outfit/job/roguetown/health_ringholder_npc


/datum/outfit/job/roguetown/health_ringholder_npc/pre_equip(mob/living/carbon/human/H)
	head = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate
	armor = /obj/item/clothing/suit/roguetown/armor/plate/silver
	shirt = /obj/item/clothing/suit/roguetown/armor/plate/silver
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	gloves = /obj/item/clothing/gloves/roguetown/plate
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full

	r_hand = /obj/item/rogueweapon/mace/goden/psymace
	id = /obj/item/clothing/ring/statonyx

	H.STASTR = 20
	H.STASPD = 20
	H.STACON = 20
	H.STAWIL = 20
	H.STAPER = 20
	H.STAINT = 20

	H.adjust_skillrank(/datum/skill/combat/wrestling, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 6, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 6, TRUE)
	H.set_patron(/datum/patron/old_god)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_PSYDONITE, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BLOOD_RESISTANCE, TRAIT_GENERIC)

/mob/living/carbon/human/species/kobold/npc/ringholder
	d_intent = INTENT_PARRY
	kobold_outfit = /datum/outfit/job/roguetown/kobold_ringholder_npc

/datum/outfit/job/roguetown/kobold_ringholder_npc/pre_equip(mob/living/carbon/human/H)
	head = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate
	armor = /obj/item/clothing/suit/roguetown/armor/plate/silver
	shirt = /obj/item/clothing/suit/roguetown/armor/plate/silver
	pants = /obj/item/clothing/under/roguetown/platelegs
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	gloves = /obj/item/clothing/gloves/roguetown/plate
	neck = /obj/item/clothing/neck/roguetown/chaincoif/full

	r_hand = /obj/item/rogueweapon/spear/nomad
	id = /obj/item/clothing/ring/statamythortz

	H.STASTR = 20
	H.STASPD = 20
	H.STACON = 20
	H.STAWIL = 20
	H.STAPER = 20
	H.STAINT = 20

	H.adjust_skillrank(/datum/skill/combat/wrestling, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 6, TRUE)
	H.adjust_skillrank(/datum/skill/combat/polearms, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 6, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 6, TRUE)
	H.set_patron(/datum/patron/old_god)
	ADD_TRAIT(src, TRAIT_NOPAINSTUN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOPAIN, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_CRITICAL_RESISTANCE, TRAIT_GENERIC)

//tower foes
/mob/living/carbon/human/species/construct/metal/towerguard
	name_override = "Clockwork Construct"

	threat_point = THREAT_DEADLY

	race = /datum/species/construct/metal
	gender = MALE
	blood_toll_bucket = STATS_KILLED_DEADITES
	bodyparts = list(/obj/item/bodypart/chest, /obj/item/bodypart/head, /obj/item/bodypart/l_arm,
					/obj/item/bodypart/r_arm, /obj/item/bodypart/r_leg, /obj/item/bodypart/l_leg)
	ambushable = FALSE

	base_intents = list(INTENT_HELP, INTENT_DISARM, INTENT_GRAB, /datum/intent/unarmed/claw)
	a_intent = INTENT_HELP
	d_intent = INTENT_PARRY
	possible_mmb_intents = list(INTENT_SPECIAL, INTENT_JUMP, INTENT_KICK, INTENT_BITE)
	faction = list(FACTION_DUNDEAD)
	ai_controller = /datum/ai_controller/human_npc
	cmode_music = FALSE

	var/construct_outfit = /datum/outfit/job/roguetown/steamtower_guard

/mob/living/carbon/human/species/construct/metal/towerguard/Initialize()
	. = ..()
	set_species( /datum/species/construct/metal)
	addtimer(CALLBACK(src, PROC_REF(after_creation)), 1 SECONDS)

/mob/living/carbon/human/species/construct/metal/towerguard/after_creation()
	..()
	var/obj/item/organ/eyes/organ_eyes = getorgan(/obj/item/organ/eyes)

	if(organ_eyes)
		organ_eyes.eye_color = "#FF0000"
		organ_eyes.accessory_colors = "#FF0000#FF0000"
	AddComponent(/datum/component/ai_aggro_system)
	equipOutfit(new construct_outfit)
	gender = pick(MALE, FEMALE)
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 38
	regenerate_icons()
	skin_tone = "e2a670"

	src.set_patron(/datum/patron/old_god)
	ADD_TRAIT(src, TRAIT_LEECHIMMUNE, INNATE_TRAIT)
	ADD_TRAIT(src, TRAIT_NOMOOD, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NOHUNGER, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_BREADY, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_MEDIUMARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_HEAVYARMOR, TRAIT_GENERIC)
	ADD_TRAIT(src, TRAIT_NPC_EXAMINE, TRAIT_GENERIC)

/datum/outfit/job/roguetown/steamtower_guard/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/heavy/holysee
	neck = /obj/item/clothing/neck/roguetown/coif/heavypadding
	armor = /obj/item/clothing/suit/roguetown/armor/plate/cuirass/fluted/holysee
	wrists = /obj/item/clothing/wrists/roguetown/bracers/brigandine
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy/holysee
	pants = /obj/item/clothing/under/roguetown/platelegs/holysee
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/holysee
	gloves = /obj/item/clothing/gloves/roguetown/plate/holysee
	mask = /obj/item/clothing/mask/rogue/facemask/psydonmask

	H.STASTR = 17
	H.STASPD = 17
	H.STACON = 17
	H.STAWIL = 17
	H.STAINT = 17
	H.STAPER = 17
	var/loadout = rand(1,6)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/mace/steel/holyseemace
			l_hand = /obj/item/rogueweapon/shield/tower/holysee
		if(2)
			r_hand = /obj/item/rogueweapon/flail/sflail/holysee
		if(3)
			r_hand = /obj/item/rogueweapon/sword/long/holysee
			l_hand = /obj/item/rogueweapon/shield/tower/holysee
		if(4)
			r_hand = /obj/item/rogueweapon/sword/long/holysee
		if(5)
			r_hand = /obj/item/rogueweapon/stoneaxe/battle/holyseeaxe
		if(6)
			r_hand = /obj/item/rogueweapon/spear/holysee


	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/crossbows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/bows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 6, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 6, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)

//husks
/mob/living/carbon/human/species/tabaxi/npc/husk
	tabaxi_outfit = /datum/outfit/job/roguetown/tabaxi_husk_npc

/mob/living/carbon/human/species/tabaxi/npc/husk/after_creation()
	..()
	var/obj/item/bodypart/head/head = get_bodypart(BODY_ZONE_HEAD)
	head.sellprice = 35
	src.set_patron(/datum/patron/vheslyn)

/datum/outfit/job/roguetown/tabaxi_husk_npc/pre_equip(mob/living/carbon/human/H)
	head =  /obj/item/clothing/head/roguetown/helmet/leather/advanced
	neck = /obj/item/clothing/neck/roguetown/coif/padded
	armor = /obj/item/clothing/suit/roguetown/armor/leather/heavy
	wrists = /obj/item/clothing/wrists/roguetown/bracers/leather
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/heavy
	pants = /obj/item/clothing/under/roguetown/trou/leather
	shoes = /obj/item/clothing/shoes/roguetown/boots/leather

	H.STASTR = 13
	H.STASPD = 15
	H.STACON = 6
	H.STAWIL = 14
	H.STAPER = 10
	H.STAINT = 14
	var/loadout = rand(1,6)
	switch(loadout)
		if(1)
			r_hand = /obj/item/rogueweapon/woodstaff/quarterstaff/steel
		if(2)
			r_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/bone
			l_hand = /obj/item/rogueweapon/huntingknife/idagger/steel/bone
		if(3)
			r_hand = /obj/item/rogueweapon/spear/partizan
		if(4)
			r_hand = /obj/item/rogueweapon/halberd/glaive
		if(5)
			r_hand = /obj/item/rogueweapon/scythe
		if(6)
			r_hand = /obj/item/rogueweapon/sword/rapier


	H.adjust_skillrank(/datum/skill/combat/polearms, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/crossbows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/bows, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/maces, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/axes, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/wrestling, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/unarmed, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/athletics, 6, TRUE)
	H.adjust_skillrank(/datum/skill/combat/swords, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/shields, 5, TRUE)
	H.adjust_skillrank(/datum/skill/combat/knives, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/climbing, 5, TRUE)
	H.adjust_skillrank(/datum/skill/misc/swimming, 5, TRUE)
	ADD_TRAIT(src, TRAIT_DODGEEXPERT, INNATE_TRAIT)

/mob/living/carbon/human/species/dwarf/npc/husk/after_creation()
	..()
	src.set_patron(/datum/patron/vheslyn)

/mob/living/carbon/human/species/moth/npc/husk/after_creation()
	..()
	src.set_patron(/datum/patron/vheslyn)

/mob/living/carbon/human/species/anthromorphsmall/npc/husk/after_creation()
	..()
	src.set_patron(/datum/patron/vheslyn)
