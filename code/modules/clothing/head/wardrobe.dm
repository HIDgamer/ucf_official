// Hats, caps, helmets and coat hoods

/// Hood belonging to a hooded suit or poncho coat
/obj/item/clothing/head/wardrobe/hooded
	var/obj/item/clothing/coat

/obj/item/clothing/head/wardrobe/hooded/Destroy()
	coat = null
	return ..()

/obj/item/clothing/head/wardrobe/hooded/unequipped(mob/user, slot)
	. = ..()
	if(coat && coat:hood_up)
		coat:remove_hood(user)

/obj/item/clothing/head/wardrobe/hooded/dropped(mob/user)
	. = ..()
	if(coat && coat:hood_up)
		coat:remove_hood(user)

/obj/item/clothing/head/wardrobe
	name = "head"
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_armor_protection = BODY_FLAG_HEAD
	w_class = SIZE_MEDIUM
	slowdown = 0

/obj/item/clothing/head/wardrobe/beret/medical/deforest
	name = "Deforest Beret"
	desc = "A Deforest Medical beret, velvet fabrics and directly infused dyes prevent age from tarnishing the striking presence of Deforest rescue personnel."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "deforest_beret"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_armor_protection = BODY_FLAG_HEAD
	w_class = SIZE_MEDIUM
	slowdown = 0

/obj/item/clothing/head/wardrobe/cop_mascot
	name = "policeman mascot head"
	desc = "A blue police mascot head. Formly designed to be a part of the BB Horror Film Franchise, it is now used for Police Theater."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "cop_mascot"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_inv_hide = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE|HIDETOPHAIR

/obj/item/clothing/head/wardrobe/costume/allies
	name = "allies helmet"
	desc = "An ancient military helmet worn by the bravest of warriors. It's only a replica, and probably wouldn't protect you from anything."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "allies_helmet"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/costume/constable
	name = "constable helmet"
	desc = "A british looking helmet."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "constable"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/costume/deckers
	name = "Decker headphones"
	desc = "A neon-blue pair of headphones. They look neo-futuristic."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "decker_hat"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/costume/hairpin
	name = "fancy hairpin"
	desc = "A delicate hairpin normally paired with traditional clothing"
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "hairpin_fancy"
	item_state = "hairpin_fancy"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/costume/irs
	name = "internal revenue service cap"
	desc = "Even in space, you can't avoid the tax collectors."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "irs_hat"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/costume/mailman
	name = "mailman's hat"
	desc = "<i>'Right-on-time'</i> mail service head wear."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "mailman"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/costume/tmc
	name = "Lost M.C. bandana"
	desc = "A small, red bandana tied thin."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "tmc_hat"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/costume/ushanka
	name = "tan ushanka"
	desc = "Perfect for winter in Siberia, da?"
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "ushankadown"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_inv_hide = HIDEEARS|HIDETOPHAIR

/obj/item/clothing/head/wardrobe/costume/yuri
	name = "yuri initiate helmet"
	desc = "A strange, whitish helmet with 3 eyeholes."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "yuri_helmet"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_inv_hide = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE|HIDETOPHAIR

/obj/item/clothing/head/wardrobe/cowboy/grey
	name = "drifter hat"
	desc = "The hat for an assistant with no name."
	icon = 'icons/obj/items/clothing/hats/wardrobe/cowboy.dmi'
	icon_state = "cowboy_hat_grey"
	item_state = "cowboy_hat_grey"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/cowboy.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	item_state_slots = list(WEAR_HEAD = "cowboy_hat_grey")
	armor_melee = 5
	armor_bullet = 5
	armor_laser = 5
	armor_energy = 15

/obj/item/clothing/head/wardrobe/cowboy/white
	name = "ten-gallon hat"
	desc = "There are two kinds of people in the world: those with guns and those that dig. You dig?"
	icon = 'icons/obj/items/clothing/hats/wardrobe/cowboy.dmi'
	icon_state = "cowboy_hat_white"
	item_state = "cowboy_hat_white"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/cowboy.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	item_state_slots = list(WEAR_HEAD = "cowboy_hat_white")
	armor_melee = 5
	armor_bullet = 5
	armor_laser = 5
	armor_energy = 15

