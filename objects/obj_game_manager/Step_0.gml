// Screen Size
window_set_size(browser_width, browser_height);
display_set_gui_size(global.virtual.width, global.virtual.height);

// Debug Toggle
if (keyboard_check_pressed(vk_f3))
{
	global.debug = !global.debug;
}