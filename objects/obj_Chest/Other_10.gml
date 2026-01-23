if (instance_place(x, y, obj_Chara) and keyboard_check_pressed( ord("Z") ) )
{
    if (!chest)
	{
		if (c_save != 9)
		{
			audio_play_sound(snd_FightSelect, 1, false);
			with (obj_Chara) 
			{
				state = PLAYER_STATE.LOCKED;
				image_speed = 0;     // Stop animation
				image_index = 0;     // Reset frame
			}
			chest = true;
			c_save = 9;
			c_chest = 1;
			io_clear();
		}
		else
		{
			c_save = 1;
		}
	} 
}