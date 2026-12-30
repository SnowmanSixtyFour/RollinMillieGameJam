// Font
draw_set_font(global.fnt_vcr_osd_mono);

// Menu Name
draw_set_halign(fa_center);
draw_text((global.virtual.width / 2), text_padding, menu_name);

// Options
draw_set_valign(fa_top);
draw_set_halign(fa_left);
for (var i = 0; i < array_length(current_options); i++)
{
	var text_colour = c_white;
	
	if (selected_option == i) text_colour = #FFFF01;
	
	draw_text_colour((start_x + text_padding),
					(start_y + text_padding) + (text_spacing * i),
					current_options[i],
					text_colour, text_colour, text_colour, text_colour, 1);
}

// Default Font
draw_set_font(global.fnt_press_start);