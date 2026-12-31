/// @desc Move Credits

yellow = #FFFF01;

x = (global.virtual.width / 2)
credits_y = global.virtual.height;

move_speed = 0.25;
credits_end_goal = -360;

// Interpolate
global.time.VariableInterpolate("credits_y", "new_credits_y");

// Step
step = function()
{
	// --- Credits ---
	
	// Move Text
	credits_y -= move_speed;
	
	// End Credits
	if (credits_y <= credits_end_goal) room_goto(rm_menu);
	
	// --- Input ---
	
	// PC
	if (!global.mobile)
	{
		// Go Back to Menu
		if (IotaGetInput("cancel"))
		{
			room_goto(rm_menu);
		}
	}
	
	// Mobile
	else
	{
		// Go Back to Menu
		if (IotaGetInput("confirm"))
		{
			room_goto(rm_menu);
		}
	}
}

global.time.AddTickMethod(step);