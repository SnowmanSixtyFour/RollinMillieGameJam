bg_x = 0;
bg_y = 0;

global.time.VariableInterpolate("bg_x", "new_bg_x");
global.time.VariableInterpolate("bg_y", "new_bg_y");

step = function()
{
	var cam_x = camera_get_view_x(view_camera[0]);
	
	if (!move_horizontal)
	{
		bg_x = cam_x + x_offset;
	}
	else
	{
		bg_x = (cam_x / move_x_divide) + x_offset;
	}
	
	var cam_y = camera_get_view_y(view_camera[0]);
	
	if (!move_vertical)
	{
		bg_y = cam_y + y_offset;
	}
	else
	{
		bg_y = (cam_y / move_y_divide) + y_offset;
	}
}

global.time.AddTickMethod(step);