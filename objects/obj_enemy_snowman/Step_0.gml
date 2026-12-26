// Get player
player = obj_player;

// Throw snowballs
if (is_in_radius(player)) timer++;
else timer = 0;

if (timer >= time_until_throw_snowball)
{
	// Reset timer
	timer = 0;
	
	// If player is in snowman's radius
	if (is_in_radius(player))
	{
		// Throw snowball at player
		new_snowball = instance_create_depth(x + snowball_start_x, (y - 10), (depth + snowball_depth), obj_snowball);
		
		audio_play_sound(sfx_throw_snowball, 1, false);
		
		new_snowball.traject(player.x, player.y);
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