/obj/item/clothing/head/wardrobe/fedora
	name = "black fedora"
	desc = "A really cool hat if you're a mobster. A really lame hat if you're not."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "fedora"
	item_state = "fedora"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/fedora/inspector_hat
	name = "inspector's fedora"
	desc = "There's only one man can try to stop an evil villian."
	icon_state = "detective"
	item_state = "det_hat"
	armor_melee = 25
	armor_bullet = 5
	armor_laser = 25
	armor_energy = 35

/obj/item/clothing/head/wardrobe/hats/caphat
	name = "captain's hat"
	desc = "It's good being the king."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "captain"
	item_state = "that"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 25
	armor_bullet = 15
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hats/caphat/armored
	name = "captain's campaign hat"
	desc = "For the Captains who do not shy away from action. Uses reinforced fabric to offer sufficient protection."
	icon_state = "caphelmet"
	armor_melee = 50
	armor_bullet = 40
	armor_laser = 50
	armor_energy = 50

/obj/item/clothing/head/wardrobe/hats/caphat/bunnyears_captain
	name = "captain's bunny ears"
	desc = "A pair of dark blue bunny ears attached to a headband. Worn in lieu of the more traditional bicorn hat."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume_32x48.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/hats/caphat/parade
	name = "captain's parade cap"
	desc = "Worn only by Captains with an abundance of class."
	icon_state = "capcap"

/obj/item/clothing/head/wardrobe/hats/centcom_cap
	name = "\improper CentCom commander cap"
	desc = "Worn by the finest of CentCom commanders. Inside the lining of the cap, lies two faint initials."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "centcom_cap"
	item_state = "that"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 30
	armor_bullet = 15
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hats/centhat
	name = "\improper CentCom hat"
	desc = "It's good to be emperor."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "centcom"
	item_state = "that"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 30
	armor_bullet = 15
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hats/hopcap
	name = "head of personnel's cap"
	desc = "The symbol of true bureaucratic micromanagement."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "hopcap"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 25
	armor_bullet = 15
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hats/hos
	name = "generic head of security hat"
	desc = "Please contact the Nanotrasen Costuming Department if found."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 40
	armor_bullet = 30
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25
	armor_bio = 10

/obj/item/clothing/head/wardrobe/hats/hos/cap
	name = "head of security cap"
	desc = "The robust standard-issue cap of the Head of Security. For showing the officers who's in charge."
	icon_state = "hoscap"

/obj/item/clothing/head/wardrobe/hats/hos/cap/syndicate
	name = "syndicate cap"
	desc = "A black cap fit for a high ranking syndicate officer."

/obj/item/clothing/head/wardrobe/hats/hos/shako
	name = "sturdy shako"
	desc = "Wearing this makes you want to shout \"Down and give me twenty!\" at someone."
	icon_state = "hosshako"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general_64x64.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/hats/imperial
	name = "grey naval officer cap"
	desc = "A grey naval cap with a silver disk in the center."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "impcom"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/hats/imperial/cap
	name = "captain's naval officer cap"
	desc = "A white naval cap with a silver disk in the center."
	icon_state = "impcap"

/obj/item/clothing/head/wardrobe/hats/imperial/ce
	name = "chief engineer's blast helmet"
	desc = "Despite seeming like it's made of metal, it's actually a very cheap plastic.."
	icon_state = "impce"
	armor_melee = 15
	armor_bullet = 5
	armor_laser = 20
	armor_energy = 10
	armor_bomb = 20
	armor_bio = 10
	flags_inv_hide = HIDEMASK|HIDEEARS|HIDEEYES|HIDEFACE|HIDETOPHAIR

/obj/item/clothing/head/wardrobe/hats/imperial/cmo
	name = "chief medical officer's naval cap"
	desc = "A teal naval cap with a silver disk in the center."
	icon_state = "impcmo"

/obj/item/clothing/head/wardrobe/hats/imperial/grey
	name = "dark grey naval officer cap"
	desc = "A dark grey naval cap with a silver disk in the center."
	icon_state = "impcommand"

/obj/item/clothing/head/wardrobe/hats/imperial/helmet
	name = "blast helmet"
	desc = "A sharp helmet with some goggles on the top. Unfortunately, both those and the helmet itself are made of flimsy plastic."
	icon_state = "blast_helmet"

/obj/item/clothing/head/wardrobe/hats/imperial/hop
	name = "head of personnel's naval officer cap"
	desc = "An olive naval cap with a silver disk in the center."
	icon_state = "imphop"

