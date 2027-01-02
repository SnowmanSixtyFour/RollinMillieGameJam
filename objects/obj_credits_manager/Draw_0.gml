draw_set_halign(fa_center);
draw_set_font(global.fnt_vcr_osd_mono);

draw_text((global.virtual.width / 2), y_pos, $"{credits}\n\n{additional_line}");

draw_set_halign(fa_left);
draw_set_font(global.fnt_press_start);