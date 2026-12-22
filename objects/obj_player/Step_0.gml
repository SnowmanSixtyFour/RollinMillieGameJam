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
		if (horizontal_movement != 0) set_sprite(spr_millie_walk_uphoriz);
		else set_sprite(spr_millie_walk_up);
	}
	
	// Down
	else if (vertical_movement > 0)
	{
		if (horizontal_movement != 0) set_sprite(spr_millie_walk_downhoriz);
		else set_sprite(spr_millie_walk_down);
	}
	
	// Horizontal
	else if (horizontal_movement != 0) set_sprite(spr_millie_walk_horiz);
	
	// Mirror Sprite
	if (horizontal_movement > 0) image_xscale = -1; // Right
	else image_xscale = 1; // Left or Vertical
}

else
{
	if (sprite_index == spr_millie_walk_up) set_sprite(spr_millie_up);
	else if (sprite_index == spr_millie_walk_uphoriz) set_sprite(spr_millie_uphoriz);
	else if (sprite_index == spr_millie_walk_horiz) set_sprite(spr_millie_horiz);
	else if (sprite_index == spr_millie_walk_downhoriz) set_sprite(spr_millie_downhoriz);
	else if (sprite_index == spr_millie_walk_down) set_sprite(spr_millie_down); 
}