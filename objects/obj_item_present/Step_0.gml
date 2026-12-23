if (place_meeting(x, y, obj_player))
{
	audio_play_sound(sfx_grab_present, 1, false);
	
	instance_destroy();
}