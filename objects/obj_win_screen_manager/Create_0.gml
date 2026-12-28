global.in_level = false;

// Variables

// Text Position
text_x = (global.virtual.width / 2);
text_y = global.virtual.height;

text_target_x = text_x;
text_target_y = (global.virtual.height / 2) - 20;

text_speed = 0.1;

padding = 20;

has_rank = global.has_rank;

// Timer Events
win_screen_timer = 0; // Timer
time_until_done = 240; // Time until leaving

fade_time = 10 * 1000; // Time to fade out music for

// Play Music
if (has_rank)
{
	audio_stop_all()
	if (!global.hd_music) audio_play_sound(mus_title, 1, false);
	else audio_play_sound(mus_title_hd, 1, false);
}

// Save
if (!has_rank)
{
	global.beat_tutorial = true;
}
else
{
	// This logic is TERRIBLE, I know, but it's for the game jam
	
	if (
		(global.best_rank == "S" and global.final_rank == "S+")
		or (global.best_rank == "A" and global.final_rank == "S")
		or (global.best_rank == "B" and global.final_rank == "A")
		or (global.best_rank == "C" and global.final_rank == "B")
		or (global.best_rank == "D" and global.final_rank == "C")
		or (global.best_rank == "F" and global.final_rank == "D")
		or (global.best_rank == "")
		)
	{
		global.best_rank = global.final_rank;
		if (!global.html) save_file();
	}
}

// Restart Music Fade
audio_sound_gain(mus_title, 1, 0);
audio_sound_gain(mus_title_hd, 1, 0);

// Functions

function end_win_screen()
{
	// End of tutorial
	if (!has_rank)
	{
		room_goto(rm_title);
	}
	
	// End of actual game
	else
	{
		room_goto(rm_credits);
		
		// Fade Out Music
		audio_sound_gain(mus_title, 0, fade_time);
		audio_sound_gain(mus_title_hd, 0, fade_time);
	}
}