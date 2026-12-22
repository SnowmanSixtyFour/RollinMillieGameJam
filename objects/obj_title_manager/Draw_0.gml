// BG

draw_sprite_tiled(spr_title_background, image_index, -background_position, background_position);

draw_sprite_ext(spr_title_circle, image_index, 87, 22, 1, 1, circle_rotation, c_white, 1);

// HUD

draw_sprite(spr_logo, image_index, 52, 12);

draw_text(global.default_padding, bottom_of_screen, string(global.version));
draw_text(131, bottom_of_screen, "SNOWMAN64 2026");

if (press_start_visible) draw_text(44, 86, "Press ENTER to Start!");