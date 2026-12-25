// Bouncing timer
if (springing)
{
	timer++;
	
	if (timer >= spring_time)
	{
		// End bouncing
		springing = false;
		
		timer = 0;
	}
}