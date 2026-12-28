/// An aim without the moving trigger is dropped once the target gets out of reach, and a stunned shooter never fires
/datum/unit_test/gunpoint_reach

/datum/unit_test/gunpoint_reach/Run()
	var/turf/start = run_loc_floor_bottom_left
	var/mob/living/carbon/human/shooter = allocate(/mob/living/carbon/human, start)
	var/mob/living/carbon/human/victim = allocate(/mob/living/carbon/human, locate(start.x + 2, start.y, start.z))
	var/obj/item/weapon/gun/rifle/m41a/rifle = allocate(/obj/item/weapon/gun/rifle/m41a, start)
	// The test room is unlit, a gun cannot be trained on someone the shooter cannot see
	shooter.see_in_dark = 12
	shooter.put_in_active_hand(rifle)
	TEST_ASSERT_EQUAL(shooter.get_active_hand(), rifle, "The shooter is not holding the rifle")
	shooter.gunpoint_triggers = GUNPOINT_TRIGGER_ITEMS

	shooter.hold_up(victim)
	TEST_ASSERT(shooter.GetComponent(/datum/component/gunpoint), "The shooter did not take aim")
	victim.forceMove(locate(start.x + 12, start.y, start.z))
	TEST_ASSERT(!shooter.GetComponent(/datum/component/gunpoint), "The aim followed a target that was moved out of reach")

	victim.forceMove(locate(start.x + 2, start.y, start.z))
	shooter.hold_up(victim)
	var/rounds = rifle.current_mag.current_rounds
	shooter.apply_effect(10, STUN)
	SEND_SIGNAL(victim, COMSIG_MOB_SWAPPED_HAND)
	sleep(1 SECONDS)
	TEST_ASSERT_EQUAL(rifle.current_mag.current_rounds, rounds, "A stunned shooter still opened fire")
	TEST_ASSERT(!shooter.GetComponent(/datum/component/gunpoint), "A stunned shooter kept their aim")
