draw_set_font(fnt_Fight);
draw_set_colour(c_white);
draw_text(50, room_height - 50, "ATTACK EDITOR");

// Time management
cursor_minutes = cursor_time div 60 div 60;
cursor_seconds = cursor_time div 60 % 60;

if (cursor_time / 60 >= 60)
{
	if (cursor_seconds <= 9)
	{
		str_seconds = "0" + string(cursor_seconds);
	}
	else
	{
		str_seconds = string(cursor_seconds);
	}
}	
else
{
	if (cursor_seconds <= 9)
	{
		str_seconds = "0" + string(cursor_seconds);
	}
	else
	{
		str_seconds = string(cursor_seconds);
	}
}

draw_text(x + 10, y, "TIME " + string(cursor_minutes) + ":" + str_seconds + "/" + string(time_minutes) + ":" + string(time_seconds) );