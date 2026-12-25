// Score
draw_set_halign(fa_center);
draw_text((global.virtual.width / 2), 2, display_score);

// Timer
draw_set_halign(fa_right);
draw_text((global.virtual.width - timer_padding), 2, display_timer);

// Present Counter
draw_sprite(collectable_sprite, image_index, present_x, present_y);
draw_sprite(spr_gui_x, image_index, present_x + 14, present_y);
draw_set_halign(fa_left);
draw_text(present_x + 30, present_y + 2, global.presents);

// Stamina Bar

// Outline
draw_rectangle_colour(
	bar_x - outline,
	bar_y - outline,
	bar_width + bar_x + outline,
	bar_y + bar_height + outline,
	bar_outline_colour,
	bar_outline_colour,
	bar_outline_colour,
	bar_outline_colour,
	false
);

// Inside
draw_rectangle_colour(
	bar_x,
	bar_y,
	bar_width + bar_x,
	bar_y + bar_height,
	bar_inner_colour,
	bar_inner_colour,
	bar_inner_colour,
	bar_inner_colour,
	false
);

draw_rectangle_colour(
	bar_x,
	bar_y,
	bar_x + new_width,
	bar_y + bar_height,
	bar_stamina_colour,
	bar_stamina_colour,
	bar_stamina_colour,
	bar_stamina_colour,
	false
);

// Debug
if (global.debug)
{
	draw_text(bar_x, bar_y, global.stamina);
}