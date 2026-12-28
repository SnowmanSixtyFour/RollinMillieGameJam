// BG

draw_sprite_tiled(spr_title_background, image_index, -background_position, background_position);

draw_sprite_ext(spr_title_circle, image_index, 87, 22, 1, 1, circle_rotation, c_white, 1);

// HUD

draw_sprite(spr_logo, image_index, 52, 12);

if (!selecting)
{
	draw_text(1, bottom_of_screen, string(global.version));
	
	draw_set_halign(fa_right);
	draw_text(global.virtual.width - 1, bottom_of_screen - 15, "SNOWMAN64 2026\nMusic by RIVER347");
	draw_set_halign(fa_left);
}

// Text

if (!selecting)
{
	// Press Start
	if (press_start_visible)
	{
		draw_set_halign(fa_center);
		draw_text((global.virtual.width / 2), below_logo, start_string);
		draw_set_halign(fa_left);
	}
	
	if (global.mobile)
	{
		if (best_rank_valid()) draw_text(1, bottom_of_screen - 15, $"Best Rank: {global.best_rank}");
	}
}
else
{
	// Options
	draw_set_halign(fa_center);
	draw_text_colour((global.virtual.width / 2), options_pos, "Play Winter Demo",
		level_button_colour, level_button_colour, level_button_colour, level_button_colour, true);
	draw_text((global.virtual.width / 2), options_pos + padding, "Tutorial");
	draw_text((global.virtual.width / 2), options_pos + (padding * 2), "Options");
	draw_text((global.virtual.width / 2), options_pos + (padding * 3), "Quit");
	
	draw_set_halign(fa_left);
	if (best_rank_valid()) draw_text((global.virtual.width - 32), options_pos, $"[{global.best_rank}]");
	
	// Selection
	draw_text(selection_padding, (options_pos + (padding * selected_button + 1)), "-");
	draw_set_halign(fa_right);
	draw_text((global.virtual.width - selection_padding), (options_pos + (padding * selected_button + 1)), "-");
	draw_set_halign(fa_left);
}