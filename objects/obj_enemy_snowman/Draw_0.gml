if (global.debug)
{
	// Radius
	draw_sprite(spr_snowman_radius, image_index, x - radius, y - radius);
}

draw_sprite(sprite_index, image_index, x, y);

if (global.debug)
{
	// Timer
	draw_text(x, y, string(timer));
}