// Hide Collision Tilemap
layer_get_visible(collision_tilemap)
{
	layer_set_visible(collision_tilemap, false);
}

// Increment Timer
level_time++;

// Exit Level
if (!global.mobile)
{
	if (keyboard_check_pressed(global.keybinds.cancel))
	{
		exit_level();
	}
}