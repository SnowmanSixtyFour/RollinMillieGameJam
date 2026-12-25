// Sprite
draw_sprite_ext(current_sprite, image_index, x, y, 1, 1, 0, c_white, 1);

// Animations

// Bouncing
if (springing)
{
	set_sprite(spr_spring_bounce, spring_speed);
}

// Still
else
{
	set_sprite(spr_spring_idle);
}

// Debug
if (global.debug)
{
	draw_text(x, y, string(timer));
}