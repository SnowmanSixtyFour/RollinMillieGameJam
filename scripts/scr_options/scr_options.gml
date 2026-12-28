function save_options()
{
	if (variable_global_exists("width")) global.width = window_get_width();
	else global.width = global.preset.width;
	
	if (variable_global_exists("height")) global.height = window_get_height();
	else global.height = global.preset.height;
	
	global.fullscreen = window_get_fullscreen();
	
	if (!variable_global_exists("show_fps")) global.show_fps = global.preset.show_fps;
	
	if (!variable_global_exists("hd_music")) global.hd_music = global.preset.hd_music;
	
	if (!global.html and !global.mobile)
	{
		// Save to JSON File
		var file = file_text_open_write(global.file.options);
	
		var struct =
		{
			Width: global.width,
			Height: global.height,
			Fullscreen: global.fullscreen,
			ShowFPS: global.show_fps,
			HDMusic: global.hd_music,
		
			KeyUp: global.keybinds.up,
			KeyDown: global.keybinds.down,
			KeyLeft: global.keybinds.left,
			KeyRight: global.keybinds.right,
			KeyConfirm: global.keybinds.confirm,
			KeyCancel: global.keybinds.cancel,
			KeyJump: global.keybinds.jump,
			KeyRun: global.keybinds.run,
		};
	
		var stringify = json_stringify(struct);
		file_text_write_string(file, stringify);
	
		// Finish Writing
		file_text_close(file);
	}
}

function load_options()
{
	if (!global.html and !global.mobile)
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
				global.fullscreen = struct.Fullscreen;
				global.show_fps = struct.ShowFPS;
				global.hd_music = struct.HDMusic;
			
				global.keybinds.up = struct.KeyUp;
				global.keybinds.down = struct.KeyDown;
				global.keybinds.left = struct.KeyLeft;
				global.keybinds.right = struct.KeyRight;
				global.keybinds.confirm = struct.KeyConfirm;
				global.keybinds.cancel = struct.KeyCancel;
				global.keybinds.jump = struct.KeyJump;
				global.keybinds.run = struct.KeyRun;
			
				set_fullscreen(global.fullscreen);
			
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
}