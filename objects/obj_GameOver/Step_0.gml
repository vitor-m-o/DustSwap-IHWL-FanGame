if (global.defense != 3)
{
	if (keyboard_check_pressed(vk_enter))
	{
		replay = true;
		audio_stop_all();
		audio_play_sound(snd_GameOver_enter, 1, true);
	}
	
	if (replay)
	{
		if (current_time > last_time)
		{
			audio_stop_all();
			video_close();
			global.PlayerHP = global.PlayerMaxHP;
			room_goto(global.SaveRoom);
		}
	}
	else
	{
		last_time = current_time + 2000;
	}
}