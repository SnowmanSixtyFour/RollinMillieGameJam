// Move BG
background_position += background_move_speed;

// Rotate Circle
circle_rotation += circle_rotation_speed;

// Restart Music Fade
audio_sound_gain(mus_title, 1, 0);
audio_sound_gain(mus_title_hd, 1, 0);

// Play Music
if (!global.hd_music) play_music(mus_title);
else play_music(mus_title_hd);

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

// Skip on Mobile
if (global.mobile)
{
	if (mouse_check_button_pressed(mb_left))
	{
		audio_stop_sound(mus_title);
		audio_stop_sound(mus_title_hd);
			
		room_goto(level);
	}
}
// Skip on HTML5
else if (global.html)
{
	if (keyboard_check_pressed(global.keybinds.confirm))
	{
		audio_stop_sound(mus_title);
		audio_stop_sound(mus_title_hd);
			
		room_goto(level);
	}
}
else
{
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
					audio_stop_sound(mus_title);
					audio_stop_sound(mus_title_hd);
			
					room_goto(level);
				}
			}
		
			// Tutorial
			else if (selected_button == 1)
			{
				room_goto(tutorial);
			}
	
			// Options
			else if (selected_button == 2)
			{
				room_goto(rm_options);
			}
		
			// Quit Game
			else if (selected_button == 3)
			{
				game_end();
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
}