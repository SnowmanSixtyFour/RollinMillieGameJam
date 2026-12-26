// Get player
player = obj_player;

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
	}
	else if (player.y <= y + (spacing / 2))
	{
		set_sprite(spr_snowman_left);
	}
	else
	{
		set_sprite(spr_snowman_downleft)
	}
}
else if (player.x >= x + (spacing / 2)) // Right
{
	if (player.y < y)
	{
		set_sprite(spr_snowman_upright);
	}
	else if (player.y <= y + (spacing / 2))
	{
		set_sprite(spr_snowman_right);
	}
	else
	{
		set_sprite(spr_snowman_downright);
	}
}
else
{
	if (player.y < y)
	{
		set_sprite(spr_snowman_up);
	}
	else
	{
		set_sprite(spr_snowman_down);
	}
}