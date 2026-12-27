/*
Rollin' Millie

Created by Snowman64
Music by River347

Made for Week Week Jam #3
https://itch.io/jam/week-week-jam-3

Assets Used
Key Value to String - u/thatsmytrunks

Code is licensed under the GNU GPL v3.0.
All non-code assets (such as art and music)
are owned by their respective creators.
*/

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
	pixel_smoothing: false,
	show_fps: false,
	retro_music: false,
};

global.keybinds =
{
	up: vk_up,
	down: vk_down,
	left: vk_left,
	right: vk_right,
	confirm: vk_enter,
	cancel: vk_escape,
	jump: ord("Z"),
	run: ord("X"),
};

global.virtual =
{
	width: 256,
	height: 144,
};

// Game Properties
global.version = "0.1.0";
global.debug = false;

// Load Data
load_options();
load_file();

// Set Window Properties
window_set_size(global.width, global.height);
window_center();

set_screen();

// Load Assets
var alphabet = " 0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!;%:?*()_+-=.,/|'@#$^&{}[]";
global.fnt_press_start = font_add_sprite_ext(spr_font_press_start, alphabet, true, 0);
global.fnt_vcr_osd_mono = font_add_sprite_ext(spr_font_vcr_osd_mono, alphabet, true, 0);
draw_set_font(global.fnt_press_start);

// Go to Watermark
room_goto(rm_watermark);