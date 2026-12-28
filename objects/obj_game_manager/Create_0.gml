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
	show_fps: false,
	hd_music: false,
	
	// Save File
	beat_tutorial: false,
	best_rank: "",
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

// Set Global Variables

// Game Properties
global.version = "0.1.1";
global.debug = false;

global.mobile = false;
global.html = false;
switch (os_type)
{
    case os_android: global.mobile = true; break;
    case os_browser: global.html = true; break;
}

// Flags for events
global.in_level = false;
global.hd_music_toggled = false;
global.hard_mode = false;

// Game values
global.score = 0;

global.present_score = 100;
global.coin_score = 5;
global.snowball_score_subtraction = 10;

global.max_stamina = 100;
global.max_score = 9999;

// Game data
restart_game();

// Load Data
load_options();
load_file();

// Set Window Properties
window_set_size(global.width, global.height);
window_center();

// Load Assets
var alphabet = " 0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!;%:?*()_+-=.,/|'@#$^&{}[]";
global.fnt_press_start = font_add_sprite_ext(spr_font_press_start, alphabet, true, 0);
global.fnt_vcr_osd_mono = font_add_sprite_ext(spr_font_vcr_osd_mono, alphabet, true, 0);
draw_set_font(global.fnt_press_start);

surface_resize(application_surface, global.virtual.width, global.virtual.height);

if (global.html) display_set_gui_size(global.virtual.width, global.virtual.height);

// Go to Watermark
room_goto(rm_watermark);