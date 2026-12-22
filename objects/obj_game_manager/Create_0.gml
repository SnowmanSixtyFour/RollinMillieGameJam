// Set Groups

global.file =
{
	options: "options.json",
	save: "save.json"
};

global.preset =
{
	// Options
	width: 768,
	height: 432,
	show_fps: false,
};

global.keybinds =
{
	up: vk_up,
	down: vk_down,
	left: vk_left,
	right: vk_right,
	
	up_alt: "W",
	down_alt: "S",
	left_alt: "A",
	right_alt: "D",
};

global.virtual =
{
	width: 256,
	height: 144,
};

// Set Global Variables

// Game Properties
global.version = "0.1.0";
global.debug = true;

// Visuals
global.font_height = 11;

// Load Data

load_options();
load_file();

// Set Window Properties
window_set_size(global.width, global.height);
window_center();

// Load Assets
fnt_press_start = font_add_sprite_ext(spr_font_press_start, " 0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!;%:?*()_+-=.,/|'@#$^&{}[]", true, 0);
draw_set_font(fnt_press_start);

surface_resize(application_surface, global.virtual.width, global.virtual.height);

// Set Variables
global.default_padding = 1;

// Go to Watermark
room_goto(rm_watermark);