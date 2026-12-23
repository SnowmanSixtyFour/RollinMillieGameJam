// Set Variables

move_speed = 1;
anim_speed = 10;

present_y = -20;

// Sprite Variables
x_scale = 1;

// Camera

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

// Animations

grabbed_present = false;

grabbed_present_timer = 0;
grabbed_present_max_time = 50; // How long to hold up present

// Room Properties
view_visible[player_viewport] = true;

view_camera[player_viewport] = player_camera;

view_enabled = true;

collision_tilemap = layer_tilemap_get_id("Tiles_Col");

// Functions

function set_sprite(sprite_name)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}