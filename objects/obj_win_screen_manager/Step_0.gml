// Timer
win_screen_timer++;

// Timer Events
if (win_screen_timer >= time_until_done)
{
	end_win_screen();
}

// Skip Screen
if (keyboard_check_pressed(global.keybinds.confirm))
{
	end_win_screen();
}

if (global.mobile)
{
	if (mouse_check_button_pressed(mb_left)) end_win_screen();
}

// Move Text
text_x = lerp(text_x, text_target_x, text_speed);
text_y = lerp(text_y, text_target_y, text_speed);