if (volume_animation)
{
	if (room == room_Menu)
	{
		draw_line(265, 20, 265 + lerp(0, 100, global.Volume), 20);
	}
	else if (room == room_SnowdinEncounter)
	{
		draw_set_color(c_black);
		draw_rectangle(obj_Camera.x - 56, obj_Camera.y - 80, obj_Camera.x + 47, obj_Camera.y - 79, false);
		draw_set_color(c_white);
		draw_line(obj_Camera.x - 55, obj_Camera.y - 80, obj_Camera.x - 55 + lerp(0, 100, global.Volume), obj_Camera.y - 80);
	}
	
	if (current_time > last_time)
	{
		volume_animation = false;
	}
}
else
{
	last_time = current_time + 700;
}