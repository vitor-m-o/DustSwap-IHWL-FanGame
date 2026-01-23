if (keyboard_check_pressed( ord("Z") ) and !save_animation )
{
    if (save && c_save == 1)
	{
		audio_play_sound(snd_Saved, 1, false);
		global.SaveRoom = room;
		save_animation = true;
		with (obj_Chara) 
		{
			state = PLAYER_STATE.FREE;
			image_speed = 0;     // Stop animation
			image_index = 0;     // Reset frame
		}
	}
	else if (save && c_save == 2)
	{
		save = false;
		c_save = 1;
		with (obj_Chara) 
		{
			state = PLAYER_STATE.FREE;
			image_speed = 0;     // Stop animation
			image_index = 0;     // Reset frame
		}
	}
	else if (!save)
	{
		audio_play_sound(snd_FightSelect, 1, false);
		save = true;
		with (obj_Chara) 
		{
			state = PLAYER_STATE.LOCKED;
			image_speed = 0;     // Stop animation
			image_index = 0;     // Reset frame
		}
	} 
}