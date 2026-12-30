/// @desc Editor GUI

var mx = (mouse_x div tilesize) * tilesize;
var my = (mouse_y div tilesize) * tilesize;

// Draw Tile
if (tile_index_current != 0)
{
	draw_tile(ts_test, tile_index_current, 0, mx, my);
}
else
{
	draw_set_alpha(0.75);
	draw_rectangle(mx, my, mx + tilesize, my + tilesize, true);
}