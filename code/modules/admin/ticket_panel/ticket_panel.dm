#define ADMIN_TAB "admin"
#define MENTOR_TAB "mentor"

/datum/ticket_panel
	var/selected_tab = ADMIN_TAB
	var/selected_ticket = null

/datum/ticket_panel/Destroy(force, ...)
	SStgui.close_uis(src)
	return ..()

/datum/ticket_panel/proc/get_player_info(client/C)
	if(!C || !C.mob)
		return null

	var/mob/M = C.mob
	var/list/info = list()

	if(M.real_name)
		info["ic_name"] = M.real_name

	var/datum/faction/F = GLOB.faction_datums[M.faction]
	if(F)
		info["faction"] = F.name
	else if(M.faction)
		info["faction"] = "[M.faction]"
	else
		info["faction"] = FACTION_NEUTRAL

	if(isobserver(M))
		info["role"] = "Ghost"
	else if(isxeno(M))
		var/mob/living/carbon/xenomorph/X = M
		info["role"] = X.caste_type
	else if(ishuman(M))
		var/mob/living/carbon/human/HUM = M
		if(HUM.comm_title)
			info["role"] = HUM.comm_title
		else if(HUM.job)
			info["role"] = HUM.job
	else if(M.job)
		info["role"] = M.job

	return info


/datum/ticket_panel/proc/format_adminhelp_ticket(datum/admin_help/AH, client/viewer = null)
	var/status = AH.state == AHELP_ACTIVE ? "open" : AH.state == AHELP_RESOLVED ? "resolved" : "closed" // just setting some readable names, I suppose

	var/list/formatted_responses = list()
	for(var/key in AH.ticket_interactions)
		var/list/interaction = AH.ticket_interactions[key]
		formatted_responses += list(interaction)

	var/list/player_info = get_player_info(AH.initiator)

	return list(
		"id" = AH.id,
		"subject" = AH.subject,
		"author" = AH.initiator_key_name || "Unknown",
		"message" = AH.initial_message || "No message",
		"latest_message" = AH.latest_message,
		"status" = status,
		"timestamp" = AH.time_activity["opened_at"],
		"closed_at" = AH.time_activity["closed_at"],
		"claimed_by" = AH.marked_admin,
		"all_responses" = formatted_responses,
		"viewer_is_claiming" = (AH.marked_admin == (viewer ? viewer.ckey : usr?.ckey) ? TRUE : FALSE),
		"is_archived" = (AH.state != AHELP_ACTIVE),
		"ic_name" = player_info ? player_info["ic_name"] : null,
		"faction" = player_info ? player_info["faction"] : null,
		"role" = player_info ? player_info["role"] : null
	)

/datum/ticket_panel/proc/format_mentorhelp_ticket(datum/mentorhelp/MH, client/viewer = null)
	if(!viewer)
		viewer = usr.client

	var/status = MH.open ? (MH.mentor ? "claimed" : "open") : "closed"

	var/list/player_info = get_player_info(MH.author)

	var/ic_name = (player_info ? player_info["ic_name"] : null) || MH.get_author_ic_name()
	var/faction = (player_info ? player_info["faction"] : null) || MH.get_author_faction()
	var/role = (player_info ? player_info["role"] : null) || MH.get_author_role()

	var/list/formatted_responses = list()
	for(var/key in MH.ticket_interactions)
		var/list/interaction = MH.ticket_interactions[key]
		var/list/filtered_interaction = interaction.Copy()

		filtered_interaction["author"] = MH.get_display_name(viewer, interaction["author"])

		if(viewer && !CLIENT_IS_STAFF(viewer))
			if(MH.author_key && filtered_interaction["message"])
				filtered_interaction["message"] = replacetext(filtered_interaction["message"], MH.author_key, ic_name)

		formatted_responses += list(filtered_interaction)

	var/display_author = MH.get_display_name(viewer, MH.author)

	var/display_msg = MH.initial_message
	var/display_latest = MH.latest_message
	if(viewer && !CLIENT_IS_STAFF(viewer))
		if(MH.author_key)
			display_msg = replacetext(display_msg, MH.author_key, ic_name)
			display_latest = replacetext(display_latest, MH.author_key, ic_name)

	return list(
		"id" = MH.id,
		"subject" = MH.subject,
		"author" = display_author || "Unknown",
		"message" = display_msg || "No message",
		"latest_message" = display_latest,
		"status" = status,
		"timestamp" = MH.time_activity["opened_at"],
		"closed_at" = MH.time_activity["closed_at"],
		"claimed_by" = MH.mentor ? MH.mentor.ckey : null,
		"all_responses" = formatted_responses,
		"viewer_is_claiming" = (MH.mentor && (MH.mentor.ckey == viewer?.ckey) ? TRUE : FALSE),
		"is_archived" = !MH.open,
		"ic_name" = ic_name,
		"faction" = faction,
		"role" = role
	)

