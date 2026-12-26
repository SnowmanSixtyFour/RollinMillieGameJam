if (global.debug)
{
	// Radius
	draw_rectangle_colour(
		(x - radius),
		(y - radius),
		(x + radius),
		(y + radius),
		debug_radius_colour,
		debug_radius_colour,
		debug_radius_colour,
		debug_radius_colour,
		false
	);
}

draw_sprite(sprite_index, image_index, x, y);

if (global.debug)
{
	// Timer
	draw_text(x, y, string(timer));
}