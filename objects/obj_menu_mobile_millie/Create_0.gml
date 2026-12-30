// Animation Speeds
idle_speed = 8;
boop_speed = 10;
sprite_set_speed(spr_menu_millie_idle, idle_speed, gamespeed_fps);
sprite_set_speed(spr_menu_millie_pout, idle_speed, gamespeed_fps);

// Nose Boop
boop_counter = 0;
boops_until_debug_mode = 20;

booped = false;

nose_boop_x = x + 64;
nose_boop_y = y + 78;
nose_boop_width = x + 78;
nose_boop_height = y + 87;

unboop_timer = 0;
time_until_unbooped = 40;

// Lerp
lerp_speed = 0.1;
millie_target_y = 7;
millie_y = millie_target_y + 30;

// Interpolate
global.time.VariableInterpolate("millie_y", "new_millie_y");

// Step
step = function()
{
	// Move on Start
	millie_y = lerp(millie_y, millie_target_y, lerp_speed);
	
	// Tapped
	if (IotaGetInput("confirm"))
	{
		// Nose boop
		if (mouse_x >= nose_boop_x && mouse_x <= nose_boop_width
			&& mouse_y >= nose_boop_y && mouse_y <= nose_boop_height)
		{
			boop();
		}
	}
	
	// While reacting to nose boop
	if (booped)
	{
		// Return to idle animation
		unboop_timer++;
		if (unboop_timer >= time_until_unbooped)
		{
			booped = false;
			unboop_timer = 0;
			sprite_index = spr_menu_millie_idle;
		}
	}
	// After nose boop ended
	else
	{
		// Subtract from counter over time
		unboop_timer++;
		if (unboop_timer >= (time_until_unbooped / 2))
		{
			unboop_timer = 0;
			if (boop_counter > 0) boop_counter--;
		}
	}
}

global.time.AddTickMethod(step);

// Boop
function boop()
{
	booped = true;
	boop_counter++;
	
	// Toggle Debug
	if (boop_counter >= boops_until_debug_mode)
	{
		boop_counter = 0;
		
		global.debug = !global.debug;
		
		show_debug_message($"Debug {global.debug ? "enabled" : "disabled"}!")
	}
	
	if (global.debug) show_debug_message($"Boop! ({boop_counter})");
	
	sprite_index = spr_menu_millie_booped;
	
	// Reset to first frame
	image_index = 0;
	sprite_set_speed(spr_menu_millie_booped, boop_speed, gamespeed_fps);
}