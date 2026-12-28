move_transition = false;
transition_finished = false;

transition_x = global.virtual.width;
transition_edge = -12;

transition_speed = 6;
trans_depth = -1;

step = function()
{
	// Confirm
	if (IotaGetInput("confirm")) move_transition = true;
	
	// Transition into Menu
	if (move_transition)
	{
		var new_transition_x = (transition_x - transition_speed);
		if (new_transition_x >= transition_edge) transition_x = new_transition_x;
		else transition_finished = true;
	}

	if (transition_finished)
	{
		leave_title();
	}
}

global.time.AddTickMethod(step);

// Go to Menu
function leave_title()
{
	if (!global.mobile)
	{
		room_goto(rm_menu);
	}
	else
	{
		room_goto(rm_menu_mobile);
	}
}