/datum/ticket_panel/ui_data(mob/user)
	if(!user?.client)
		return

	var/client/C = user.client
	if(!C.ticket_panel)
		C.ticket_panel = new /datum/ticket_panel()

	var/list/data = list(
		"is_admin" = CLIENT_IS_STAFF(C) ? TRUE: FALSE,
		"is_mentor" = CLIENT_IS_MENTOR(C) ? TRUE : FALSE,
		"selected_tab" = C.ticket_panel.selected_tab,
		"selected_ticket" = C.ticket_panel.selected_ticket,
		"admin_open_tickets" = list(),
		"mentor_open_tickets" = list(),
		"admin_archived_tickets" = list(),
		"mentor_archived_tickets" = list()
	)

	if(CLIENT_IS_STAFF(user.client))
		for(var/datum/admin_help/AH in GLOB.ahelp_tickets.active_tickets)
			data["admin_open_tickets"] += list(format_adminhelp_ticket(AH, C))

		for(var/datum/admin_help/AH in GLOB.ahelp_tickets.closed_tickets)
			data["admin_archived_tickets"] += list(format_adminhelp_ticket(AH, C))

		for(var/datum/admin_help/AH in GLOB.ahelp_tickets.resolved_tickets)
			data["admin_archived_tickets"] += list(format_adminhelp_ticket(AH, C))

	for(var/id in GLOB.mentorhelp_manager.active_tickets)
		var/datum/mentorhelp/MH = GLOB.mentorhelp_manager.get_ticket_by_id(id)
		if(istype(MH))
			data["mentor_open_tickets"] += list(format_mentorhelp_ticket(MH, C))

	for(var/id in GLOB.mentorhelp_manager.archived_tickets)
		var/datum/mentorhelp/MH = GLOB.mentorhelp_manager.get_ticket_by_id(id)
		if(istype(MH))
			data["mentor_archived_tickets"] += list(format_mentorhelp_ticket(MH, C))

	return data

/datum/ticket_panel/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return

	var/client/current_client = ui.user.client
	var/mob/current_mob = ui.user

	if(!CLIENT_IS_STAFF(current_client))
		selected_tab = MENTOR_TAB

	switch(action)
		if("refresh")
			return TRUE
		if("select_tab")
			return handle_select_tab(current_mob, params)
		if("select_ticket")
			return handle_select_ticket(current_mob, params)
		if("start_adminhelp")
			return handle_start_adminhelp(current_mob)
		if("start_mentorhelp")
			return handle_start_mentorhelp(current_mob)
		if("open_player_panel")
			return handle_open_player_panel(current_mob, params)
		if("autoreply")
			return handle_autoreply(current_mob, params)
		if("reopen_ticket")
			return handle_reopen_ticket(current_mob, params)
		if("close_ticket")
			return handle_close_ticket(current_mob, params)
		if("claim_ticket")
			return handle_claim_ticket(current_mob, params)
		if("defer_ticket")
			return handle_defer_ticket(current_mob, params)
		if("reply_ticket")
			return handle_reply_ticket(current_mob, params)
		if("set_subject")
			return handle_set_subject(current_mob, params)
		if("get_author_notes")
			return handle_get_author_notes(current_mob, params)
		if("ban_author")
			return handle_ban_author(current_mob, params)

