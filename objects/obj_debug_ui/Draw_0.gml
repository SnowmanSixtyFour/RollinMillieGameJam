/// @desc Debug GUI

// Display FPS
var display_frames = $"FPS: {game_get_speed(gamespeed_fps)}";

// Convert total used memory to MB
var memory = debug_event("DumpMemory").totalUsed / (1024 * 1024);

// Display Memory
var display_memory = $"Memory: {memory} MB";

// Write all specs
var specs = $"{display_frames}\n{display_memory}";

if (global.show_fps)
{
	draw_set_font(global.fnt_vcr_osd_mono);
	draw_text(2, 0, specs);
	draw_set_font(global.fnt_press_start);
}