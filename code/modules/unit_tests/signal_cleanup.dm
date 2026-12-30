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

/datum/signal_cleanup_probe

/datum/signal_cleanup_probe/proc/on_probe(datum/source)
	SIGNAL_HANDLER
	return

#undef COMSIG_SIGNAL_CLEANUP_PROBE
