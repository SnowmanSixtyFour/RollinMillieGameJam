/// @desc Move Credits

// Variables
credits_y = 0;

// Interpolate
global.time.VariableInterpolate("credits_y", "new_credits_y");

// Step
step = function()
{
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