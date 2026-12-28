function save_file()
{
	if (!global.html and !global.mobile)
	{
		if (!variable_global_exists("beat_tutorial")) global.beat_tutorial = global.preset.beat_tutorial;
		if (!variable_global_exists("best_rank")) global.best_rank = global.preset.best_rank;
	
		// Save to JSON File
		var file = file_text_open_write(global.file.save);
	
		var struct =
		{
			BeatTutorial: global.beat_tutorial,
			BestRank: global.best_rank,
		};
	
		var stringify = json_stringify(struct);
		file_text_write_string(file, stringify);
	
		// Finish Writing
		file_text_close(file);
	}
}

function load_file()
{
	if (!global.html and !global.mobile)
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
				global.beat_tutorial = struct.BeatTutorial;
				global.best_rank = struct.BestRank;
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
}