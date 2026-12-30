/// @desc Draw GUI

// Level Editor
if (!testing)
{
	if (!prompt_load)
	{
		// Level Properties
		if (properties_visible)
		{
			ui_position((window_get_width() - default_width - default_x), default_y);
			ui_size(default_width, 200);
		
			ui_window(level_properties, function()
			{
				global.level_display_name = ui_input_string("Display Name", global.level_display_name, 140);
			
				global.level_name = ui_input_string("Level Name", global.level_name, 110);
			});
		
			ui_button("Save Level", level_properties, function()
			{
				save_level();
			});
		
			ui_button("Load Level", level_properties, function()
			{
				prompt_load = true;
			});
			
			ui_button("Exit Level Editor", level_properties, function()
			{
				exit_level_editor();
			});
		}
	
		// Tilemap Editor
		if (tilemap_editor_open)
		{
			ui_position(default_x, default_y);
			ui_size(200, 50);
		
			ui_button("Exit Tilemap Editor", tilemap_editor, function()
			{
				exit_tilemap_editor();
			});
		}
		
		// Object Editor
		else if (object_editor_open)
		{
			ui_position(default_x, default_y);
			ui_size(default_width, 150);
			
			ui_button("Exit Object Editor", object_editor, function()
			{
				exit_object_editor();
			});
		}
	
		// General Editor
		else
		{
			ui_position(default_x, default_y);
			ui_size(default_width, default_height);
		
			// Buttons
			
			// Open Tilemap Editor
			ui_button("Edit Tilemap", level_editor, function()
			{
				instance_create_depth(0, 0, depth, obj_tilemap_editor);
			});
			
			// Open Object Editor
			ui_button("Edit Objects", level_editor, function()
			{
				instance_create_depth(0, 0, depth, obj_object_editor);
			});
		}
	}
	else
	{
		var warning = ui_yes_no("Reset Current Level?",
		"Are you sure you wish to reset the current level?\n\nAny unsaved data will be lost.",
		"Load", "Cancel");
	
		// Reset Existing Level
		if (warning == true)
		{
			prompt_load = false;
			load_level();
		}
			
		// Return to Level
		else if (warning == false)
		{
			prompt_load = false;
		}
	}
	
	// Check Flags
	properties_visible = !tilemap_editor_open && !object_editor_open;
	tilemap_editor_open = instance_number(obj_tilemap_editor) > 0;
	object_editor_open = instance_number(obj_object_editor) > 0;
}