// Variables

move_speed = 1;

// Interpolate
global.time.VariableInterpolate("x", "player_x");
global.time.VariableInterpolate("y", "player_y");

// Step
step = function()
{
	if (IotaGetInput("up")) y -= move_speed;
	if (IotaGetInput("down")) y += move_speed;
	if (IotaGetInput("left")) x -= move_speed;
	if (IotaGetInput("right")) x += move_speed;
}

global.time.AddTickMethod(step);