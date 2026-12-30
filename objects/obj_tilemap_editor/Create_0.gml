/// @desc Initialize Editor

// Get Level Tilemap
tilemap = layer_tilemap_get_id("Tileset_Level");

// Tilemap Info
tilesize = tilemap_get_tile_width(tilemap);

tile_index_current = 0;
tile_index_min = 0;
tile_index_max = 11;