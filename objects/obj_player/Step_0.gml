// Move Player

var horizontal_movement = keyboard_check(ord("D")) - keyboard_check(ord("A"));
var vertical_movement = keyboard_check(ord("S")) - keyboard_check(ord("W"));

// move_and_collide(horizontal_movement * move_speed, vertical_movement * move_speed, tilemap);
move_and_collide(horizontal_movement * move_speed, vertical_movement * move_speed, all);

// Animate Player

if (horizontal_movement != 0 or vertical_movement != 0)
{
	// Up
	if (vertical_movement < 0)
	{
		if (horizontal_movement != 0) sprite_index = spr_millie_walk_uphoriz
		else sprite_index = spr_millie_walk_up;
	}
	
	// Down
	else if (vertical_movement > 0)
	{
		if (horizontal_movement != 0) sprite_index = spr_millie_walk_downhoriz;
		else sprite_index = spr_millie_walk_down;
	}
	
	// Horizontal
	else if (horizontal_movement != 0) sprite_index = spr_millie_walk_horiz;
	
	// Mirror Sprite
	if (horizontal_movement > 0) image_xscale = -1;
	else image_xscale = 1;
}

else
{
	if (sprite_index == spr_millie_walk_up) sprite_index = spr_millie_up;
	if (sprite_index == spr_millie_walk_uphoriz) sprite_index = spr_millie_uphoriz;
	if (sprite_index == spr_millie_walk_horiz) sprite_index = spr_millie_horiz;
	if (sprite_index == spr_millie_walk_downhoriz) sprite_index = spr_millie_downhoriz;
	if (sprite_index == spr_millie_walk_down) sprite_index = spr_millie_down;
}