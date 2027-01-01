/// @desc Options

// --- PC ---

function save_options()
{
	if (!variable_global_exists("width")) global.width = global.preset.width;
	if (!variable_global_exists("height")) global.height = global.preset.height;
	if (!variable_global_exists("framerate")) global.framerate = global.preset.framerate;
	if (!variable_global_exists("fullscreen")) global.fullscreen = global.preset.fullscreen;
	if (!variable_global_exists("show_fps")) global.show_fps = global.preset.show_fps;
	
	if (!variable_global_exists("volume_master")) global.volume_master = global.preset.volume_master;
	if (!variable_global_exists("volume_music")) global.volume_music = global.preset.volume_music;
	if (!variable_global_exists("volume_sfx")) global.volume_sfx = global.preset.volume_sfx;
	if (!variable_global_exists("classic_music")) global.classic_music = global.preset.classic_music;
	
	// Save to JSON File
	var file = file_text_open_write(global.file.options);
	
	var struct =
	{
		Width: global.width,
		Height: global.height,
		FPS: global.framerate,
		Fullscreen: global.fullscreen,
		ShowFPS: global.show_fps,
		
		VolumeMaster: global.volume_master,
		VolumeMusic: global.volume_music,
		VolumeSFX: global.volume_sfx,
		ClassicMusic: global.classic_music,
		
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
			global.show_fps = struct.ShowFPS;
			
			global.volume_master = struct.VolumeMaster;
			global.volume_music = struct.VolumeMusic;
			global.volume_sfx = struct.VolumeSFX;
			global.classic_music = struct.ClassicMusic;
			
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
	
	// Load Audio Settings
	set_audio_volume();
}

// --- Mobile ---

function save_options_mobile()
{
}

function load_options_mobile()
{
}