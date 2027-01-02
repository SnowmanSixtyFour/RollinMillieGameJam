// Copy Side Profile Sprite
sprite_index = obj_sideprofile.sprite_index;
image_index = obj_sideprofile.image_index;

// Fade Out
if (image_alpha > 0)
{
	image_alpha -= .2;
}
else
{
	instance_destroy(id);
}