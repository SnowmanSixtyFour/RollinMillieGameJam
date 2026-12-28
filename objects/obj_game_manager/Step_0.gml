/// @desc Update iota Clock

// Get Input
global.time.SetInput("up", keyboard_check(global.keybinds.up));
global.time.SetInput("down", keyboard_check(global.keybinds.down));
global.time.SetInput("left", keyboard_check(global.keybinds.left));
global.time.SetInput("right", keyboard_check(global.keybinds.right));
global.time.SetInput("confirm", keyboard_check_pressed(global.keybinds.confirm));
global.time.SetInput("cancel", keyboard_check_pressed(global.keybinds.cancel));
global.time.SetInput("jump", keyboard_check(global.keybinds.jump));
global.time.SetInput("run", keyboard_check_pressed(global.keybinds.run));

// Update Framerate
global.time.Update();