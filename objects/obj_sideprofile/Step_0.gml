// After Image
timer++;
if (timer >= time_until_next_afterimage)
{
	timer = 0;
	
	instance_create_depth(x, y, (depth + 1), obj_sideprofile_afterimage);
}

// Follow Player
x = lerp(x, obj_player.x, 0.01);
y = lerp(y, obj_player.y, 0.01);