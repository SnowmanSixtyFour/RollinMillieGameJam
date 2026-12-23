// HD Music Toggle
if (global.hd_music_toggled)
{
	// Switch to HD
	if (global.hd_music)
	{
		if (audio_is_playing(mus_title))
		{
			audio_stop_sound(mus_title);
			play_music(mus_title_hd);
		}
	}
	
	// Switch to Default
	else
	{
		if (audio_is_playing(mus_title_hd))
		{
			audio_stop_sound(mus_title_hd);
			play_music(mus_title);
		}
	}
	
	// End Toggle
	global.hd_music_toggled = false;
}