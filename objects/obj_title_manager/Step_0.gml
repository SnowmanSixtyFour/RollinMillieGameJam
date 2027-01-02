// Music
if (global.hd_music)
{
	stop_music(mus_title);
	play_music(mus_title_hd);
}
else
{
	stop_music(mus_title_hd);
	play_music(mus_title);
}

// Move BG
background_position += background_move_speed;

// Rotate Circle
circle_rotation += circle_rotation_speed;

// Mobile (Skip Options)
if (global.mobile) if (mouse_check_button_pressed(mb_left)) room_goto(rm_lvl_winter);

if (!selecting)
{
	// Press Start Timer
	press_start_timer++;

	if (press_start_timer >= press_start_countdown)
	{
		press_start_visible = false;
	}

	if (press_start_timer >= (press_start_countdown * 2))
	{
		press_start_timer = 0;
	
		press_start_visible = true;
	}
}
else
{
	if (press_start_visible) press_start_visible = false;
}

if (keyboard_check_pressed(global.keybinds.confirm))
{
	// Select Option
	if (selecting)
	{
		// Level
		if (selected_button == 0)
		{
			if (global.beat_tutorial)
			{
				room_goto(rm_lvl_winter);
			}
		}
		
		// Tutorial
		else if (selected_button == 1)
		{
			room_goto(rm_lvl_tutorial);
		}
	
		// Options
		else if (selected_button == 2)
		{
			room_goto(rm_options);
		}
	}
	else
	{
		selecting = true;
	}
}

if (keyboard_check_pressed(global.keybinds.cancel))
{
	if (selecting)
	{
		press_start_timer = 0;
		press_start_visible = true;
		
		selecting = false;
	}
}

// Change Option
if (selecting)
{
	if (keyboard_check_pressed(vk_down))
	{
		if (selected_button == max_buttons) selected_button = 0;
		else selected_button++;
	}
	
	if (keyboard_check_pressed(vk_up))
	{
		if (selected_button == 0) selected_button = max_buttons;
		else selected_button--;
	}
}