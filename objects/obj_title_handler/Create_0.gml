// Circle
circle_rotation = 0;
circle_rotation_speed = 0.25;

// Lerp
lerp_padding = 60;
lerp_speed = 0.1;

logo_target_y = 12;
start_target_y = 88;
credits_target_y = global.virtual.height - 27;
version_target_y = global.virtual.height - 12;

logo_y = logo_target_y - lerp_padding;
start_y = start_target_y + lerp_padding;
credits_y = credits_target_y + lerp_padding;
version_y = version_target_y + lerp_padding;

// Press Start
press_start_visible = false;

press_start_timer = 0;
press_start_countdown = 25;
press_start_visible = true;

start_string = $"Press {key_to_string(global.keybinds.confirm)} to Start!";
if (global.mobile) start_string = "Tap Anywhere to Start!";

// Transition
move_transition = false;
transition_finished = false;

transition_x = (global.virtual.width + 2);
transition_edge = -12;

transition_speed = 6;
trans_depth = -1;

// Interpolate
global.time.VariableInterpolate("logo_y", "new_logo_y");
global.time.VariableInterpolate("start_y", "new_start_y");
global.time.VariableInterpolate("credits_y", "new_credits_y");
global.time.VariableInterpolate("version_y", "new_version_y");
global.time.VariableInterpolate("transition_x", "new_transition_x");

// Step
step = function()
{
	// Music
	play_music(mus_title);
	
	// Visuals
	circle_rotation += circle_rotation_speed;
	
	logo_y = lerp(logo_y, logo_target_y, lerp_speed);
	start_y = lerp(start_y, start_target_y, lerp_speed);
	credits_y = lerp(credits_y, credits_target_y, lerp_speed);
	version_y = lerp(version_y, version_target_y, lerp_speed);
	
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
			
			play_sfx(sfx_confirm);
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