draw_set_halign(fa_center);
draw_text(text_x, text_y, "You Win!");
if (has_rank)
{
	draw_text(text_x, text_y + padding, global.final_time);
	draw_text(text_x, text_y + (padding + 10), global.final_rank + " RANK");
}
else
{
	draw_text(text_x, text_y + (padding + 10), "(No rank)");
}
draw_set_halign(fa_left);