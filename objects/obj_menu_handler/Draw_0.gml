// Window
draw_sprite_ext(sprite_index, image_index,
				new_x,
				new_y,
				(new_width / sprite_width),
				(new_height / sprite_height),
				0, c_white, 1);

// Options
draw_set_valign(fa_top);
draw_set_halign(fa_left);
for (var i = 0; i < array_length(options); i++)
{
	var text_colour = c_white;
	
	if (selected_option == i) text_colour = #FFFF01;
	
	draw_text_colour((new_x + text_padding),
					(new_y + text_padding) + (text_spacing * i),
					options[i],
					text_colour, text_colour, text_colour, text_colour, 1);
}

// Transition
draw_sprite(spr_transition_gradient, image_index, 0, new_transition_y);