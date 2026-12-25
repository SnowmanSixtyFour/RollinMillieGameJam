// Animation

current_sprite = sprite_index;

springing = false;
spring_time = 60; // How long to bounce for
timer = 0;

spring_speed = 12;

// Functions

function set_sprite(sprite_name, anim_speed = 60)
{
	current_sprite = sprite_name;
	sprite_set_speed(current_sprite, anim_speed, spritespeed_framespersecond);
}