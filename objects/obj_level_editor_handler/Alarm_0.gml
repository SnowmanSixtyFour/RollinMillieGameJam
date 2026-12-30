/// @desc Continue Loading Level

// For the start of the load, see the bottom of Create

var new_level = ssave_get(ssave_config_level, $"{global.level_name}_");

global.level_display_name = new_level.get("display_name");

var instances = new_level.get("instances");
var tilemap = new_level.get("tilemap");

// Load Instances
for (var i = 0; i < array_length(instances); i++)
{
	instance_create_depth(instances[i].new_x, instances[i].new_y, instances[i].new_depth, instances[i].object);
}

// Load Tilemap
var layer_id = layer_get_id("Tileset_Level")
var map_id = layer_tilemap_get_id(layer_id);

tilemap_clear(map_id, 0);

for (var i = 0; i < array_length(tilemap); i++)
{
	tilemap_set(map_id, tilemap[i].new_data, tilemap[i].new_x, tilemap[i].new_y);
}