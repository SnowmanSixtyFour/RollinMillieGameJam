fg_x = 0;
fg_y = 0;

global.time.VariableInterpolate("fg_x", "new_fg_x");
global.time.VariableInterpolate("fg_y", "new_fg_y");

step = function()
{
	fg_x += move_x;
	fg_y += move_y;
}

global.time.AddTickMethod(step);