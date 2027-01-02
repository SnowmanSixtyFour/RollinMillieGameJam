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

draw_text(options_pos, options_pos, "Show FPS: " + string(global.show_fps ? enabled : disabled));
draw_text_colour(options_pos, options_pos + option_padding, "HD Music: " + string(global.hd_music ? enabled : disabled),
				hd_music_colour, hd_music_colour, hd_music_colour, hd_music_colour, 1);
draw_text_colour(options_pos, options_pos + (option_padding * 2), "Hard Mode: " + string(global.hard_mode ? enabled : disabled),
				new_red, new_red, new_red, new_red, 1);
draw_text(options_pos, options_pos + (option_padding * 3), "Back");

draw_text(selection_padding, (options_pos + (option_padding * selected_button + 1)), "-");
draw_set_halign(fa_right);
draw_text((global.virtual.width - selection_padding), (options_pos + (option_padding * selected_button + 1)), "-");
draw_set_halign(fa_left);

// Notice

draw_text_colour(12, 100, $"Note: On browser, going\nback or exiting a level\nis {key_to_string(global.keybinds.cancel)}!",
				gray, gray, gray, gray, 0.75);