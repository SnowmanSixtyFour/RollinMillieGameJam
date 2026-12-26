depth = foreground_depth;

var scrolling_fg_layer = (cam_x / 3) + -foreground_position;
draw_sprite_tiled(foreground_sprite, image_index, scrolling_fg_layer, foreground_position);