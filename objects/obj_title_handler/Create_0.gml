// Visuals
circle_rotation = 0;
circle_rotation_speed = 0.25;

press_start_visible = false;

press_start_timer = 0;
press_start_countdown = 25;
press_start_visible = true;

start_string = $"Press {key_to_string(global.keybinds.confirm)} to Start!";
if (global.mobile) start_string = "Tap Anywhere to Start!";

// Transition
move_transition = false;
transition_finished = false;

transition_x = global.virtual.width;
transition_edge = -12;

transition_speed = 6;
trans_depth = -1;

// Step
step = function()
{
	// Visuals
	circle_rotation += circle_rotation_speed;
	
	press_start_timer++;
	if (press_start_timer >= press_start_countdown)
	{
		press_start_timer = 0;
		press_start_visible = !press_start_visible;
	}
	
	// Confirm
	if (!move_transition)
	{
		if (IotaGetInput("confirm"))
		{
			move_transition = true;
			
			press_start_countdown /= 5;
		}
	}
	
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