// BG

draw_rectangle_colour(
	0,
	0,
	global.virtual.width,
	global.virtual.height,
	bg_colour,
	bg_colour,
	bg_colour,
	bg_colour,
	false
);

draw_sprite_tiled(spr_options_background, image_index, bg_position, bg_position);

// Text

draw_set_halign(fa_center);
draw_text((global.virtual.width / 2), text_padding, "Options");
draw_set_halign(fa_left);

// Options

draw_text(options_pos, options_pos, ("Fullscreen: " + string(global.fullscreen ? enabled : disabled)));
draw_text(options_pos, options_pos + option_padding, "Show FPS: " + string(global.show_fps ? enabled : disabled));
draw_text_colour(options_pos, options_pos + (option_padding * 2), "HD Music: " + string(global.hd_music ? enabled : disabled),
				hd_music_colour, hd_music_colour, hd_music_colour, hd_music_colour, true);
draw_text_colour(options_pos, options_pos + (option_padding * 3), "Hard Mode: " + string(global.hard_mode ? enabled : disabled),
				hard_mode_colour, hard_mode_colour, hard_mode_colour, hard_mode_colour, true);
draw_text(options_pos, options_pos + (option_padding * 4), "Back");

draw_text(selection_padding, (options_pos + (option_padding * selected_button + 1)), "-");
draw_set_halign(fa_right);
draw_text((global.virtual.width - selection_padding), (options_pos + (option_padding * selected_button + 1)), "-");
draw_set_halign(fa_left);