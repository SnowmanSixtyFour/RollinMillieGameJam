/// @desc Update iota Clock

// Get Input
global.time.SetInput("up", keyboard_check(global.keybinds.up));
global.time.SetInput("down", keyboard_check(global.keybinds.down));
global.time.SetInput("left", keyboard_check(global.keybinds.left));
global.time.SetInput("right", keyboard_check(global.keybinds.right));

global.time.SetInput("up_press", keyboard_check_pressed(global.keybinds.up));
global.time.SetInput("down_press", keyboard_check_pressed(global.keybinds.down));
global.time.SetInput("left_press", keyboard_check_pressed(global.keybinds.left));
global.time.SetInput("right_press", keyboard_check_pressed(global.keybinds.right));

if (!global.mobile) global.time.SetInput("confirm", keyboard_check_pressed(global.keybinds.confirm));
else global.time.SetInput("confirm", mouse_check_button_pressed(mb_left));
global.time.SetInput("cancel", keyboard_check_pressed(global.keybinds.cancel));

global.time.SetInput("jump", keyboard_check(global.keybinds.jump));
global.time.SetInput("run", keyboard_check_pressed(global.keybinds.run));

// Update Framerate
global.time.Update();

// Keep Aspect Ratio
surface_resize(application_surface, global.preset.width, global.preset.height);