/// @desc Save File

// --- PC ---

function save_file()
{
	// if (!variable_global_exists("intro")) global.intro = global.preset.intro;
	
	// Save to JSON File
	var file = file_text_open_write(global.file.save);
	
	var struct =
	{
		// Intro: global.intro
	};
	
	var stringify = json_stringify(struct);
	file_text_write_string(file, stringify);
	
	// Finish Writing
	file_text_close(file);
}

function load_file()
{
	if (file_exists(global.file.save))
	{
		// Read File Data
		var file = file_text_open_read(global.file.save);
		var json = file_text_read_string(file);
		var struct = json_parse(json);
		
		// Set Game Data to Options
		try
		{
			// Save Data
			// global.intro = struct.Intro;
		}
		
		// Invalid Options
		catch (e)
		{
			show_debug_message(e);
			
			// Rewrite Options
			save_file();
		}
		
		// Finish Reading
		file_text_close(file);
	}
	
	// Create Options if does not exist
	else
	{
		save_file();
		
		// Load New Options
		load_file();
	}
}

// --- Mobile ---

function save_file_mobile()
{
}

function load_file_mobile()
{
}