// One proc for each action of the panel, called by ui_act()
/datum/ticket_panel/proc/handle_select_tab(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	if(params["tab"] == ADMIN_TAB && !CLIENT_IS_STAFF(current_client))
		return FALSE
	if(!current_client.ticket_panel)
		current_client.ticket_panel = new /datum/ticket_panel()
	current_client.ticket_panel.selected_tab = params["tab"]
	current_client.ticket_panel.selected_ticket = null
	return TRUE

/datum/ticket_panel/proc/handle_select_ticket(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	if(!current_client.ticket_panel)
		current_client.ticket_panel = new /datum/ticket_panel()
	current_client.ticket_panel.selected_ticket = text2num(params["ticket_id"])
	return TRUE

/datum/ticket_panel/proc/handle_start_adminhelp(mob/current_mob)
	var/client/current_client = current_mob.client
	if(!CLIENT_IS_STAFF(current_client))
		tgui_alert(current_mob, "Silly! You need to be an admin to use this feature.")
		return FALSE

	var/list/possible_targets = list()
	for(var/client/target in GLOB.clients)
		if(!target.mob)
			continue
		possible_targets[target] = "[target.key]"

	if(!LAZYLEN(possible_targets))
		tgui_alert(current_mob, "No players available to message.")
		return FALSE

	var/client/target = tgui_input_list(current_mob, "Select a player to message:", "New Adminhelp", possible_targets)
	if(!target || !istype(target) || !target.mob)
		return FALSE

	if(istype(target.current_ticket) && target.current_ticket.state == AHELP_ACTIVE)
		current_client.ticket_panel.selected_tab = ADMIN_TAB
		current_client.ticket_panel.selected_ticket = target.current_ticket.id
		to_chat(current_mob, SPAN_NOTICE("Switched to existing admin ticket for [target.username()]"))
		return TRUE

	current_client.cmd_admin_pm(target, null)
	return TRUE

/datum/ticket_panel/proc/handle_start_mentorhelp(mob/current_mob)
	var/client/current_client = current_mob.client
	if(!CLIENT_IS_MENTOR(current_client) && !CLIENT_IS_STAFF(current_client))
		tgui_alert(current_mob, "You need to be a mentor or admin to use this feature.")
		return FALSE

	var/list/possible_targets = list()
	for(var/client/target in GLOB.clients)
		if(!target.mob)
			continue
		var/ic_name = target.mob.real_name || target.mob.name || "Unknown"
		if(CLIENT_IS_STAFF(current_client))
			possible_targets[target] = "[target.username()]/([ic_name])"
		else
			possible_targets[target] = "[ic_name]"

	if(!LAZYLEN(possible_targets))
		tgui_alert(current_mob, "No non-staff players available to message.")
		return FALSE

	var/client/target = tgui_input_list(current_mob, "Select a player to message:", "New Mentorhelp", possible_targets)
	if(!target || !istype(target) || !target.mob)
		return FALSE

	if(istype(target.current_mhelp) && target.current_mhelp.open)
		current_client.ticket_panel.selected_tab = MENTOR_TAB
		current_client.ticket_panel.selected_ticket = target.current_mhelp.id
		to_chat(current_mob, SPAN_NOTICE("Switched to existing mentor ticket for [target.current_mhelp.get_display_name(current_client, target)]"))
		return TRUE

	if(GLOB.mentorhelp_manager.get_active_ticket_by_ckey(target.ckey))
		to_chat(current_mob, SPAN_WARNING("This user already has an open mentor ticket. Please close it first or use the existing one."), confidential = TRUE)
		return FALSE

	var/msg = tgui_input_text(current_mob, "Enter your message:", "New Mentorhelp")
	if(!msg)
		return FALSE

	var/datum/mentorhelp/MH = GLOB.mentorhelp_manager.create_ticket(target, msg)
	MH.notify(SPAN_PURPLE("[MH.get_display_name(null, current_client)] started a mentor conversation with [MH.get_display_name(current_client, target)]"),
		unformatted_text = "[MH.get_display_name(null, current_client)] started a mentor conversation with [MH.get_display_name(current_client, target)]")
	MH.initial_message = msg
	MH.mark(current_client)
	MH.Respond(msg, current_client)

	return TRUE

/datum/ticket_panel/proc/handle_open_player_panel(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	if(!current_client.admin_holder)
		to_chat(current_mob, SPAN_WARNING("You don't have permission to open a player panel."))
		return FALSE

	var/mob/player
	var/ticket_id = text2num(params["ticket_id"])

	switch(selected_tab)
		if(ADMIN_TAB)
			var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
			if(!istype(AH))
				to_chat(current_mob, SPAN_WARNING("Invalid admin ticket selected."))
				return FALSE
			player = AH.initiator.mob

		if(MENTOR_TAB)
			var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
			if(!istype(MH))
				to_chat(current_mob, SPAN_WARNING("Invalid mentor ticket selected."))
				return FALSE
			player = MH.author.mob

	if(!player || !player.ckey)
		to_chat(current_mob, SPAN_WARNING("Could not find player associated with this ticket."))
		return FALSE

	current_client.admin_holder.show_player_panel(player)
	return TRUE

/datum/ticket_panel/proc/handle_autoreply(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	var/ticket_id = text2num(params["ticket_id"])
	if(selected_tab == ADMIN_TAB)
		var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
		if(AH)
			AH.AutoReply()
			return TRUE
	else
		var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
		if(MH)
			MH.autoresponse(current_client)
			return TRUE

/datum/ticket_panel/proc/handle_reopen_ticket(mob/current_mob, list/params)
	var/ticket_id = text2num(params["ticket_id"])
	if(selected_tab == ADMIN_TAB)
		var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
		if(!AH)
			to_chat(current_mob, SPAN_WARNING("Invalid admin ticket selected."))
			return FALSE

		var/client/target = AH.initiator
		if(!target)
			to_chat(current_mob, SPAN_WARNING("Could not find player associated with this ticket."))
			return FALSE

		if(target.current_ticket && target.current_ticket.state == AHELP_ACTIVE)
			to_chat(current_mob, SPAN_WARNING("This user already has an open ticket. Please close it first or use the existing one."), confidential = TRUE)
			return FALSE
		AH.Reopen()

		return TRUE
	else
		var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
		if(!MH)
			to_chat(current_mob, SPAN_WARNING("Invalid mentor ticket selected."))
			return FALSE

		if(GLOB.mentorhelp_manager.get_active_ticket_by_ckey(MH.author_key))
			to_chat(current_mob, SPAN_WARNING("This user already has an open mentor ticket. Please close it first or use the existing one."), confidential = TRUE)
			return FALSE

		MH.reopen()

		return TRUE

/datum/ticket_panel/proc/handle_close_ticket(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	var/ticket_id = text2num(params["ticket_id"])
	switch(selected_tab)
		if(ADMIN_TAB)
			var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
			if(AH)
				if(AH.marked_admin && AH.marked_admin != current_mob.ckey)
					to_chat(current_mob, SPAN_WARNING("You don't have permission to close this ticket."))
					return
				if(AH.state != AHELP_ACTIVE)
					to_chat(current_mob, SPAN_WARNING("This ticket is already [AH.state == AHELP_RESOLVED ? "resolved" : "closed"]."))
					return
				AH.Resolve(current_mob.ckey, FALSE)
				message_admins("[key_name_admin(current_mob)] closed ticket #[ticket_id]")
				log_admin("Ticket #[ticket_id] closed by [key_name(current_mob)]")
		if(MENTOR_TAB)
			var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
			if(MH)
				if(!MH.open)
					to_chat(current_mob, SPAN_WARNING("This mentor ticket is already closed."))
					return

				if(MH.mentor && MH.mentor.ckey != current_mob.ckey && !CLIENT_IS_STAFF(current_client))
					to_chat(current_mob, SPAN_WARNING("You don't have permission to close this ticket."))
					return

				MH.close(current_client)
				log_admin_private("Mentor ticket from [MH.author_key] closed by [key_name(current_mob)]")
			else
				to_chat(current_mob, SPAN_WARNING("This ticket does not exist or has been deleted."))
	return TRUE

/datum/ticket_panel/proc/handle_claim_ticket(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	var/ticket_id = text2num(params["ticket_id"])
	switch(selected_tab)
		if(ADMIN_TAB)
			var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
			if(AH)
				if(AH.marked_admin)
					if(AH.marked_admin == current_mob.ckey)
						AH.unmark_ticket()
						message_admins("[key_name_admin(current_mob)] unclaimed ticket #[ticket_id]")
					else
						AH.mark_ticket(current_mob)
				else
					AH.mark_ticket(current_mob)
					message_admins("[key_name_admin(current_mob)] claimed ticket #[ticket_id]")
		else
			var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
			if(!MH)
				return FALSE

			if(MH.mentor)
				if(MH.mentor.ckey == current_mob.ckey)
					MH.unmark(current_client)
				else
					MH.mark(current_client)
			else
				MH.mark(current_client)

	return TRUE

/datum/ticket_panel/proc/handle_defer_ticket(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	var/ticket_id = text2num(params["ticket_id"])
	switch(selected_tab)
		if(ADMIN_TAB)
			var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
			if(AH)
				AH.defer_to_mentors()
		if(MENTOR_TAB)
			var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
			if(MH)
				MH.defer_to_admins(current_client)
	return TRUE

/datum/ticket_panel/proc/handle_reply_ticket(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	var/ticket_id = text2num(params["ticket_id"])
	if(!ticket_id)
		return

	var/message = tgui_input_text(current_mob, "Enter your response:", "Reply to Ticket", multiline = TRUE)
	if(!message || !current_mob.client)
		return

	if(selected_tab == ADMIN_TAB)
		var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
		if(AH)
			if(!AH.marked_admin)
				AH.mark_ticket(current_mob)
			current_client.cmd_admin_pm(AH.initiator, message)
	else
		var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
		if(MH)
			if(!MH.mentor)
				MH.mark(current_client)
			MH.Respond(message, current_client)

	return TRUE

/datum/ticket_panel/proc/handle_set_subject(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	var/ticket_id = text2num(params["ticket_id"])
	if(!ticket_id)
		return

	if(selected_tab == ADMIN_TAB)
		var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
		if(AH)
			var/new_subject = tgui_input_text(current_mob, "Enter a subject for this ticket:", "Set Ticket Subject", AH.subject, 100)
			if(!new_subject)
				return
			AH.set_subject(new_subject, current_client)
	else
		var/datum/mentorhelp/MH = mentorhelp_by_id(ticket_id)
		if(!MH)
			to_chat(current_mob, SPAN_WARNING("This ticket does not exist."))
			return
		var/new_subject = tgui_input_text(current_mob, "Enter a subject for this ticket:", "Set Ticket Subject", MH.subject, 100)
		if(!new_subject)
			return
		MH.set_subject(new_subject, current_mob.client)
	return TRUE

/datum/ticket_panel/proc/handle_get_author_notes(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	if(!check_client_rights(current_client, R_BAN))
		to_chat(current_mob, SPAN_NOTICE("You don't have permission to view author notes."))
		return FALSE

	if(!(selected_tab == ADMIN_TAB))
		to_chat(current_mob, SPAN_WARNING("You can only view author notes from admin tickets."))
		return FALSE

	var/ticket_id = text2num(params["ticket_id"])
	var/datum/admin_help/AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
	if(!AH)
		to_chat(current_mob, SPAN_WARNING("Unable to find ticket."))
		return FALSE

	var/mob/noted_mob = AH.initiator.mob
	if(!noted_mob || !noted_mob.ckey)
		to_chat(current_mob, SPAN_WARNING("Unable to find mob."))
		return FALSE

	var/datum/player_action/show_notes = GLOB.pp_actions["show_notes"]
	if(show_notes)
		show_notes.act(current_client, noted_mob)

	return TRUE

/datum/ticket_panel/proc/handle_ban_author(mob/current_mob, list/params)
	var/client/current_client = current_mob.client
	if(!check_client_rights(current_client, R_BAN))
		to_chat(current_mob, SPAN_WARNING("You don't have permission to ban players."))
		return FALSE

	var/ticket_id = text2num(params["ticket_id"])
	if(!ticket_id)
		return FALSE

	var/datum/admin_help/AH
	if(selected_tab == ADMIN_TAB)
		AH = GLOB.ahelp_tickets.TicketByID(ticket_id)
	else
		to_chat(current_mob, SPAN_WARNING("Can only ban from admin tickets."))
		return FALSE

	if(!AH || !AH.initiator)
		to_chat(current_mob, SPAN_WARNING("Unable to find ticket or player."))
		return FALSE

	var/mob/banned_mob = AH.initiator.mob
	if(!current_mob || !current_mob.ckey)
		to_chat(current_mob, SPAN_WARNING("Unable to find player to ban."))
		return FALSE

	var/choice = tgui_alert(current_mob, "Are you sure you want to permaban [banned_mob.ckey]?", "Ban [banned_mob.ckey]", list("Ban", "Cancel"))

	if(!choice || (choice == "Cancel"))
		return FALSE

	var/datum/player_action/perm_ban = GLOB.pp_actions["permanent_ban"]
	if(!perm_ban)
		return FALSE
	if(!perm_ban.act(current_client, banned_mob))
		return FALSE

	AH.Resolve(current_mob.ckey, FALSE)
	message_admins("[key_name_admin(current_mob)] banned [key_name_admin(banned_mob)] and closed ticket #[ticket_id]")
	log_admin("Ticket #[ticket_id] closed by [key_name(current_mob)] after banning [banned_mob.ckey]")
	return TRUE

/datum/ticket_panel/tgui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if (!ui)
		ui = new(user, src, "TicketPanel", "Ticket Panel")
		ui.set_autoupdate(FALSE)
		ui.open()


/datum/ticket_panel/ui_status(mob/user, datum/ui_state/state)
	return UI_INTERACTIVE

/datum/admins/proc/ticket_panel()
	set name = "Ticket panel"
	set desc = "Allows you to see tickets open for adminhelps and mentorhelps."
	set category = "Admin"

	if(!CLIENT_IS_MENTOR(usr.client) && !CLIENT_IS_STAFF(usr.client))
		to_chat(usr, SPAN_WARNING("You need to be an admin or mentor in order to access this panel..."))
		return

	var/datum/ticket_panel/ticket_panel = usr.client.ticket_panel

	if(!ticket_panel)
		ticket_panel = new()
		usr.client.ticket_panel = ticket_panel

	ticket_panel.tgui_interact(usr)

#undef ADMIN_TAB
#undef MENTOR_TAB
