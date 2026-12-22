// Set Variables

move_speed = 1;
anim_speed = 10;

player_viewport = 0;

player_camera = camera_create_view(
	0,
	0,
	global.virtual.width,
	global.virtual.height,
	0,
	noone
);

follow_player = true;

// Room Properties
view_visible[player_viewport] = true;

view_camera[player_viewport] = player_camera;

view_enabled = true;

// tilemap = layer_tilemap_get_id("Tiles_Col");

// Functions

function set_sprite(sprite_name)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}