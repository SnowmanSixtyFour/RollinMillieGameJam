draw_set_halign(fa_center);
draw_text(text_x, text_y, "You Win!");
draw_text(text_x, text_y + padding, global.final_time);
draw_text(text_x, text_y + (padding + 10), global.final_rank + " RANK");
draw_set_halign(fa_left);