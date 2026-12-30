bg_x = 0;
bg_y = 0;
x_offset = 0;
y_offset = 0;

draw = false;

global.time.VariableInterpolate("bg_x", "new_bg_x");
global.time.VariableInterpolate("bg_y", "new_bg_y");

step = function()
{
	var cam_x = camera_get_view_x(view_camera[0]);
	
	bg_x = (cam_x / move_x_divide);
	x_offset += move_x;
	
	var cam_y = camera_get_view_y(view_camera[0]);
	
	bg_y = (cam_y / move_y_divide);
	y_offset += move_y;
	
	// Draw after a couple frames
	alarm_set(0, 1);
}

global.time.AddTickMethod(step);