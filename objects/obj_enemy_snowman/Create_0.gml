// Set Variables

snowball_start_x = 0;
snowball_depth = 0;

// Timer Events
timer = 0; // DO NOT CHANGE!

throw_timer = 0;
delay_max = 10;

throw_snowballs = false;

time_until_throw_snowball = 120;

if (global.hard_mode)
{
	amount_to_throw = 3;
	time_until_throw_snowball = 100;
}

radius = 80; // Radius to see player
spacing = 20; // Width for player to be considered "in front" of snowman

debug_radius_colour = c_red;

// Functions

function create_snowball()
{
	new_snowball = instance_create_depth(x + snowball_start_x, (y - 10), (depth + snowball_depth), obj_snowball);
	audio_play_sound(sfx_throw_snowball, 1, false);
	new_snowball.traject(player.x, player.y);
}

function set_sprite(sprite_name, anim_speed = 60)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}

function is_in_radius(object)
{
	var in_x_radius = false;
	var in_y_radius = false;
	
	if (object.x >= (x - radius) and object.x <= (x + radius))
	{
		in_x_radius = true;
	}
	
	if (object.y >= (y - radius) and object.y <= (y + radius))
	{
		in_y_radius = true;
	}
	
	if (in_x_radius and in_y_radius) return true;
	else return false;
}