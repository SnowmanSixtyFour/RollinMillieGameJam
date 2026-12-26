spacing = 20; // Width for player to be considered "in front" of snowman

function set_sprite(sprite_name, anim_speed = 60)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}