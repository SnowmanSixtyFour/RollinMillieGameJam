// Mobile
if (global.mobile) instance_create_depth(x, y, depth, obj_mobile_gui);

// Text

display_score = "";
score_digits = 4;

display_timer = "";
timer_padding = 6;

// Timer

function convert_to_time(num)
{
	var total_time = num / 60;
	
	var minutes = total_time / 60;
	var seconds = total_time % 60;
	
	if (seconds >= 10) seconds_string = $"{int64(seconds)}";
	else seconds_string = $"0{int64(seconds)}";
	
	timer_display = $"{int64(minutes)}:{seconds_string}";
	
	if (minutes < 10) return timer_display;
	else return "9:59";
}

// Sprites

// Present Counter
present_x = (global.virtual.width - 46);
present_y = (global.virtual.height - 18);

collectable_sprite = spr_gui_present;

// Stamina Bar
bar_x = 8;
bar_y = (global.virtual.height - 12);
bar_width = 86;
bar_height = 6;

outline = 1;

new_width = bar_width;

stamina_green = #55FFFF;
stamina_yellow = #01ABFF;
stamina_red = #0155FF;

bar_outline_colour = c_black;
bar_inner_colour = #555555;
bar_stamina_colour = stamina_green;