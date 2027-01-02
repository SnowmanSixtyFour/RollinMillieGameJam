// Fade Out
if (image_alpha > 0)
{
	image_alpha -= .2;
}
else
{
	instance_destroy(id);
}