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
	stop_music(mus_level);
	stop_music(mus_level_hd);
	
	if (!global.hd_music) play_music(mus_title);
	else play_music(mus_title_hd);
}

// Save
if (!has_rank)
{
	global.beat_tutorial = true;
}
else
{
	// This logic is TERRIBLE, I know, but it's for the game jam
	
	if (global.best_rank != "")
	{
		if (
			(global.best_rank == "S" and global.final_rank == "S+")
			or (global.best_rank == "A" and global.final_rank == "S")
			or (global.best_rank == "B" and global.final_rank == "A")
			or (global.best_rank == "C" and global.final_rank == "B")
			or (global.best_rank == "D" and global.final_rank == "C")
			or (global.best_rank == "F" and global.final_rank == "D")
			)
		{
			global.best_rank = global.final_rank;
		}
	}
	else
	{
		global.best_rank = global.final_rank;
	}
}

// Winning Achievements
if (global.newgrounds_release)
{
	if (has_rank)
	{
		// S Rank Achievement
		if (global.final_rank == "S")
		{
			// ng_unlockmedal(MEDAL);
		}
	
		// S+ Rank Achievement
		if (global.final_rank == "S+")
		{
			// ng_unlockmedal(MEDAL);
		}
	}
}

// Save Data
save_file();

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
	}
}