optionsfile = "options.json";

global.show_fps = false;
global.hd_music = false;
global.hard_mode = false;

function save_options()
{
	// Write Options
	
	var options_data =
	{
		show_fps: global.show_fps,
		hd_music: global.hd_music,
		hard_mode: global.hard_mode,
	};
	
	var new_buffer = buffer_create(1024, buffer_grow, 1);
	
	buffer_write(new_buffer, buffer_string, json_stringify(options_data));
	buffer_save(new_buffer, optionsfile);
	
	buffer_delete(new_buffer);
}

function load_options()
{
	try
	{
		var new_buffer = buffer_load(optionsfile);
		
		if (new_buffer != -1)
		{
			var json = buffer_read(new_buffer, buffer_string);
			var options_data = json_parse(json);
		
			// Load Options
			global.show_fps = options_data.show_fps;
			global.hd_music = options_data.hd_music;
			global.hard_mode = options_data.hard_mode;
		
			buffer_delete(new_buffer);
		}
	
		// Write New Options
		else
		{
			save_options();
		}
	}
	
	// Invalid Options
	catch (e)
	{
		save_options();
	}
}