// Set Variables

move_speed = 1;
anim_speed = 10;

// tilemap = layer_tilemap_get_id("Tiles_Col");

// Functions

function set_sprite(sprite_name)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}