// Music
if (global.has_rank)
{
	stop_music(mus_title);
	stop_music(mus_title_hd);
	
	if (global.hd_music) play_music(mus_level_hd);
	else play_music(mus_level);
}

// Hide Collision Tilemap
layer_get_visible(collision_tilemap)
{
	layer_set_visible(collision_tilemap, false);
}

// Increment Timer
level_time++;

// Exit Level
if (keyboard_check_pressed(global.keybinds.cancel))
{
	exit_level();
}