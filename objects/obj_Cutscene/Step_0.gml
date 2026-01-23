if (video_get_status() == video_status_closed) {
	if (!setup)
	{
		setup = true;
		alarm_set(0, 120);
	}
}
else
{
	setup = false;
}

if (keyboard_check_pressed( ord("Z") ))
{
	video_close();
	//alarm_set(0, 0); // temp
	room_goto(room_SnowdinEncounter);
}