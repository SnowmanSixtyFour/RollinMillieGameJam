// Get player
player = obj_player;

// Throw snowballs
if (is_in_radius(player))
{
	if (!throw_snowballs)
	{
		timer++;
	}
	throw_timer++;
}
else
{
	timer = 0;
	throw_timer = 0;
	throw_snowballs = false;
}

if (timer >= time_until_throw_snowball)
{
	// If player is in snowman's radius
	if (is_in_radius(player))
	{
		throw_snowballs = true;
	}
	
	// Reset timers
	timer = 0;
}

// Throw snowball at player
if (throw_snowballs)
{
	if (global.hard_mode)
	{
		if (throw_timer >= delay_max)
		{
			throw_timer = false;
			
			create_snowball();
		}
	}
	else
	{
		throw_snowballs = false;
		
		create_snowball();
	}
}

// Draw over/under player
if (y >= player.y)
{
	depth = player.depth - 1;
}
else
{
	depth = player.depth + 1;
}

// Stare at player
if (player.x <= x - (spacing / 2)) // Left
{
	if (player.y < y)
	{
		set_sprite(spr_snowman_upleft);
		
		snowball_start_x = -6;
		snowball_depth = -1;
	}
	else if (player.y <= y + (spacing / 2))
	{
		set_sprite(spr_snowman_left);
		
		snowball_start_x = 0;
		snowball_depth = -1;
	}
	else
	{
		set_sprite(spr_snowman_downleft)
		
		snowball_start_x = 6;
		snowball_depth = -1;
	}
}
else if (player.x >= x + (spacing / 2)) // Right
{
	if (player.y < y)
	{
		set_sprite(spr_snowman_upright);
		
		snowball_start_x = -6;
		snowball_depth = 1;
	}
	else if (player.y <= y + (spacing / 2))
	{
		set_sprite(spr_snowman_right);
		
		snowball_start_x = 0;
		snowball_depth = 1;
	}
	else
	{
		set_sprite(spr_snowman_downright);
		
		snowball_start_x = 8;
		snowball_depth = -1;
	}
}
else
{
	if (player.y < y)
	{
		set_sprite(spr_snowman_up);
		
		snowball_start_x = -10;
		snowball_depth = 1;
	}
	else
	{
		set_sprite(spr_snowman_down);
		
		snowball_start_x = 10;
		snowball_depth = -1;
	}
}