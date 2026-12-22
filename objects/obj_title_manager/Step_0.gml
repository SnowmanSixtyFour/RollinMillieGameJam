// Move BG
background_position += background_move_speed;

// Rotate Circle
circle_rotation += circle_rotation_speed;

// Press Start Timer
press_start_timer++;

if (press_start_timer >= press_start_countdown)
{
	press_start_visible = false;
}

if (press_start_timer >= (press_start_countdown * 2))
{
	press_start_timer = 0;
	
	press_start_visible = true;
}

// Go to Level
if (keyboard_check_pressed(global.keybinds.confirm))
{
	room_goto(rm_lvl_winter);
}