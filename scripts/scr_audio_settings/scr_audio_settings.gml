function set_audio_volume()
{
	// Set Volume
	
	// Master
	audio_master_gain(global.volume_master);
	
	// Music
	audio_group_set_gain(ag_music, global.volume_music);
	
	// SFX
	audio_group_set_gain(ag_sfx, global.volume_sfx);
}