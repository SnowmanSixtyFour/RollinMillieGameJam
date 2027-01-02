// Load Settings
load_options();
load_file(); // Make sure rank is valid for HD Music

// BG

bg_colour = #5501AB;

// BG

bg_position = 0;
bg_move_speed = 0.25;

// Text

text_padding = 4;

enabled = "ON";
disabled = "OFF";

// Options

selected_button = 0;
max_buttons = 4;

selection_padding = 12;

options_pos = 32;
option_padding = 16;

gray = #ABABAB;
new_red = #FF5555;

if (global.best_rank == "S" or global.best_rank == "A") hd_music_colour = c_white;
else hd_music_colour = gray;

// Functions

function leave_options()
{
	// Save to File
	save_options();
	
	// Go to Title
	room_goto(rm_title);
}