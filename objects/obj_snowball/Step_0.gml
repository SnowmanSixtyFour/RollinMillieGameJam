// Disappear after hitting player
if (place_meeting(x, y, obj_player))
{
	audio_play_sound(sfx_place_present, 1, false);
	
	remove_from_score(global.snowball_score_subtraction);
	
	instance_destroy(id);
}