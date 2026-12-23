// Player
draw_sprite_ext(sprite_index, image_index, x, y, x_scale, 1, 0, c_white, 1);

// Floating Present
if (grabbed_present)
{
	draw_sprite(spr_item_present, image_index, x, y + present_y);
}