if (!global.mobile)
{
	visible = false;
}

usable = false;
running = false;

joy_width = 38;
joy_height = 38;
joy_x = 28;
joy_y = 108;

run_width = 28;
run_height = 28;
run_x = 230;
run_y = 112;

move_x = 0;
move_y = 0;

using = false;
max_radius = 14;

get_input = function()
{
	return {
		x: move_x / max_radius,
		y: move_y / max_radius
	}
}