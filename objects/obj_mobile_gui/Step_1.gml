// If in level
if (global.in_level)
{
	// Variables
	
	var multiplier = 2;
	
	// Running
	
	if (mouse_x >= run_x * -multiplier && mouse_x <= run_x + run_width * multiplier
	&& mouse_y >= run_y * -multiplier && mouse_y <= run_y + run_height * multiplier)
	{
		if (device_mouse_check_button(1, mb_left))
		{
			obj_player.set_running();
		}
		else
		{
			obj_player.set_walking();
		}
	}
	
	// Movement
	
	if (mouse_x >= joy_x * -multiplier && mouse_x <= joy_x + joy_width * multiplier
		&& mouse_y >= joy_y * -multiplier && mouse_y <= joy_y + joy_height * multiplier)
	{
		usable = true;
	}
	else
	{
		usable = false;
	}
	
	if (usable)
	{
		if (device_mouse_check_button(0, mb_left))
		{
			move_x = 0;
			move_y = 0;
	
			using = true;
		}

		if (device_mouse_check_button(0, mb_left))
		{
			using = false;
	
			move_x = 0;
			move_y = 0;
		}

		if (using)
		{
			move_x = mouse_x - joy_x;
			move_y = mouse_y - joy_y;
	
			if (point_distance(0, 0, move_x, move_y) > max_radius)
			{
				var dir = point_direction(0, 0, move_x, move_y);
		
				move_x = lengthdir_x(max_radius, dir);
				move_y = lengthdir_y(max_radius, dir);
			}
		}
	}
	else
	{
		using = false;
	}
}