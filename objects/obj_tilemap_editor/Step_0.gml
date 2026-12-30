/// @desc Select and Place Tiles

// Alternate Between Tiles
if (mouse_wheel_up())
{
	new_tile_index = tile_index_current + 1;
	
	if (new_tile_index > tile_index_max) tile_index_current = tile_index_min;
	else tile_index_current = new_tile_index;
}
if (mouse_wheel_down())
{
	new_tile_index = tile_index_current - 1;
	
	if (new_tile_index < tile_index_min) tile_index_current = tile_index_max;
	else tile_index_current = new_tile_index;
}

// Place Tile
if (mouse_check_button(mb_left))
{
	var new_x = mouse_x div tilesize;
	var new_y = mouse_y div tilesize;
	
	var data = tilemap_get(tilemap, new_x, new_y);
	data = tile_index_current;
	
	tilemap_set(tilemap, data, new_x, new_y);
}