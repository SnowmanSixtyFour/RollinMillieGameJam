if (draw)
{
	if (colour != noone) draw_rectangle_colour(0, 0, room_width, room_height, colour, colour, colour, colour, false);
	
	draw_sprite_tiled(background, image_index, new_bg_x + x_offset, new_bg_y + y_offset);
}

depth = background_depth;