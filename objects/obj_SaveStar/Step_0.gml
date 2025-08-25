if (current_time > last_time)
{
	if (image_angle == 360)
	{
		image_angle = 0;
	}
	else
	{
		image_angle = image_angle + 45;
	}
	last_time = current_time + 500;
}