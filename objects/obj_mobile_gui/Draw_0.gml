if (global.in_level)
{
	draw_sprite(spr_joystick_bottom, image_index, joy_x, joy_y);
	
	if (using) draw_sprite(spr_joystick_top, image_index, joy_x + move_x, joy_y + move_y);
	else draw_sprite(spr_joystick_top, image_index, joy_x, joy_y);
	
	if (!obj_player.running) draw_sprite(spr_run_button, image_index, run_x, run_y);
	else draw_sprite(spr_run_button_pressed, image_index, run_x, run_y);
}