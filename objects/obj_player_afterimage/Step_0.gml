// Copy Player Sprite
sprite_index = obj_player.sprite_index;
image_index = obj_player.image_index;

// Fade Out
if (image_alpha > 0)
{
	image_alpha -= .2;
}
else
{
	instance_destroy(id);
}