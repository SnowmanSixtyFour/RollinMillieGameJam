// Set Text
draw_set_halign(fa_center);
draw_set_font(global.fnt_vcr_osd_mono);

// Draw Credits

text_colour = c_white;
draw_text_colour(x, new_credits_y, $"Rollin' Millie {global.version}\n\nCreated by Snowman64\nMusic by River347",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = yellow;
draw_text_colour(x, new_credits_y, "\n\n\n\n\nProgrammers",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = c_white;
draw_text_colour(x, new_credits_y, "\n\n\n\n\n\nSnowman64",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = yellow;
draw_text_colour(x, new_credits_y, "\n\n\n\n\n\n\n\nPlugins",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = c_white;
draw_text_colour(x, new_credits_y, "\n\n\n\n\n\n\n\n\niota - JujuAdams\nImGM - knno, JujuAdams\nSSave - stoozey",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = yellow;
draw_text_colour(x, new_credits_y, "\n\n\n\n\n\n\n\n\n\n\n\n\nScripts",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = c_white;
draw_text_colour(x, new_credits_y, "\n\n\n\n\n\n\n\n\n\n\n\n\n\nKey to String - u/thatsmytrunks",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = yellow;
draw_text_colour(x, new_credits_y, "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\nSpecial Thanks",
				text_colour, text_colour, text_colour, text_colour, 1);

text_colour = c_white;
draw_text_colour(x, new_credits_y, "\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\nGameMaker - Engine and Tutorials",
				text_colour, text_colour, text_colour, text_colour, 1);

// Reset Font
draw_set_font(global.fnt_press_start);