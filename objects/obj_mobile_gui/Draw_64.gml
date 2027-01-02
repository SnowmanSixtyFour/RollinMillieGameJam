if (global.in_level)
{
	// Joystick
	draw_sprite(spr_joystick_bottom, image_index, joy_x, joy_y);
	draw_sprite(spr_joystick_top, image_index, joy_x + stick_x * joy_radius, joy_y + stick_y * joy_radius);
	
	// Run Button
	if (!running) draw_sprite(spr_run_button, image_index, run_x, run_y);
	else draw_sprite(spr_run_button_pressed, image_index, run_x, run_y);
}