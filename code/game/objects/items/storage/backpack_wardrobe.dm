// Department backpacks, satchels and duffel bags

/obj/item/storage/backpack/wardrobe
	name = "backpack"
	desc = "You wear this on your back and put items into it."
	icon = 'icons/obj/items/clothing/backpack/wardrobe/general.dmi'
	icon_state = "backpack"
	item_state = "backpack"
	item_icons = list(
		WEAR_BACK = 'icons/mob/humans/onmob/clothing/back/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_righthand.dmi',
	)
	flags_armor_protection = NO_FLAGS
	w_class = SIZE_LARGE
	slowdown = 0

/obj/item/storage/backpack/wardrobe/blueshield
	name = "blueshield backpack"
	desc = "A robust backpack issued to Nanotrasen's finest."
	icon = 'icons/obj/items/clothing/backpack/wardrobe/general.dmi'
	icon_state = "backpack_blueshield"
	item_state = "backpack_blueshield"
	item_icons = list(
		WEAR_BACK = 'icons/mob/humans/onmob/clothing/back/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_righthand.dmi',
	)

/obj/item/storage/backpack/wardrobe/botany
	name = "botany backpack"
	desc = "It's a backpack made of all-natural fibers."
	icon_state = "backpack-hydroponics"
	item_state = "botpack"

/obj/item/storage/backpack/wardrobe/captain
	name = "captain's backpack"
	desc = "It's a special backpack made exclusively for Nanotrasen officers."
	icon_state = "backpack-captain"
	item_state = "captainpack"

/obj/item/storage/backpack/wardrobe/chemistry
	name = "white chemistry backpack"
	desc = "A backpack specially designed to repel stains and hazardous liquids."
	icon_state = "backpack-chemistry"
	item_state = "chempack"

/obj/item/storage/backpack/wardrobe/duffelbag
	name = "duffel bag"
	desc = "A large duffel bag for holding extra things."
	icon_state = "duffel"
	item_state = "duffel"
	slowdown = 1

/obj/item/storage/backpack/wardrobe/duffelbag/blueshield
	name = "blueshield duffelbag"
	desc = "A robust duffelbag issued to Nanotrasen's finest."
	icon = 'icons/obj/items/clothing/backpack/wardrobe/general.dmi'
	icon_state = "duffel_blueshield"
	item_state = "duffel_blueshield"
	item_icons = list(
		WEAR_BACK = 'icons/mob/humans/onmob/clothing/back/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_righthand.dmi',
	)

/obj/item/storage/backpack/wardrobe/duffelbag/captain
	name = "captain's duffel bag"
	desc = "A large duffel bag for holding extra captainly goods."
	icon_state = "duffel-captain"
	item_state = "duffel-captain"

/obj/item/storage/backpack/wardrobe/duffelbag/chemistry
	name = "chemistry duffel bag"
	desc = "A large duffel bag for holding extra chemical substances."
	icon_state = "duffel-chemistry"
	item_state = "duffel-chemistry"

/obj/item/storage/backpack/wardrobe/duffelbag/engineering
	name = "industrial duffel bag"
	desc = "A large duffel bag for holding extra tools and supplies."
	icon_state = "duffel-engineering"
	item_state = "duffel-eng"

/obj/item/storage/backpack/wardrobe/duffelbag/explorer
	name = "explorer duffel bag"
	desc = "A large duffel bag for holding extra exotic treasures."
	icon_state = "duffel-explorer"
	item_state = "duffel-explorer"

/obj/item/storage/backpack/wardrobe/duffelbag/head_of_personnel
	name = "head of personnel duffelbag"
	desc = "A robust duffelbag issued to Nanotrasen's finest second."
	icon = 'icons/obj/items/clothing/backpack/wardrobe/general.dmi'
	icon_state = "duffel_hop"
	item_state = "duffel_hop"
	item_icons = list(
		WEAR_BACK = 'icons/mob/humans/onmob/clothing/back/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_righthand.dmi',
	)

/obj/item/storage/backpack/wardrobe/duffelbag/hydroponics
	name = "hydroponic's duffel bag"
	desc = "A large duffel bag for holding extra gardening tools."
	icon_state = "duffel-hydroponics"
	item_state = "duffel-hydroponics"

/obj/item/storage/backpack/wardrobe/duffelbag/med
	name = "medical duffel bag"
	desc = "A large duffel bag for holding extra medical supplies."
	icon_state = "duffel-medical"
	item_state = "duffel-med"

/obj/item/storage/backpack/wardrobe/duffelbag/science
	name = "scientist's duffel bag"
	desc = "A large duffel bag for holding extra scientific components."
	icon_state = "duffel-science"
	item_state = "duffel-sci"

/obj/item/storage/backpack/wardrobe/duffelbag/sec
	name = "security duffel bag"
	desc = "A large duffel bag for holding extra security supplies and ammunition."
	icon_state = "duffel-security"
	item_state = "duffel-sec"

/obj/item/storage/backpack/wardrobe/duffelbag/secmed
	name = "security medical duffelbag"
	desc = "A large duffel bag for holding extra supplies, now in security grey!"
	icon_state = "duffel-secmed"
	item_state = "duffel-secmed"

