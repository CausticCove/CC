//steel
/datum/anvil_recipe/armor/steel/volfhelm
	name = "Volfskulle Bascinet, Steel"
	req_bar = /obj/item/ingot/steel
	req_blade = /obj/item/blade/steel_plate
	additional_items = list(/obj/item/ingot/steel)
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate
	display_category = ITEM_CAT_ARMOR_HELMETS

//iron
/datum/anvil_recipe/armor/iron/volfhelm
	name = "Volfskulle Bascinet, Iron"
	req_bar = /obj/item/ingot/iron
	req_blade = /obj/item/blade/steel_plate
	additional_items = list(/obj/item/ingot/iron)
	created_item = /obj/item/clothing/head/roguetown/helmet/heavy/volfplate/iron
	display_category = ITEM_CAT_ARMOR_HELMETS

//silver
/datum/anvil_recipe/weapons/silver/shield
	name = "Silver Shield (+1 Silver, +1 Silk)"
	req_bar = /obj/item/ingot/silver
	additional_items = list(/obj/item/ingot/silver, /obj/item/natural/silk)
	created_item = /obj/item/rogueweapon/shield/tower/metal/psyreplica
	display_category = ITEM_CAT_WEAPONS_SHIELDS
