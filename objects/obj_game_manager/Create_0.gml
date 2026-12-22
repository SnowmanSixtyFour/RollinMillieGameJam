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
	show_fps: true,
	pixel_smoothing: true,
};


// Load Data
load_options();
load_file();

// Set Window Properties
window_set_size(global.width, global.height);
window_center();

if (global.pixel_smoothing) surface_resize(application_surface, 768, 432);
else surface_resize(application_surface, 256, 144);

// Load Assets
fnt_press_start = font_add_sprite_ext(spr_font_press_start, " 0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!;%:?*()_+-=.,/|'@#$^&{}[]", true, 0);
draw_set_font(fnt_press_start);

// Set Variables
text_padding = 4;

// Go to Title
room_goto(rm_title);