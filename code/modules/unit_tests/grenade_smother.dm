/// Lying on a grenade with disarm intent takes the blast, so the person beside is hurt far less
/datum/unit_test/grenade_smother

/datum/unit_test/grenade_smother/Run()
	var/open = blast_damage(FALSE)
	var/shielded = blast_damage(TRUE)
	TEST_ASSERT(open > 0, "The grenade did not hurt the bystander at all")
	TEST_ASSERT(shielded < open * 0.5, "Smothering the grenade did not protect the bystander: [shielded] against [open]")

/// Damage a bystander takes from a grenade going off a tile away
/datum/unit_test/grenade_smother/proc/blast_damage(smothered)
	var/turf/start = run_loc_floor_bottom_left
	var/turf/epicenter = locate(start.x + 1, start.y + 1, start.z)
	var/mob/living/carbon/human/hero = allocate(/mob/living/carbon/human, epicenter)
	var/mob/living/carbon/human/bystander = allocate(/mob/living/carbon/human, locate(epicenter.x + 1, epicenter.y, epicenter.z))
	if(smothered)
		hero.set_resting(TRUE)
		hero.a_intent = INTENT_DISARM
	var/obj/item/explosive/grenade/high_explosive/grenade = allocate(/obj/item/explosive/grenade/high_explosive, epicenter)
	grenade.cause_data = create_cause_data(initial(grenade.name), null, grenade)
	grenade.prime()
	sleep(2 SECONDS)
	. = bystander.getBruteLoss() + bystander.getFireLoss()
	qdel(hero)
	qdel(bystander)

/// A slung rifle keeps its flashlight on, only dimmer, and gets the full light back in the hand
/datum/unit_test/slung_rail_light

/datum/unit_test/slung_rail_light/Run()
	var/mob/living/carbon/human/marine = allocate(/mob/living/carbon/human, run_loc_floor_bottom_left)
	var/obj/item/weapon/gun/rifle/m41a/rifle = allocate(/obj/item/weapon/gun/rifle/m41a, run_loc_floor_bottom_left)
	var/obj/item/attachable/flashlight/flashlight = new(rifle)
	flashlight.Attach(rifle)
	marine.put_in_active_hand(rifle)
	flashlight.activate_attachment(rifle, marine)
	TEST_ASSERT(flashlight.light_on, "The flashlight did not switch on")
	var/held_range = rifle.light_range
	marine.drop_inv_item_on_ground(rifle)
	marine.equip_to_slot(rifle, WEAR_BACK)
	TEST_ASSERT(rifle.light_on, "The slung rifle went dark")
	TEST_ASSERT(rifle.light_range < held_range, "The slung light was not dimmed")
	marine.drop_inv_item_on_ground(rifle)
	marine.put_in_active_hand(rifle)
	TEST_ASSERT_EQUAL(rifle.light_range, held_range, "The light did not come back to full strength")
