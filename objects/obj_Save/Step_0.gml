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

/*
if (instance_place(x, y, obj_Chara) and keyboard_check_pressed( ord("Z") ) and !save_animation )
{
    if (save && c_save == 1)
	{
		audio_play_sound(snd_Saved, 1, false);
		save_animation = true;
	}
	else if (save && c_save == 2)
	{
		obj_Chara.control = true; 
		save = false;
		c_save = 1;
	}
	else if (!save)
	{
		audio_play_sound(snd_FightSelect, 1, false);
		save = true;
		obj_Chara.control = false; 
	} 
}
*/

if (save and !save_animation )
{
	if ( keyboard_check_pressed( vk_left ) or keyboard_check_pressed( vk_right ) )
	{
		if (c_save == 1)
		{
			audio_play_sound(snd_FightSelect, 1, false);
			c_save = 2;
		}
		else
		{
			audio_play_sound(snd_FightSelect, 1, false);
			c_save = 1;
		}
	}
}