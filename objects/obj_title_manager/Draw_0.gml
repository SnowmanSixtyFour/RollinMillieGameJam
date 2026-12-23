// BG

draw_sprite_tiled(spr_title_background, image_index, -background_position, background_position);

draw_sprite_ext(spr_title_circle, image_index, 87, 22, 1, 1, circle_rotation, c_white, 1);

// HUD

draw_sprite(spr_logo, image_index, 52, 12);

draw_text(global.default_padding, bottom_of_screen, string(global.version));

draw_set_halign(fa_right);
draw_text(global.virtual.width - 1, bottom_of_screen - 15, "SNOWMAN64 2026\nMusic by RIVER347");
draw_set_halign(fa_left);

if (press_start_visible)
{
	draw_set_halign(fa_center);
	draw_text((global.virtual.width / 2), 86, ("Press " + key_to_string(global.keybinds.confirm) + " to Start!"));
	draw_set_halign(fa_left);
}