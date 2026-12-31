function play_music(song, priority = 1, loop = true)
{
	if (audio_exists(song))
	{
		try
		{
			if (!audio_is_playing(song)) audio_play_sound(song, priority, loop);
		}
		catch (e)
		{
		}
	}
}

function play_sfx(sfx, amount_of_times = 1, stack = false)
{
	if (audio_exists(sfx))
	{
		try
		{
			for (var i = 0; i < amount_of_times; i += 1)
			{
				if (stack)
				{
					audio_play_sound(sfx, 1, false);
				}
				else
				{
					if (!audio_is_playing(sfx)) audio_play_sound(sfx, 1, false);
				}
			}
		}
		catch (e)
		{
		}
	}
}

function set_screen()
{
	// Window Size
	window_set_size(global.width, global.height);
	window_center();
	
	// Fullscreen
	window_set_fullscreen(global.fullscreen);
	
	// Framerate
	switch (global.framerate)
	{
		// Unlimited
	    case -1:
	        display_set_timing_method(tm_systemtiming);
	    break;
		
		// Capped
	    default:
	        display_set_timing_method(tm_sleep);
	        game_set_speed(global.framerate, gamespeed_fps);
	    break;
	}
}