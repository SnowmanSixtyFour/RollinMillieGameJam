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

// BG

bg_position += bg_move_speed;

// Options

// Select Button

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

// On Button Selected
if (keyboard_check_pressed(global.keybinds.confirm))
{
	// FPS
	if (selected_button == 0)
	{
		global.show_fps = !global.show_fps;
	}
	
	// HD Music
	if (selected_button == 1)
	{
		if (global.best_rank == "S" or global.best_rank == "A")
		{
			global.hd_music = !global.hd_music;
			global.hd_music_toggled = true;
		}
	}
	
	// Hard Mode
	if (selected_button == 2)
	{
		global.hard_mode = !global.hard_mode;
	}
	
	// Back
	if (selected_button == 3)
	{
		leave_options();
	}
	
	// Save after doing anything
	save_options();
}

// Leave Options
if (keyboard_check_pressed(global.keybinds.cancel))
{
	leave_options();
}