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
"Level Editor",
"Back"
];

selected_option = 0;
new_selected_option = 0;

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
		go_to_title();
	}
	
	// On Confirm
	if (IotaGetInput("confirm"))
	{
		switch (selected_option)
		{
			case 0:
				room_goto(rm_lvl_winter);
				break;
			
			case 1:
				room_goto(rm_level_editor);
				break;
			
			case 2:
				go_to_title();
				break;
			
			// Could not find an option
			default:
				show_debug_message("Error! Button could not be used.");
				break;
		}
	}
}

global.time.AddTickMethod(step);

// Functions

function go_to_title()
{
	room_goto(rm_title);
}