/obj/item/clothing/head/wardrobe/hats/imperial/hos
	name = "head of security's naval officer cap"
	desc = "A tar black naval cap with a silver disk in the center."
	icon_state = "imphos"
	armor_melee = 40
	armor_bullet = 30
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25
	armor_bio = 10

/obj/item/clothing/head/wardrobe/hats/imperial/red
	name = "red naval officer cap"
	desc = "A red naval cap with a silver disk in the center."
	icon_state = "impcap_red"

/obj/item/clothing/head/wardrobe/hats/imperial/white
	name = "white naval officer cap"
	desc = "A white naval cap with a silver disk in the center."
	icon_state = "impcap"

/obj/item/clothing/head/wardrobe/hats/intern
	name = "\improper CentCom Head Intern beancap"
	desc = "A horrifying mix of beanie and softcap in CentCom green. You'd have to be pretty desperate for power over your peers to agree to wear this."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "intern_hat"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/hats/nanotrasen_representative
	name = "representative's hat"
	desc = "Born to be obsessive and snotty."
	icon = 'icons/obj/items/clothing/hats/wardrobe/corporate.dmi'
	icon_state = "representative_hat"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/corporate.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/hats/security_peaked_cap
	name = "security peaked cap"
	desc = "It's a red peaked officer's cap."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "security_peaked_cap"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 30
	armor_bullet = 25
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hats/security_peaked_cap/blue
	desc = "It's a blue peaked officer's cap."
	icon_state = "security_peaked_cap_blue"

/obj/item/clothing/head/wardrobe/hats/warden
	name = "warden's police hat"
	desc = "It's an old armored hat previously issued to the Warden of a security force. Protects the head from impacts."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "wardenhat_police"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 40
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hats/warden/blue
	name = "blue warden's cap"
	desc = "A blue warden's hat. Looking at it gives you the feeling of wanting to keep people in cells for as long as possible."
	icon_state = "wardenhat_blue"

/obj/item/clothing/head/wardrobe/hats/warden/drill
	name = "warden's campaign hat"
	desc = "A special armored campaign hat with the security insignia emblazoned on it. Uses reinforced fabric to offer sufficient protection."
	icon_state = "wardendrill"

/obj/item/clothing/head/wardrobe/hats/warden/spacepol
	name = "police officer's hat"
	desc = "A police officer's hat. This hat emphasizes that you are THE LAW."

/obj/item/clothing/head/wardrobe/helmet/blueshirt
	name = "blue helmet"
	desc = "A reliable, blue tinted helmet reminding you that you <i>still</i> owe that engineer a beer."
	icon = 'icons/obj/items/clothing/hats/wardrobe/helmet.dmi'
	icon_state = "blueshift"
	item_state = "blueshift_helmet"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/helmet.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 35
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/helmet/civilprotection_helmet
	name = "civil protection helmet"
	desc = "I don't know about you, but I'm ready to join Civil Protection just to get a decent meal."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "civilprotection_helmet"
	item_state = "helmet"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 35
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/helmet/guardmanhelmet
	name = "guardman's helmet"
	desc = "Keeps your brain intact when fighting heretics"
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "guardman_helmet"
	item_state = "helmet"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 35
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/helmet/hat/cowboy
	name = "bulletproof cowboy hat"
	desc = "A bulletproof cowboy hat that excels in protecting the wearer against traditional projectile weaponry and explosives to a minor extent."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "cowboy_hat_default"
	item_state = "helmet"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 35
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/helmet/hat/cowboy/cargo
	name = "bulletproof cargo cowboy hat"
	icon_state = "cowboy_hat_cargo"

/obj/item/clothing/head/wardrobe/helmet/hat/cowboy/engineering
	name = "bulletproof engineering cowboy hat"
	icon_state = "cowboy_hat_engi"

/obj/item/clothing/head/wardrobe/helmet/hat/cowboy/medical
	name = "bulletproof medical cowboy hat"
	icon_state = "cowboy_hat_medical"

/obj/item/clothing/head/wardrobe/helmet/hat/cowboy/science
	name = "bulletproof science cowboy hat"
	icon_state = "cowboy_hat_science"

