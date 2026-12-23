// Move BG
background_position += background_move_speed;

// Rotate Circle
circle_rotation += circle_rotation_speed;

// Play Music
if (!global.hd_music) play_music(mus_title);
else play_music(mus_title_hd);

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
	audio_stop_sound(mus_title);
	audio_stop_sound(mus_title_hd);
	
	room_goto(rm_lvl_test);
}