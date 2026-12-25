// Timer
display_timer = convert_to_time(obj_level_manager.level_time);

// Score
display_score =
string_repeat("0", max(0, score_digits - string_length(string(global.score)))) + string(global.score);

// Stamina Bar Width

new_width = (bar_width * global.stamina) / global.max_stamina;

// Stamina Bar Colours

// Under three quarters
if (global.stamina <= (global.max_stamina / 3))
{
	bar_stamina_colour = stamina_red;
}

// Under half
else if (global.stamina <= (global.max_stamina / 2))
{
	bar_stamina_colour = stamina_yellow;
}

// Above half
else
{
	bar_stamina_colour = stamina_green;
}