/obj/item/clothing/head/wardrobe/helmet/surplus
	name = "surplus helmet"
	desc = "Standard Security gear. Protects the head from impacts."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "helmet"
	item_state = "helmet"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/helmets_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/helmets_righthand.dmi',
	)
	armor_melee = 35
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/hooded/dinojammies
	desc = "A dinosaur head hood."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "dinojammies_hood"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	item_state_slots = list(WEAR_HEAD = "dinojammies_hood")
	flags_inv_hide = HIDETOPHAIR

/obj/item/clothing/head/wardrobe/hooded/ethereal_rainhood
	name = "ethereal rainhood"
	desc = "Protects against space rain."
	icon = 'icons/obj/items/clothing/hats/wardrobe/ethereal.dmi'
	icon_state = "eth_rainhood"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/ethereal.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/hooded/monkhabit
	name = "monk's hood"
	desc = "For when a man wants to cover up his tonsure."
	icon = 'icons/obj/items/clothing/hats/wardrobe/chaplain.dmi'
	icon_state = "monkhood"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/chaplain.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/hooded/techpriest
	name = "techpriest's hood"
	desc = "A hood for those who REALLY love their toasters."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "techpriesthood"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/hooded/winterhood
	name = "winter hood"
	desc = "A cozy winter hood attached to a heavy winter jacket."
	icon = 'icons/obj/items/clothing/hats/wardrobe/winterhood.dmi'
	icon_state = "hood_winter"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/winterhood.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_bio = 10
	flags_inv_hide = HIDETOPHAIR|HIDEEARS

/obj/item/clothing/head/wardrobe/hooded/winterhood/captain
	icon_state = "hood_captain"
	armor_melee = 25
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hooded/winterhood/cargo
	desc = "A grey hood for a winter coat."
	icon_state = "hood_cargo"

/obj/item/clothing/head/wardrobe/hooded/winterhood/cargo/qm
	desc = "A dark brown winter hood"
	icon_state = "hood_qm"

/obj/item/clothing/head/wardrobe/hooded/winterhood/centcom
	icon_state = "hood_centcom"
	armor_melee = 35
	armor_bullet = 40
	armor_laser = 40
	armor_energy = 50
	armor_bomb = 35

/obj/item/clothing/head/wardrobe/hooded/winterhood/engineering
	desc = "A yellow winter coat hood. Definitely not a replacement for a hard hat."
	icon_state = "hood_engineer"

/obj/item/clothing/head/wardrobe/hooded/winterhood/engineering/atmos
	desc = "A yellow and blue winter coat hood."
	icon_state = "hood_atmos"

/obj/item/clothing/head/wardrobe/hooded/winterhood/engineering/ce
	desc = "A white winter coat hood. Feels surprisingly heavy. The tag says that it's not child safe."
	icon_state = "hood_ce"

/obj/item/clothing/head/wardrobe/hooded/winterhood/engineering/signal_tech
	desc = "A yellow winter coat hood. Definitely not enough to keep you warm near the telecommunications servers."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "winterhood_signal_tech"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/hooded/winterhood/eva
	name = "\proper Endotherm winter hood"
	desc = "A thickly padded hood attached to an even thicker coat."
	icon_state = "hood_eva"
	armor_melee = 10
	armor_laser = 10
	armor_energy = 10
	armor_bio = 50

/obj/item/clothing/head/wardrobe/hooded/winterhood/hop
	icon_state = "hood_hop"

/obj/item/clothing/head/wardrobe/hooded/winterhood/hydro
	desc = "A green winter coat hood."
	icon_state = "hood_hydro"

/obj/item/clothing/head/wardrobe/hooded/winterhood/janitor
	desc = "A purple hood that smells of space cleaner."
	icon_state = "hood_janitor"

/obj/item/clothing/head/wardrobe/hooded/winterhood/medical
	desc = "A white winter coat hood."
	icon_state = "hood_medical"
	armor_bio = 40

/obj/item/clothing/head/wardrobe/hooded/winterhood/medical/chemistry
	icon_state = "hood_chemistry"

/obj/item/clothing/head/wardrobe/hooded/winterhood/medical/cmo
	desc = "A blue winter coat hood."
	icon_state = "hood_cmo"
	armor_bio = 50

/obj/item/clothing/head/wardrobe/hooded/winterhood/medical/paramedic
	desc = "A white winter coat hood with blue markings."
	icon_state = "hood_paramed"

