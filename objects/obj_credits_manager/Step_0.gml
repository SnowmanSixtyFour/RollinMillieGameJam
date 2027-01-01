// Music
if (global.hd_music) play_music(mus_title_hd);
else play_music(mus_title);

// Move Credits
if (y_pos < end_value)
{
	end_credits();
}
else
{
	y_pos -= add_to_y;
}

// Skip Credits

if (keyboard_check_pressed(global.keybinds.confirm))
{
	end_credits();
}

if (global.mobile)
{
	if (mouse_check_button_pressed(mb_left)) end_credits();
}