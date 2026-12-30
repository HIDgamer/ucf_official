#define COMSIG_SIGNAL_CLEANUP_PROBE "signal_cleanup_probe"

/// A deleted datum has to drop its own signals, and listeners have to drop theirs on it, or it is never garbage collected
/datum/unit_test/signal_cleanup

/datum/unit_test/signal_cleanup/Run()
	var/datum/signal_cleanup_probe/target = new
	var/datum/signal_cleanup_probe/listener = new
	target.RegisterSignal(target, COMSIG_SIGNAL_CLEANUP_PROBE, TYPE_PROC_REF(/datum/signal_cleanup_probe, on_probe))
	listener.RegisterSignal(target, COMSIG_SIGNAL_CLEANUP_PROBE, TYPE_PROC_REF(/datum/signal_cleanup_probe, on_probe))

	qdel(target)
	TEST_ASSERT_EQUAL(length(target.signal_procs), 0, "A deleted datum kept a signal on itself")
	TEST_ASSERT_EQUAL(length(listener.signal_procs), 0, "A listener kept its signal on a deleted datum")

	// Food listens to itself, which left soda cans stuck in the garbage queue
	var/obj/item/reagent_container/food/drinks/cans/aspen/can = allocate(/obj/item/reagent_container/food/drinks/cans/aspen)
	qdel(can)
	TEST_ASSERT_EQUAL(length(can.signal_procs), 0, "A deleted soda can kept a signal on itself")

	// An element added during deletion is never detached, and some of them keep a list of what they are on
	var/mob/living/carbon/human/body = allocate(/mob/living/carbon/human)
	qdel(body)
	body.AddElement(/datum/element/blood_trail, "#FF0000")
	var/datum/element/blood_trail/trail = SSdcs.GetElement(list(/datum/element/blood_trail, "#FF0000"))
	TEST_ASSERT(!(body in trail.entered_bloody_turf), "An element held on to a deleted mob")

	// A new queen takes over her hive's tracker, and has to let go of it when she is deleted
	var/mob/living/carbon/xenomorph/queen/first = allocate(/mob/living/carbon/xenomorph/queen)
	var/mob/living/carbon/xenomorph/queen/second = allocate(/mob/living/carbon/xenomorph/queen)
	var/datum/hive_status/hive = first.hive
	var/tracked_group = "hive_[hive.hivenumber]"
	qdel(second)
	TEST_ASSERT(SStracking.leaders[tracked_group] != second, "A deleted queen was still tracked as the hive's leader")
	TEST_ASSERT_EQUAL(SStracking.leaders[tracked_group], hive.living_xeno_queen, "The tracker did not go back to the living queen")

	// Lists that went on naming a mob after it was deleted
	var/mob/living/carbon/human/viewer = allocate(/mob/living/carbon/human)
	var/datum/mob_hud/hud = GLOB.huds[MOB_HUD_MEDICAL_OBSERVER]
	hud.add_hud_to(viewer, viewer)
	GLOB.ai_target_candidate_pool += viewer
	qdel(viewer)
	TEST_ASSERT(!(viewer in hud.hudusers), "A HUD kept a deleted mob as a viewer")
	TEST_ASSERT(!(viewer in GLOB.ai_target_candidate_pool), "The AI target list kept a deleted mob")

	// The research kit handed out a deployed tarp, which took the wearer's clothes and dropped them back after they were deleted.
	// A one in four roll, so enough scientists to meet it
	for(var/roll in 1 to 20)
		var/mob/living/carbon/human/scientist = allocate(/mob/living/carbon/human)
		arm_equipment(scientist, /datum/equipment_preset/survivor/scientist, TRUE, FALSE)
		TEST_ASSERT(scientist.w_uniform?.loc == scientist, "A scientist's uniform is not on them, it is in [scientist.w_uniform?.loc]")
		qdel(scientist)
		TEST_ASSERT(!length(scientist.contents), "A deleted scientist kept [length(scientist.contents)] things")

/// A handler may make a later listener of the same signal stop listening, the ones after it still have to hear it
/datum/unit_test/signal_removed_during_send

/datum/unit_test/signal_removed_during_send/Run()
	var/datum/signal_cleanup_probe/source = new
	var/datum/signal_cleanup_probe/first = new
	var/datum/signal_cleanup_probe/silenced = new
	var/datum/signal_cleanup_probe/last = new
	for(var/datum/signal_cleanup_probe/listener in list(first, silenced, last))
		listener.RegisterSignal(source, COMSIG_SIGNAL_CLEANUP_PROBE, TYPE_PROC_REF(/datum/signal_cleanup_probe, on_probe))
	first.to_silence = silenced
	SEND_SIGNAL(source, COMSIG_SIGNAL_CLEANUP_PROBE)
	TEST_ASSERT_EQUAL(first.heard, 1, "The first listener did not hear the signal")
	TEST_ASSERT_EQUAL(silenced.heard, 0, "A listener that had stopped listening was still called")
	TEST_ASSERT_EQUAL(last.heard, 1, "The listener after the removed one did not hear the signal")
	first.to_silence = null
	qdel(source)

/datum/signal_cleanup_probe
	var/datum/signal_cleanup_probe/to_silence
	var/heard = 0

/datum/signal_cleanup_probe/proc/on_probe(datum/source)
	SIGNAL_HANDLER
	heard++
	to_silence?.UnregisterSignal(source, COMSIG_SIGNAL_CLEANUP_PROBE)

#undef COMSIG_SIGNAL_CLEANUP_PROBE
