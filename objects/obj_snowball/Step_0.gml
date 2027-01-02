// After Image
if (global.hard_mode)
{
	timer++;
	if (timer >= time_until_next_afterimage)
	{
		timer = 0;
	
		instance_create_depth(x, y, (depth + 1), obj_snowball_afterimage);
	}
}

// Disappear after hitting player
if (place_meeting(x, y, obj_player))
{
	audio_play_sound(sfx_place_present, 1, false);
	
	remove_from_score(global.snowball_score_subtraction);
	
	instance_destroy(id);
}