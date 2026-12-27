// Timer
timer++;

// Trigger Timer Events
if (timer >= time_until_appears) appeared = true;
if (timer >= time_until_fadeout) fade_out = true;

// On Timer Events
if (appeared)
{
	if (!cant_appear_again)
	{
		set_sprite(spr_jam_watermark_fade_in);
	}
	cant_appear_again = true;
}

if (fade_out_complete)
{
	if (timer >= time_until_fadeout + extra_time_until_leave)
	{
		end_watermark();
	}
}

// Skip Watermark
if (keyboard_check_pressed(global.keybinds.confirm)) end_watermark();

if (global.mobile)
{
	if (mouse_check_button_pressed(mb_left)) end_watermark();
}