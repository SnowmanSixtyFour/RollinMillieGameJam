bg_x = 0;
bg_y = 0;

global.time.VariableInterpolate("bg_x", "new_bg_x");
global.time.VariableInterpolate("bg_y", "new_bg_y");

step = function()
{
	bg_x += move_x;
	bg_y += move_y;
}

global.time.AddTickMethod(step);