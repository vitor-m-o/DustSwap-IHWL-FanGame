if (!options)
{
	if (keyboard_check_pressed(ord ("I"))){
	
				room_goto(room_fallen);
	}
	
	
	if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed( ord("Z") )  )
	{
		if (c == 1)
		{
			global.tempo_inicio = current_time;
			room_goto(room_SnowdinEncounter);
		}
		else if (c == 2)
		{
			audio_play_sound(snd_FightSelect, 1, false);
			c = 1;
			options = true;
		}
		else
		{	
			audio_play_sound(snd_FightSelect, 1, false);
			game_end();
		}
	}

	if (keyboard_check_pressed(vk_down) )
	{
		audio_play_sound(snd_FightSelect, 1, false);
		if (c == 1) c = 2;	else if (c == 2) c = 3; else c = 1;
	}
	else if (keyboard_check_pressed(vk_up) )
	{
		audio_play_sound(snd_FightSelect, 1, false);
		if (c == 1) c = 3;	else if (c == 2) c = 1; else c = 2;
	}
}
else if (options)
{
	if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed( ord("Z") ) )
	{
		if (c == 1)
		{
			audio_play_sound(snd_FightSelect, 1, false);
		}
		else if (c == 2)
		{	
			audio_play_sound(snd_FightSelect, 1, false);
		}
		else
		{
			audio_play_sound(snd_FightSelect, 1, false);
			c = 1;
			options = false;
		}
	}

	if (keyboard_check_pressed(vk_down) )
	{
		audio_play_sound(snd_FightSelect, 1, false);
		if (c == 1) c = 2;	else if (c == 2) c = 3; else c = 1;
	}
	else if (keyboard_check_pressed(vk_up) )
	{
		audio_play_sound(snd_FightSelect, 1, false);
		if (c == 1) c = 3;	else if (c == 2) c = 1; else c = 2;
	}
}

