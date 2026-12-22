// Fade Out
if (sprite_index == spr_jam_watermark_fade_out)
{
	fade_out_complete = true;
	visible = false;
}

// Fade In
if (sprite_index == spr_jam_watermark_fade_in)
{
	set_sprite(spr_jam_watermark);
	
	if (sfx_hasnt_played)
	{
		audio_play_sound(sfx_watermark, 1, false);
		
		sfx_hasnt_played = false;
	}
}

// Idle
if (sprite_index == spr_jam_watermark)
{
	if (fade_out)
	{
		set_sprite(spr_jam_watermark_fade_out);
	}
}