/// @desc Options

// --- PC ---

function save_options()
{
	if (!variable_global_exists("width")) global.width = global.preset.width;
	if (!variable_global_exists("height")) global.height = global.preset.height;
	if (!variable_global_exists("framerate")) global.framerate = global.preset.framerate;
	global.fullscreen = window_get_fullscreen();
	// if (!variable_global_exists("pixel_smoothing")) global.pixel_smoothing = global.preset.pixel_smoothing;
	if (!variable_global_exists("show_fps")) global.show_fps = global.preset.show_fps;
	if (!variable_global_exists("retro_music")) global.retro_music = global.preset.retro_music;
	
	// Save to JSON File
	var file = file_text_open_write(global.file.options);
	
	var struct =
	{
		Width: global.width,
		Height: global.height,
		FPS: global.framerate,
		Fullscreen: global.fullscreen,
		// PixelSmoothing: global.pixel_smoothing,
		ShowFPS: global.show_fps,
		RetroMusic: global.retro_music,
		
		KeyUp: global.keybinds.up,
		KeyDown: global.keybinds.down,
		KeyLeft: global.keybinds.left,
		KeyRight: global.keybinds.right,
		KeyConfirm: global.keybinds.confirm,
		KeyCancel: global.keybinds.cancel,
		KeyDebug: global.keybinds.debug,
		KeyJump: global.keybinds.jump,
		KeyRun: global.keybinds.run,
	};
	
	var stringify = json_stringify(struct);
	file_text_write_string(file, stringify);
	
	// Finish Writing
	file_text_close(file);
}

function load_options()
{
	if (file_exists(global.file.options))
	{
		// Set Game Data to Options
		try
		{
			// Read File Data
			var file = file_text_open_read(global.file.options);
			var json = file_text_read_string(file);
			var struct = json_parse(json);
			
			global.width = struct.Width;
			global.height = struct.Height;
			global.framerate = struct.FPS;
			global.fullscreen = struct.Fullscreen;
			// global.pixel_smoothing = struct.PixelSmoothing;
			global.show_fps = struct.ShowFPS;
			global.retro_music = struct.RetroMusic;
			
			global.keybinds.up = struct.KeyUp;
			global.keybinds.down = struct.KeyDown;
			global.keybinds.left = struct.KeyLeft;
			global.keybinds.right = struct.KeyRight;
			global.keybinds.confirm = struct.KeyConfirm;
			global.keybinds.cancel = struct.KeyCancel;
			global.keybinds.debug = struct.KeyDebug;
			global.keybinds.jump = struct.KeyJump;
			global.keybinds.run = struct.KeyRun;
			
			set_screen();
			
			// Finish Reading
			file_text_close(file);
		}
		
		// Invalid Options
		catch (e)
		{
			show_debug_message(e);
			
			// Rewrite Options
			file_delete(global.file.options);
			save_options();
			
			// Reload Options
			load_options();
		}
	}
	
	// Create Options if does not exist
	else
	{
		save_options();
		
		// Load New Options
		load_options();
	}
}

// --- Mobile ---

function save_options_mobile()
{
}

function load_options_mobile()
{
}