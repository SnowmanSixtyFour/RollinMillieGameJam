// Stop Music
audio_stop_all();

// Variables
anim_speed = 12;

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

// Functions

function set_sprite(sprite_name)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}

function end_watermark()
{
	room_goto(rm_title);
}