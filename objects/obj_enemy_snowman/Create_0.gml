// Set Variables

snowball_start_x = 0;
snowball_depth = 0;

// Timer Events
timer = 0; // DO NOT CHANGE!
time_until_throw_snowball = 120;

radius = 80; // Radius to see player
spacing = 20; // Width for player to be considered "in front" of snowman

debug_radius_colour = c_red;

// Functions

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