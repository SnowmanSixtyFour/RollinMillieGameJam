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