// Screen Size
window_set_size(browser_width, browser_height);

// Debug Toggle
if (keyboard_check_pressed(vk_f3))
{
	global.debug = !global.debug;
}