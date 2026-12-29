// Visuals
draw_sprite_ext(spr_bg_title_circle, image_index, 87, 22, 1, 1, circle_rotation, c_white, 1);

draw_sprite(spr_logo, image_index, 52, 12);

if (press_start_visible)
{
	draw_set_halign(fa_center);
	draw_text((global.virtual.width / 2), 96, start_string);
	draw_set_halign(fa_left);
}

// Transition
if (move_transition)
{
	draw_sprite(spr_transition_spikes, image_index, transition_x, 0);
	depth = trans_depth;
}