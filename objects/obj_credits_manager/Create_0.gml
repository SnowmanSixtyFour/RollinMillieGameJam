credits = @"ROLLIN' MILLIE " + global.version + @"

Created by Snowman64
Music by River347

Made for Week Week Jam #3
SCORED 49/50 (1st Place)
	
Playtesters
River347
Hazel.xml
Maple2n3e
	
Special Thanks
u/thatsmytrunks - Key Value Script
GameMaker - Engine & Tutorials

NO GENERATIVE AI WAS USED
IN THE MAKING OF THIS GAME.";

extra_message = "";
if (!global.hard_mode) extra_message = "Try Hard Mode for a better rank!";
else extra_message = @"You're the coolest!
Press F3 to mess with Debug Mode!";

display_credits = $"{credits}\n\n{extra_message}";

y_pos = global.virtual.height;

add_to_y = 0.5; // Amount to move text by
end_value = -360; // Y Position to exit Credits

function end_credits()
{
	room_goto(rm_watermark);
}