/obj/item/clothing/head/wardrobe/hooded/winterhood/medical/viro
	desc = "A white winter coat hood with green markings."
	icon_state = "hood_viro"

/obj/item/clothing/head/wardrobe/hooded/winterhood/miner
	desc = "A dusty winter coat hood."
	icon_state = "hood_miner"
	armor_melee = 10

/obj/item/clothing/head/wardrobe/hooded/winterhood/formal
	icon = 'icons/obj/items/clothing/hats/wardrobe/winterhood.dmi'
	icon_state = "hood_aformal"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/winterhood.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/hooded/winterhood/blueshield
	desc = "A comfy kevlar-lined hood to go with the comfy kevlar-lined coat."
	icon_state = "hood_blueshield"
	armor_melee = 35
	armor_bullet = 30
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/hooded/winterhood/science
	desc = "A white winter coat hood. This one will keep your brain warm. About as much as the others, really."
	icon_state = "hood_science"
	armor_bomb = 10

/obj/item/clothing/head/wardrobe/hooded/winterhood/science/rd
	desc = "A white winter coat hood. It smells faintly of hair gel."
	icon_state = "hood_rd"
	armor_bomb = 20

/obj/item/clothing/head/wardrobe/hooded/winterhood/security
	desc = "A red, armour-padded winter hood. Definitely not bulletproof, especially not the part where your face goes."
	icon_state = "hood_security"
	armor_melee = 25
	armor_bullet = 15
	armor_laser = 30
	armor_energy = 40
	armor_bomb = 25

/obj/item/clothing/head/wardrobe/mothcap
	name = "mothic softcap"
	desc = "A padded leather cap with goggles, standard issue aboard the moth fleet. Keeps your head warm and debris away from those big eyes."
	icon = 'icons/obj/items/clothing/hats/wardrobe/moth.dmi'
	icon_state = "mothcap"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/moth.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	flags_inv_hide = HIDETOPHAIR

/obj/item/clothing/head/wardrobe/playbunnyears/hos
	name = "head of security's bunny ears"
	desc = "Red and gold bunny ears attached to a headband. Shows your authority over all bunny officers."
	icon = 'icons/obj/items/clothing/hats/wardrobe/costume.dmi'
	icon_state = "hos"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume_32x48.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 40
	armor_bullet = 30
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25
	armor_bio = 10
	flags_armor_protection = BODY_FLAG_HEAD
	w_class = SIZE_MEDIUM
	slowdown = 0

/obj/item/clothing/head/wardrobe/rasta
	name = "rastacap"
	desc = "Perfect for tucking in those dreadlocks."
	icon = 'icons/obj/items/clothing/hats/wardrobe/beanie.dmi'
	icon_state = "beanierasta"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/beanie.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/soft/black
	name = "black cap"
	desc = "It's a baseball hat in a tasteless black colour."
	icon_state = "blacksoft"
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	item_state = "greyscale_softcap"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/soft/paramedic
	name = "paramedic cap"
	desc = "It's a baseball hat with a dark turquoise color with a reflective cross on the top."
	icon_state = "paramedicsoft"
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	item_state = "greyscale_softcap"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/soft/sec/blue
	desc = "It's a robust baseball hat in tasteful blue colour."
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "secbluesoft"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	name = "security cap"
	armor_melee = 30
	armor_bullet = 25
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25
	item_state = "greyscale_softcap"

/obj/item/clothing/head/wardrobe/soft/sec/medical
	name = "security medical cap"
	desc = "It's a robust baseball hat with a tasteful red color with a reflective cross on the top."
	icon_state = "secmedsoft"
	armor_melee = 30
	armor_bullet = 25
	armor_laser = 25
	armor_energy = 35
	armor_bomb = 25
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	item_state = "greyscale_softcap"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/utility/chefhat/i_am_assuming_direct_control
	desc = "The commander in chef's head wear. Upon closer inspection, there seem to be dozens of tiny levers, buttons, dials, and screens inside of this hat. What the hell...?"
	name = "chef's hat"
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	icon_state = "chef"
	item_state = "chefhat"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/utility/hardhat/dblue
	icon_state = "hardhat0_dblue"
	name = "hard hat"
	desc = "A piece of headgear used in dangerous working conditions to protect the head. Comes with a built-in flashlight."
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 15
	armor_bullet = 5
	armor_laser = 20
	armor_energy = 10
	armor_bomb = 20
	armor_bio = 50

