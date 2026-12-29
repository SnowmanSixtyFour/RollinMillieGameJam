draw_sprite(sprite_index, image_index, x, new_millie_y);

if (global.debug)
{
	draw_set_alpha(0.25);
	draw_rectangle_colour(nose_boop_x, nose_boop_y, nose_boop_width, nose_boop_height, c_red, c_red, c_red, c_red, false);
	
	draw_set_alpha(1);
}