credits = @"ROLLIN' MILLIE " + global.version + @"

Created by Snowman64
Music by River347

Made for Week Week Jam #3

Playtesters
River347
Hazel.xml
Maple2n3e

Special Thanks
u/thatsmytrunks - Key Value Script
GameMaker - Engine & Tutorials

Press F3 to mess with debug mode!

NO GENERATIVE AI WAS USED
IN THE MAKING OF THIS GAME.";

// You're the coolest, Android user!

y_pos = global.virtual.height;

add_to_y = 0.5; // Amount to move text by
end_value = -330; // Y Position to exit Credits

function end_credits()
{
	room_goto(rm_watermark);
}