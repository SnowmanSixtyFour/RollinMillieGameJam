// Visuals
draw_sprite_ext(spr_bg_title_circle, image_index, 87, (new_logo_y + 10), 1, 1, circle_rotation, c_white, 1);
draw_sprite(spr_logo, image_index, 52, new_logo_y);

if (press_start_visible)
{
	draw_set_halign(fa_center);
	draw_text((global.virtual.width / 2), start_y, start_string);
	draw_set_halign(fa_left);
}

draw_text(1, new_credits_y, "Music by River347\nSnowman64 2026-2027");
draw_set_halign(fa_right);
draw_text((global.virtual.width - 1), new_version_y, string(global.version));
draw_set_halign(fa_left);

// Transition
if (move_transition)
{
	draw_sprite(spr_transition_spikes, image_index, new_transition_x, 0);
	depth = trans_depth;
}