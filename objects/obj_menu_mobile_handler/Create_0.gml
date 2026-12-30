// Transition
transition_y = -12;
trans_move_speed = 6;

// Millie
millie_x = 109;
millie_y = 7;
instance_create_depth(millie_x, millie_y, 0, obj_menu_mobile_millie);

// Interpolate
global.time.VariableInterpolate("transition_y", "new_transition_y");

// Step
step = function()
{
	// Move Transition
	if (transition_y <= global.virtual.height) transition_y += trans_move_speed;
}

global.time.AddTickMethod(step);