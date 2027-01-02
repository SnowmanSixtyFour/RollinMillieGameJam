savefile = "save.json";

global.beat_tutorial = false;
global.best_rank = "";

function save_file()
{
	// Write Save File
	
	var save_data =
	{
		beat_tutorial: global.beat_tutorial,
	    best_rank: global.best_rank,
	};
	
	var new_buffer = buffer_create(1024, buffer_grow, 1);
	
	buffer_write(new_buffer, buffer_string, json_stringify(save_data));
	buffer_save(new_buffer, savefile);
	
	buffer_delete(new_buffer);
}

function load_file()
{
	try
	{
		var new_buffer = buffer_load(savefile);
		if (new_buffer != -1)
		{
			var json = buffer_read(new_buffer, buffer_string);
			var save_data = json_parse(json);
		
			// Load Save File
			if (variable_struct_exists(save_data, "beat_tutorial")) global.beat_tutorial = save_data.beat_tutorial;
			if (variable_struct_exists(save_data, "best_rank")) global.best_rank = save_data.best_rank;
		
			buffer_delete(new_buffer);
		}
	
		// Write New Save File
		else
		{
			save_file();
		}
	}
	
	// Invalid Save File
	catch (e)
	{
		save_file();
	}
}