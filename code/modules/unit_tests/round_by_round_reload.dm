/// Shotguns and revolvers can be fed round by round by dragging a handful onto them
/datum/unit_test/round_by_round_reload

/datum/unit_test/round_by_round_reload/proc/make_loader(obj/item/weapon/gun/gun, obj/item/ammo_magazine/handful/handful)
	var/mob/living/carbon/human/loader = allocate(/mob/living/carbon/human, run_loc_floor_bottom_left)
	loader.skills = new /datum/skills()
	loader.skills.set_skill(SKILL_FIREARMS, 1)
	loader.put_in_r_hand(gun)
	loader.put_in_l_hand(handful)
	return loader

/datum/unit_test/round_by_round_reload/Run()
	var/obj/item/weapon/gun/shotgun/pump/shotgun = allocate(/obj/item/weapon/gun/shotgun/pump, run_loc_floor_bottom_left, TRUE)
	var/obj/item/ammo_magazine/handful/shotgun/buckshot/shells = allocate(/obj/item/ammo_magazine/handful/shotgun/buckshot)
	var/mob/living/carbon/human/loader = make_loader(shotgun, shells)
	var/expected = min(shotgun.current_mag.max_rounds, shells.current_rounds)
	TEST_ASSERT(expected > 1, "The shotgun case needs more than one round to show a loop")
	shotgun.MouseDrop_T(shells, loader)
	TEST_ASSERT_EQUAL(shotgun.current_mag.current_rounds, expected, "Rounds loaded into the shotgun")

	var/obj/item/weapon/gun/revolver/m44/revolver = allocate(/obj/item/weapon/gun/revolver/m44, run_loc_floor_bottom_left, TRUE)
	var/obj/item/ammo_magazine/handful/revolver/bullets = allocate(/obj/item/ammo_magazine/handful/revolver)
	loader = make_loader(revolver, bullets)
	var/carried = bullets.current_rounds
	// A closed cylinder refuses every round, so the loading has to give up instead of trying forever
	revolver.current_mag.chamber_closed = TRUE
	revolver.MouseDrop_T(bullets, loader)
	TEST_ASSERT_EQUAL(revolver.current_mag.current_rounds, 0, "Rounds loaded through a closed cylinder")
	revolver.current_mag.chamber_closed = FALSE
	revolver.MouseDrop_T(bullets, loader)
	TEST_ASSERT_EQUAL(revolver.current_mag.current_rounds, min(revolver.current_mag.max_rounds, carried), "Rounds loaded into the revolver")
