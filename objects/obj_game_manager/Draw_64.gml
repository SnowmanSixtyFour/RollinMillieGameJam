/// @desc Global GUI

// Display FPS
var display_frames = $"FPS: {game_get_speed(gamespeed_fps)}";

// Convert total used memory to MB
var memory = debug_event("DumpMemory", true).totalUsed / (1024 * 1024);

// Display Memory
var display_memory = $"Memory: {memory} MB";

// Write all specs
var specs = $"{display_frames}\n{display_memory}";
if (global.show_fps)
{
	var text_x = 4;
	var text_y = 3;
	var rect_width = 120;
	var rect_height = 36;
	
	draw_set_alpha(0.5);
	draw_set_colour(c_black);
	draw_rectangle(text_x - 2, text_y - 1, rect_width, rect_height, false);
	
	draw_set_alpha(1);
	draw_set_colour(c_white);
	draw_set_font(global.fnt_vcr_osd_mono);
	draw_text(text_x, text_y, specs);
	draw_set_font(global.fnt_press_start);
}