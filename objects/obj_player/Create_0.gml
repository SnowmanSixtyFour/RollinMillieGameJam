// --- Variables ---

// Customization
skin = "classic";

// Movement
horiz_move = 0;
vert_move = 0;

move_speed = 1;
on_ground = true;
running = false;

collisions = all;

// Animation
idle_up = get_sprite(global.sprites.idle_up, skin);
idle_down = get_sprite(global.sprites.idle_down, skin);
idle_horiz = get_sprite(global.sprites.idle_horiz, skin);
idle_uphoriz = get_sprite(global.sprites.idle_uphoriz, skin);
idle_downhoriz = get_sprite(global.sprites.idle_downhoriz, skin);

walk_up = get_sprite(global.sprites.walk_up, skin);
walk_down = get_sprite(global.sprites.walk_down, skin);
walk_horiz = get_sprite(global.sprites.walk_horiz, skin);
walk_uphoriz = get_sprite(global.sprites.walk_uphoriz, skin);
walk_downhoriz = get_sprite(global.sprites.walk_downhoriz, skin);

run_up = get_sprite(global.sprites.run_up, skin);
run_down = get_sprite(global.sprites.run_down, skin);
run_horiz = get_sprite(global.sprites.run_horiz, skin);
run_uphoriz = get_sprite(global.sprites.run_uphoriz, skin);
run_downhoriz = get_sprite(global.sprites.run_downhoriz, skin);

collect = get_sprite(global.sprites.collect, skin);

x_scale = 1;

depth = 0;

// --- Step ---

// Interpolate
global.time.VariableInterpolate("x", "player_x");
global.time.VariableInterpolate("y", "player_y");

// During Step
step = function()
{
	// Get Input
	horiz_move = IotaGetInput("right") - IotaGetInput("left");
	vert_move = IotaGetInput("down") - IotaGetInput("up");
	
	// Movement
	move_and_collide(
		horiz_move * move_speed,
		vert_move * move_speed,
		collisions,
		undefined,
		undefined,
		undefined,
		move_speed,
		move_speed
	);
	
	// Animate
	
	// Running Sprites
	if (running)
	{
		move_up = run_up;
		move_down = run_down;
		move_horiz = run_horiz;
		move_uphoriz = run_uphoriz;
		move_downhoriz = run_downhoriz;
	}
	// Walking Sprites
	else
	{
		move_up = walk_up;
		move_down = walk_down;
		move_horiz = walk_horiz;
		move_uphoriz = walk_uphoriz;
		move_downhoriz = walk_downhoriz;
	}
	
	if (on_ground)
	{
		if (horiz_move != 0 or vert_move != 0)
		{
			// Up
			if (vert_move < 0)
			{
				if (horiz_move != 0) sprite_index = move_uphoriz;
				else sprite_index = move_up;
			}
			
			// Down
			else if (vert_move > 0)
			{
				if (horiz_move != 0) sprite_index = move_downhoriz;
				else sprite_index = move_down;
			}
			
			// Horizontal
			else if (horiz_move != 0) sprite_index = move_horiz;
			
			// Flip Sprite
			if (horiz_move > 0) x_scale = -1;
			else x_scale = 1;
		}
	}
}

global.time.AddTickMethod(step);

// --- Functions ---

// Set Sprite
function get_sprite(sprite_name, skin_name = "")
{
	try
	{
		var has_skin = false;
		var new_skin = "";
		
		// Set skin
		if (skin_name != "")
		{
			has_skin = true;
			new_skin = "_" + skin_name;
		}
		
		// Look for sprite
		var sprite = asset_get_index(sprite_name);
		if (has_skin) sprite = asset_get_index(sprite_name + new_skin);
		
		// Sprite is valid
		if (sprite_exists(sprite))
		{
			return sprite;
		}
		
		// Sprite does not exist
		else
		{
			return spr_millie_unknown;
		}
	}
	
	// Invalid sprite
	catch (e)
	{
		return spr_millie_unknown;
	}
}