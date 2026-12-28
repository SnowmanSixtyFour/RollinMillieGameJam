// Speed
anim_speed = 12;

sprite_set_speed(spr_watermark_fade_in, anim_speed, spritespeed_framespersecond);
sprite_set_speed(spr_watermark, anim_speed, spritespeed_framespersecond);
sprite_set_speed(spr_watermark_fade_out, anim_speed, spritespeed_framespersecond);

// Timer
timer = 0;

// Timer Event Times
time_until_appears = 20;
time_until_fadeout = 170;
extra_time_until_leave = 40;

// Timer Event Flags
appeared = false;
cant_appear_again = false;

sfx_hasnt_played = true;

fade_out = false;
fade_out_complete = false;

// Kill all previous sound
audio_stop_all();

// Watermark Properties
x = 47;
y = 56;

// Step
step = function()
{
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
			sprite_index = spr_watermark_fade_in;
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
	if (global.mobile) if (mouse_check_button_pressed(mb_left)) end_watermark();
}

global.time.AddTickMethod(step);

// Functions

function end_watermark()
{
	audio_stop_all();
	room_goto(rm_title);
}