/// @desc Initialize Options

// --- Variables ---

// Strings

name_options = "Options";
name_suffix = " Settings";

name_video = "Video" + name_suffix;
name_audio = "Audio" + name_suffix;
name_controls = "Controls";

menu_name = name_options;
text_padding = 4;
text_spacing = 16;

on = "ON";
off = "OFF";

rebind_prompt = $"Press any key to rebind NAME.\nPress {key_to_string(global.keybinds.cancel)} to cancel.";

// Options

main_options =
[
	name_video,
	name_audio,
	name_controls,
	"Back",
];

video_options =
[
	"Fullscreen",
	"FPS",
	"Show Stats",
	"Back",
];

audio_options =
[
	"Master",
	"Music",
	"SFX",
	"Classic Music",
	"Back",
];

controls_options =
[
];

current_options = [];

selected_option = 0;
new_selected_option = 0; // Hold selection before applying

can_select = true;
can_choose_option = false;

start_x = 2;
start_y = 16;

min_framerate = 60;
max_framerate = 120;
framerate_increment = 10;

max_volume = 1.0;
min_volume = 0.0;
volume_increment = 0.1;

enum Menu {
	Options,
	Video,
	Audio,
	Controls,
}

current_menu = Menu.Options;

// Start on Main Options
change_menu(Menu.Options);

// --- Update ---

// Step
step = function()
{
	// --- Background ---
	
	// Capitalize Menu Name
	menu_name = string_upper(menu_name);
	
	// --- Options ---
	
	// In Main Options
	if (current_menu == Menu.Options)
	{
		if (IotaGetInput("confirm"))
		{
			can_choose_option = false;
			
			switch (selected_option)
			{
				// Video
				case 0:
					change_menu(Menu.Video);
					break;
				
				// Audio
				case 1:
					change_menu(Menu.Audio);
					break;
				
				// Controls
				case 2:
					change_menu(Menu.Controls);
					break;
				
				// Back
				case 3:
					room_goto(rm_menu);
					break;
				
				// Could not find an option
				default:
					break;
			}
			
			// Delay before allowing another selection
			alarm_set(0, 5);
		}
		
		// Go Back to Menu
		if (IotaGetInput("cancel"))
		{
			room_goto(rm_menu);
		}
	}
	// In SubMenu
	else
	{
		// Return to Main Options
		if (IotaGetInput("cancel"))
		{
			change_menu(Menu.Options);
		}
	}
	
	// During SubMenus
	if (can_choose_option)
	{
		// Get Input Direction
		var input_direction = IotaGetInput("right_press") - IotaGetInput("left_press");
		
		if (current_menu == Menu.Video)
		{
			// Update Options
			video_options[0] = $"Fullscreen: {global.fullscreen ? on : off}";
			video_options[1] = $"FPS: {global.framerate}";
			video_options[2] = $"Show Stats: {global.show_fps ? on : off}";
		
			// On Left/Right
			if (IotaGetInput("left_press") || IotaGetInput("right_press"))
			{
				switch (selected_option)
				{
					// Framerate
					case 1:
						var new_framerate = (global.framerate + (input_direction * framerate_increment));
						if (new_framerate >= min_framerate && new_framerate <= max_framerate) global.framerate = new_framerate;
						break;
				
					default:
						break;
				}
			}
		
			// On Confirm
			if (IotaGetInput("confirm"))
			{
				switch (selected_option)
				{
					// Fullscreen
					case 0:
						global.fullscreen = !global.fullscreen;
						window_set_fullscreen(global.fullscreen);
						break;
				
					// Show FPS
					case 2:
						global.show_fps = !global.show_fps;
						break;
				
					// Back
					case 3:
						change_menu(Menu.Options);
						save_options();
						break;
				
					default:
						break;
				}
			}
		}
		else if (current_menu == Menu.Audio)
		{
			// Update Options
			var volume_multiplier = 100;
			audio_options[0] = $"Master: {round(global.volume_master * volume_multiplier)}";
			audio_options[1] = $"Music: {round(global.volume_music * volume_multiplier)}";
			audio_options[2] = $"SFX: {round(global.volume_sfx * volume_multiplier)}";
			audio_options[3] = $"Classic Music: {global.classic_music ? on : off}";
			
			// On Left/Right
			if (IotaGetInput("left_press") || IotaGetInput("right_press"))
			{
				switch (selected_option)
				{
					// Update Volume
					
					// Master
					case 0:
						var new_volume_master = (global.volume_master + (input_direction * volume_increment));
						if (new_volume_master >= min_volume && new_volume_master <= max_volume) global.volume_master = new_volume_master;
						set_audio_volume();
						break;
				
					// Music
					case 1:
						var new_volume_music = (global.volume_music + (input_direction * volume_increment));
						if (new_volume_music >= min_volume && new_volume_music <= max_volume) global.volume_music = new_volume_music;
						set_audio_volume();
						break;
				
					// SFX
					case 2:
						var new_volume_sfx = (global.volume_sfx + (input_direction * volume_increment));
						if (new_volume_sfx >= min_volume && new_volume_sfx <= max_volume) global.volume_sfx = new_volume_sfx;
						set_audio_volume();
						break;
				}
			}
			
			// On Confirm
			if (IotaGetInput("confirm"))
			{
				switch (selected_option)
				{
					// Classic Music
					case 3:
						global.classic_music = !global.classic_music;
						break;
					
					// Back
					case 4:
						change_menu(Menu.Options);
						save_options();
						break;
				
					default:
						break;
				}
			}
		}
		else if (current_menu == Menu.Controls)
		{
		}
	}
	
	// Select Option
	if (can_select) new_selected_option += (IotaGetInput("down_press") - IotaGetInput("up_press"));
	
	if (new_selected_option >= array_length(current_options)) new_selected_option = 0;
	if (new_selected_option < 0) new_selected_option = (array_length(current_options) - 1);
	
	selected_option = new_selected_option;
}

global.time.AddTickMethod(step);

// --- Functions ---

function print_error()
{
	show_debug_message("Error! Button could not be used.");
}

function change_menu(new_menu = Menu.Options)
{
	current_menu = new_menu;
	
	if (current_menu == Menu.Video)
	{
		menu_name = name_video;
		current_options = video_options;
	}
	else if (current_menu == Menu.Audio)
	{
		menu_name = name_audio;
		current_options = audio_options;
	}
	else if (current_menu == Menu.Controls)
	{
		menu_name = name_controls;
		current_options = controls_options;
	}
	else
	{
		menu_name = name_options;
		current_options = main_options;
	}
	
	// Reset Selection
	new_selected_option = 0;
	selected_option = 0;
}