/obj/item/clothing/head/wardrobe/utility/hardhat/orange
	icon_state = "hardhat0_orange"
	name = "hard hat"
	desc = "A piece of headgear used in dangerous working conditions to protect the head. Comes with a built-in flashlight."
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 15
	armor_bullet = 5
	armor_laser = 20
	armor_energy = 10
	armor_bomb = 20
	armor_bio = 50

/obj/item/clothing/head/wardrobe/utility/hardhat/red
	icon_state = "hardhat0_red"
	name = "hard hat"
	desc = "A piece of headgear used in dangerous working conditions to protect the head. Comes with a built-in flashlight."
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 15
	armor_bullet = 5
	armor_laser = 20
	armor_energy = 10
	armor_bomb = 20
	armor_bio = 50

/obj/item/clothing/head/wardrobe/utility/hardhat/welding
	name = "welding hard hat"
	desc = "A piece of headgear used in dangerous working conditions to protect the head. Comes with a built-in flashlight AND welding shield! The bulb seems a little smaller though."
	flags_inv_hide = HIDEEYES|HIDEFACE
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	icon_state = "hardhat0_yellow"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 15
	armor_bullet = 5
	armor_laser = 20
	armor_energy = 10
	armor_bomb = 20
	armor_bio = 50

/obj/item/clothing/head/wardrobe/utility/hardhat/welding/dblue
	icon_state = "hardhat0_dblue"
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 15
	armor_bullet = 5
	armor_laser = 20
	armor_energy = 10
	armor_bomb = 20
	armor_bio = 50

/obj/item/clothing/head/wardrobe/utility/hardhat/welding/orange
	icon_state = "hardhat0_orange"
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	armor_melee = 15
	armor_bullet = 5
	armor_laser = 20
	armor_energy = 10
	armor_bomb = 20
	armor_bio = 50

/obj/item/clothing/head/wardrobe/utility/surgerycap
	name = "blue surgery cap"
	desc = "A blue medical surgery cap to prevent the surgeon's hair from entering the insides of the patient!"
	icon = 'icons/obj/items/clothing/hats/wardrobe/utility.dmi'
	icon_state = "surgicalcap"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/utility.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)

/obj/item/clothing/head/wardrobe/utility/surgerycap/cmo
	name = "turquoise surgery cap"
	desc = "The CMO's medical surgery cap to prevent their hair from entering the insides of the patient!"
	icon_state = "surgicalcapcmo"

/obj/item/clothing/head/wardrobe/utility/surgerycap/green
	name = "green surgery cap"
	desc = "A green medical surgery cap to prevent the surgeon's hair from entering the insides of the patient!"
	icon_state = "surgicalcapgreen"

/obj/item/clothing/head/wardrobe/utility/surgerycap/purple
	name = "burgundy surgery cap"
	desc = "A burgundy medical surgery cap to prevent the surgeon's hair from entering the insides of the patient!"
	icon_state = "surgicalcapwine"

/obj/item/clothing/head/wardrobe/utility/surgerycap/sec
	name = "security surgical cap"
	desc = "A security red medical surgery cap to prevent the surgeon's hair from entering the insides of the patient!"
	icon_state = "surgicalcapsec"

/obj/item/clothing/head/wardrobe/wig/natural
	name = "natural wig"
	desc = "A bunch of hair without a head attached. This one changes color to match the hair of the wearer. Nothing natural about that."
	icon = 'icons/mob/humans/onmob/clothing/head/wardrobe/hair_32x48.dmi'
	icon_state = "hair_vlong"
	item_state = "pwig"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/costume.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
	item_state_slots = list(WEAR_HEAD = "wig")
	flags_inv_hide = HIDETOPHAIR

/obj/item/clothing/head/wardrobe/wonka
	name = "wonky hat"
	desc = "Come with me, and you'll be, in a world of OSHA violations!"
	icon = 'icons/obj/items/clothing/hats/wardrobe/general.dmi'
	icon_state = "wonka"
	item_icons = list(
		WEAR_HEAD = 'icons/mob/humans/onmob/clothing/head/wardrobe/general.dmi',
		WEAR_L_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_lefthand.dmi',
		WEAR_R_HAND = 'icons/mob/humans/onmob/inhands/clothing/wardrobe/hats_righthand.dmi',
	)
