fg_x = 0;
fg_y = 0;
x_offset = 0;
y_offset = 0;

global.time.VariableInterpolate("fg_x", "new_fg_x");
global.time.VariableInterpolate("fg_y", "new_fg_y");

step = function()
{
	var cam_x = camera_get_view_x(view_camera[0]);
	
	fg_x = (cam_x / move_x_divide);
	x_offset += move_x;
	
	var cam_y = camera_get_view_y(view_camera[0]);
	
	fg_y = (cam_y / move_y_divide);
	y_offset += move_y;
}

global.time.AddTickMethod(step);