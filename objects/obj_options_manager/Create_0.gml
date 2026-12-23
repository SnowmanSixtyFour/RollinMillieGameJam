// BG

bg_colour = #5501AB;

bg_position = 0;
bg_move_speed = 0.05;

// Text

text_padding = 4;

enabled = "ON";
disabled = "OFF";

// Options

selected_button = 0;
max_buttons = 3;

selection_padding = 10;

options_pos = 32;
option_padding = 16;

// Functions

function leave_options()
{
	// Save to File
	save_options();
	
	// Go to Title
	room_goto(rm_title);
}