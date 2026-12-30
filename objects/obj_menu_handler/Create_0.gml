/// @desc Initialize Main Menu

// Transition
transition_y = -12;
trans_move_speed = 6;

// Variables
width = 128;
height = 96;

text_padding = 8;
text_spacing = 16;

options = [
	"Start Game",
	"Options",
	"Credits",
	"Level Editor",
	"Back",
];

selected_option = 0;
new_selected_option = 0; // Hold selection before applying

// Position
x = ((global.virtual.width / 2) - (width / 2)); // Center
y = 20;

// Set Window
sprite_index = spr_menu_window;

// Interpolate
global.time.VariableInterpolate("transition_y", "new_transition_y");
global.time.VariableInterpolate("x", "new_x");
global.time.VariableInterpolate("y", "new_y");
global.time.VariableInterpolate("width", "new_width");
global.time.VariableInterpolate("height", "new_height");

// Step
step = function()
{
	// --- Background ---
	
	// Music
	play_music(mus_title);
	
	// Move Transition
	if (transition_y <= global.virtual.height) transition_y += trans_move_speed;
	
	// --- Input ---
	
	// Select Option
	new_selected_option += (IotaGetInput("down_press") - IotaGetInput("up_press"));
	
	if (new_selected_option >= array_length(options)) new_selected_option = 0;
	if (new_selected_option < 0) new_selected_option = (array_length(options) - 1);
	
	selected_option = new_selected_option;
	
	// Go Back to Title
	if (IotaGetInput("cancel"))
	{
		room_goto(rm_title);
	}
	
	// On Confirm
	if (IotaGetInput("confirm"))
	{
		switch (selected_option)
		{
			// Start Game
			case 0:
				room_goto(rm_lvl_winter);
				break;
			
			// Options
			case 1:
				room_goto(rm_options);
				break;
			
			// Credits
			case 2:
				room_goto(rm_credits);
				break;
			
			// Level Editor
			case 3:
				room_goto(rm_level_editor);
				break;
			
			// Back
			case 4:
				room_goto(rm_title);
				break;
			
			// Could not find an option
			default:
				print_error();
				break;
		}
	}
}

global.time.AddTickMethod(step);

// Functions

function print_error()
{
	show_debug_message("Error! Button could not be used.");
}