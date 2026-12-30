// Kill Previous Audio
audio_stop_all();

step = function()
{
	// Play Level Song
	play_music(song);
}

global.time.AddTickMethod(step);