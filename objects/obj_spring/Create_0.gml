// Animation

springing = false;
spring_time = 60; // How long to bounce for
timer = 0;

spring_speed = 12;

// Functions

function set_sprite(sprite_name, anim_speed = 60)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}