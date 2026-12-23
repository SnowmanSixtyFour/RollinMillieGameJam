if (global.show_fps)
{
	draw_set_font(fnt_vcr_osd_mono);
	draw_text(3, 1, "FPS: " + string(fps));
	draw_set_font(fnt_press_start);
}