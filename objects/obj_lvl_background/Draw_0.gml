if (parallax_bg != noone) draw_sprite_tiled(parallax_bg, image_index, (cam_x / 2), cam_y - 10);

var scrolling_bg_layer = (cam_x / 2) + -background_position;
draw_sprite_tiled(background_sprite, image_index,  scrolling_bg_layer, background_position);

depth = background_depth;