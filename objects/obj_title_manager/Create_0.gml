global.in_level = false;

// Variables
background_position = 0;
background_move_speed = 0.5;

circle_rotation = 0;
circle_rotation_speed = 0.25;

below_logo = 86;
options_pos = 80;
padding = 16;

selection_padding = 40;

if (!global.mobile) start_string = $"Press {key_to_string(global.keybinds.confirm)} to Start!";
else  start_string = "Tap to Start!";

// Buttons
selected_button = 0;
max_buttons = 3;
selecting = false;

level = rm_lvl_winter;
tutorial = rm_lvl_tutorial;

if (global.beat_tutorial) level_button_colour = c_white;
else level_button_colour = #ABABAB;

// Prevent cheaters from using HD music without the proper rank
if (!global.html)
{
	if (!(global.best_rank == "S+" or global.best_rank == "S" or global.best_rank == "A"))
	{
		global.hd_music = false;
		global.hd_music_toggled = true;
	}
}

// Positions
bottom_of_screen = (global.virtual.height - 12);

// Timers
press_start_timer = 0;
press_start_countdown = 30; // Flicker time
press_start_visible = true;