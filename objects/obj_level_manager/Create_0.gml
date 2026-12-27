global.in_level = true;

// Get Collision Tilemap
collision_tilemap = layer_get_id("Tiles_Col");

// Level Timer
level_time = 0;

global.has_rank = has_ranks;

// Create GUI
instance_create_depth(0, 0, 0, obj_gui_level);

// Play Level Music
if (!global.hd_music)
{
	if (music != noone) audio_play_sound(music, 1, true);
}
else
{
	if (music_hd != noone) audio_play_sound(music_hd, 1, true);
}

// Functions

function exit_level()
{
	audio_stop_sound(mus_level);
	audio_stop_sound(mus_level_hd);
	
	room_goto(rm_title);
	
	restart_game();
}