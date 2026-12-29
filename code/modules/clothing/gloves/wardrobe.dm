// Gloves

/obj/item/clothing/gloves/wardrobe
	name = "gloves"
	icon = 'icons/obj/items/clothing/gloves/wardrobe/general.dmi'
	item_state = "greyscale_gloves"
	item_icons = list(
		WEAR_HANDS = 'icons/mob/humans/onmob/clothing/hands/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/gloves_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/gloves_righthand.dmi',
	)
	flags_armor_protection = BODY_FLAG_HANDS
	w_class = SIZE_SMALL
	slowdown = 0

/obj/item/clothing/gloves/wardrobe/civilprotection_gloves
	name = "civil protection gloves"
	desc = "Armored gloves for beating anticitizens."
	icon_state = "civilprotection_gloves"

/obj/item/clothing/gloves/wardrobe/color/black/security
	name = "security gloves"
	desc = "These security gloves come with microchips that help the user quickly restrain suspects."
	icon_state = "sec"

/obj/item/clothing/gloves/wardrobe/color/black/security/blu
	icon_state = "sec_blu"

/obj/item/clothing/gloves/wardrobe/color/grey/protects_cold
	name = "\proper Endotherm gloves"
	desc = "A pair of thick grey gloves, lined to protect the wearer from freezing cold."
	icon_state = "gray"
	w_class = SIZE_MEDIUM

/obj/item/clothing/gloves/wardrobe/fingerless
	name = "fingerless gloves"
	desc = "Plain black gloves without fingertips for the hard working."
	icon_state = "fingerless"

/obj/item/clothing/gloves/wardrobe/latex/nitrile
	name = "nitrile gloves"
	desc = "Pricy sterile gloves that are thicker than latex. Excellent grip ensures very fast carrying of patients along with the faster use time of various chemical related items. Its sterile material makes it great for surgery."
	icon_state = "nitrile"
	item_state = "greyscale_gloves"
	armor_bio = 100
