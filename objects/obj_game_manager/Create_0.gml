/// @desc Initialize Game

/*
Rollin' Millie

Created by Snowman64
Music by River347

Originally developed from Dec. 21 - 27, 2026
For Week Week Jam #3, came in 1st place scoring 49/50 points

0.2.0 developed from Dec. 27, 2026 onwards

Code is licensed under the GNU GPL v3.0.

All non-code assets (such as art and music)
are owned by their respective creators.

Additional assets are licensed under public
domain, or the MIT license.
*/

// Game Properties
global.version = "0.2.0";
global.mobile = (os_type == os_android or os_type == os_ios);

// Platform
global.gamejolt_release = false;
global.steam_release = false;

// Debug
global.debug = false;

// Set Groups

global.file =
{
	options: "options.json",
	save: "save.json"
};

global.preset =
{
	// Video
	width: 768,
	height: 432,
	fullscreen: false,
	framerate: 60,
	show_fps: false,
	
	// Audio
	volume_master: 1.0,
	volume_music: 1.0,
	volume_sfx: 1.0,
	classic_music: false,
};

global.keybinds =
{
	up: vk_up,
	down: vk_down,
	left: vk_left,
	right: vk_right,
	confirm: vk_enter,
	cancel: vk_escape,
	debug: vk_f3,
	jump: ord("Z"),
	run: ord("X"),
};

global.virtual =
{
	width: 256,
	height: 144,
};

// Set Default Values
global.show_fps = false;

// Load Data (PC, stored in AppData/Roaming)
if (!global.mobile)
{
	load_options();
	load_file();
}

// Load Data (Mobile)
else
{
	// Controls
	global.keybinds.confirm = mb_left;
	
	// Load Files
	load_options_mobile();
	load_file_mobile();
}

// Level Data
global.level_display_name = "Test Level";
global.level_name = "test";

// Load Audio Groups
audio_group_load(ag_music);
audio_group_load(ag_sfx);

// Set Framerate
global.time = new IotaClock();
global.time.SetUpdateFrequency(60);

// Set Input
global.time.DefineInputMomentary("up", false);
global.time.DefineInputMomentary("down", false);
global.time.DefineInputMomentary("left", false);
global.time.DefineInputMomentary("right", false);

global.time.DefineInputMomentary("up_press", false);
global.time.DefineInputMomentary("down_press", false);
global.time.DefineInputMomentary("left_press", false);
global.time.DefineInputMomentary("right_press", false);

global.time.DefineInputMomentary("confirm", false);
global.time.DefineInputMomentary("cancel", false);

global.time.DefineInputMomentary("jump", false);
global.time.DefineInputMomentary("run", false);

// Load Assets
var alphabet = " 0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!;%:?*()_+-=.,/|'@#$^&{}[]";
global.fnt_press_start = font_add_sprite_ext(spr_font_press_start, alphabet, true, 0);
global.fnt_vcr_osd_mono = font_add_sprite_ext(spr_font_vcr_osd_mono, alphabet, true, 0);
draw_set_font(global.fnt_press_start);

// End Initialization
room_goto(rm_watermark);