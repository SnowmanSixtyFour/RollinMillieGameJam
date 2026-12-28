lava_speed = 9;
sprite_set_speed(spr_lavaball, lava_speed, gamespeed_fps);

timer = 0;
time_until_next_afterimage = 5;

default_speed = 2;

if (global.hard_mode)
{
	sprite_index = spr_lavaball;
}
else
{
	sprite_index = spr_snowball;
}

function traject(target_x, target_y, move_speed = default_speed)
{
	move_towards_point(target_x, target_y, move_speed)
}