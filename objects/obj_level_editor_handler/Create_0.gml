/// @desc Initialize Editor, Functions

// Stop Music
audio_stop_all();

// --- Variables ---

// State
testing = false;

// Editors
level_editor = "Level Editor";
level_properties = "Level Properties";
tilemap_editor = "Tilemap Editor";
object_editor = "Object Editor";

prompt_load = false;
properties_visible = true;

tilemap_editor_open = false;
object_editor_open = false;

// Objects
selectable_objects = [/* TODO: Add all objects (obj_snowman, obj_coin, etc.) */];

// Windows
default_x = 20;
default_y = 20;
default_width = 240;
default_height = 100;

// --- Functions ---

// Editor

function exit_tilemap_editor()
{
	with (obj_tilemap_editor)
	{
		instance_destroy();
	}
}

function exit_object_editor()
{
	with (obj_object_editor)
	{
		instance_destroy();
	}
}

function exit_level_editor()
{
	room_goto(rm_menu);
}

// Saving and Loading

function save_level()
{
	var new_level = ssave_get(ssave_config_level, $"{global.level_name}_");
	
	var save_instances = [];
	var save_tilemap = [];
	
	// Save Level Info
	new_level.set("display_name", global.level_display_name);
	
	// Save Objects
	var objects = [/* TODO: Add all objects (obj_snowman, obj_coin, etc.) */];
	for (var i = 0; i < array_length(objects); i++)
	{
		for (var j = 0; j < instance_number(objects[i]); i++)
		{
			var instance = instance_find(objects[i], j);
			
			array_push(save_instances,
			{
				object: instance.object_index,
				new_x: instance.x,
				new_y: instance.y,
				new_depth: instance.depth,
			});
		}
	}
	new_level.set("instances", save_instances);
	
	// Save Tilemap
	var layer_id = layer_get_id("Tileset_Level")
	var map_id = layer_tilemap_get_id(layer_id);
	
	for (var w = 0; w < tilemap_get_width(map_id); w++)
	{
		for (var h = 0; h < tilemap_get_height(map_id); h++)
		{
			array_push(save_tilemap,
			{
				new_x: w,
				new_y: h,
				new_data: tilemap_get(map_id, w, h),
			});
		}
	}
	new_level.set("tilemap", save_tilemap);
	
	// Save Level
	new_level.save();
}

function load_level()
{
	// Remove all Objects
	for (var i = 0; i < array_length(selectable_objects); i++)
	{
		instance_destroy(selectable_objects[i]);
	}
	
	// Wait a frame (head to Alarm 0)
	alarm_set(0, 1);
}