/obj/item/storage/backpack/wardrobe/explorer
	name = "explorer bag"
	desc = "A robust backpack for stashing your loot."
	icon_state = "backpack-explorer"
	item_state = "explorerpack"

/obj/item/storage/backpack/wardrobe/head_of_personnel
	name = "head of personnel backpack"
	desc = "A exclusive backpack issued to Nanotrasen's finest second."
	icon = 'icons/obj/items/clothing/backpack/wardrobe/general.dmi'
	icon_state = "backpack_hop"
	item_state = "backpack_hop"
	item_icons = list(
		WEAR_BACK = 'icons/mob/humans/onmob/clothing/back/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_righthand.dmi',
	)

/obj/item/storage/backpack/wardrobe/industrial
	name = "strapped industrial backpack"
	desc = "It's a tough backpack for the daily grind of station life."
	icon_state = "backpack-engineering"
	item_state = "engiepack"

/obj/item/storage/backpack/wardrobe/medic
	name = "white medical backpack"
	desc = "It's a backpack especially designed for use in a sterile environment."
	icon_state = "backpack-medical"
	item_state = "medicalpack"

/obj/item/storage/backpack/wardrobe/satchel
	name = "grey leather satchel"
	desc = "A trendy looking satchel."
	icon_state = "satchel-norm"
	item_state = "satchel-norm"

/obj/item/storage/backpack/wardrobe/satchel/blueshield
	name = "blueshield satchel"
	desc = "A robust satchel issued to Nanotrasen's finest."
	icon = 'icons/obj/items/clothing/backpack/wardrobe/general.dmi'
	icon_state = "satchel_blueshield"
	item_state = "satchel_blueshield"
	item_icons = list(
		WEAR_BACK = 'icons/mob/humans/onmob/clothing/back/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_righthand.dmi',
	)

/obj/item/storage/backpack/wardrobe/satchel/cap
	name = "captain's satchel"
	desc = "An exclusive satchel for Nanotrasen officers."
	icon_state = "satchel-captain"
	item_state = "satchel-cap"

/obj/item/storage/backpack/wardrobe/satchel/chem
	name = "white chemist satchel"
	desc = "A sterile satchel with chemist colours."
	icon_state = "satchel-chemistry"
	item_state = "satchel-chem"

/obj/item/storage/backpack/wardrobe/satchel/eng
	name = "strapped industrial satchel"
	desc = "A tough satchel with extra pockets."
	icon_state = "satchel-engineering"
	item_state = "satchel-eng"

/obj/item/storage/backpack/wardrobe/satchel/explorer
	name = "explorer satchel"
	desc = "A robust satchel for stashing your loot."
	icon_state = "satchel-explorer"
	item_state = "satchel-explorer"

/obj/item/storage/backpack/wardrobe/satchel/head_of_personnel
	name = "head of personnel satchel"
	desc = "A exclusive satchel issued to Nanotrasen's finest second."
	icon = 'icons/obj/items/clothing/backpack/wardrobe/general.dmi'
	icon_state = "satchel_hop"
	item_state = "satchel_hop"
	item_icons = list(
		WEAR_BACK = 'icons/mob/humans/onmob/clothing/back/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/backpack_righthand.dmi',
	)

/obj/item/storage/backpack/wardrobe/satchel/hyd
	name = "blue botanist satchel"
	desc = "A satchel made of all natural fibers."
	icon_state = "satchel-hydroponics"
	item_state = "satchel-hyd"

/obj/item/storage/backpack/wardrobe/satchel/med
	name = "white medical satchel"
	desc = "A sterile satchel used in medical departments."
	icon_state = "satchel-medical"
	item_state = "satchel-med"

/obj/item/storage/backpack/wardrobe/satchel/science
	name = "white scientist satchel"
	desc = "Useful for holding research materials."
	icon_state = "satchel-science"
	item_state = "satchel-sci"

/obj/item/storage/backpack/wardrobe/satchel/sec
	name = "black security satchel"
	desc = "A robust satchel for security related needs."
	icon_state = "satchel-security"
	item_state = "satchel-sec"

/obj/item/storage/backpack/wardrobe/satchel/secmed
	name = "security medical satchel"
	desc = "A security-grade satchel, now in security grey!"
	icon_state = "satchel-secmed"
	item_state = "satchel-secmed"

/obj/item/storage/backpack/wardrobe/science
	name = "science backpack"
	desc = "A specially designed backpack. It's fire resistant and smells vaguely of plasma."
	icon_state = "backpack-science"
	item_state = "scipack"

/obj/item/storage/backpack/wardrobe/secmed
	name = "security medical backpack"
	desc = "A security-grade backpack, now in security grey!"
	icon_state = "backpack-secmed"
	item_state = "backpack-secmed"

/obj/item/storage/backpack/wardrobe/security
	name = "red-striped security backpack"
	desc = "It's a very robust backpack."
	icon_state = "backpack-security"
	item_state = "securitypack"
