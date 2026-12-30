function ssave_config_level() : SSave("level") constructor
{
	add_value("display_name", SSAVE_TYPE.STRING, "");
	
	add_value("instances", SSAVE_TYPE.ARRAY, []);
	add_value("tilemap", SSAVE_TYPE.ARRAY, []);
}