if (chest)
{
	if (ds_list_size(global.Pocket) < c_save and c_save != 9 and c_chest == 1)
	{
		c_save = ds_list_size(global.Pocket);
	}
	else if (ds_list_size(global.Chest) < c_save and c_save != 9 and c_chest == 2)
	{
		c_save = ds_list_size(global.Chest);
	}
	else if (ds_list_size(global.Pocket) == 0 and c_save != 9 and c_chest == 1)
	{
		c_save = 1;
		c_chest = 2;
	}
	else if (ds_list_size(global.Chest) == 0 and c_save != 9 and c_chest == 2)
	{
		c_save = 1;
		c_chest = 1;
	}
	
	if ( keyboard_check_pressed( vk_up ) )
	{
		audio_play_sound(snd_FightSelect, 1, false);
		if (c_save > 1 and ds_list_size(global.Pocket) >= c_save and c_chest == 1)
		{
			c_save--;
		}
		else if (c_save > 1 and ds_list_size(global.Pocket) < c_save and c_chest == 1)
		{
			c_save = ds_list_size(global.Pocket);
		}
		else if (c_save > 1 and ds_list_size(global.Chest) >= c_save and c_chest == 2)
		{
			c_save--;
		}
		else if (c_save > 1 and ds_list_size(global.Chest) < c_save and c_chest == 2)
		{
			c_save = ds_list_size(global.Chest);
		}
		else
		{
			c_save = 9;
		}
	}
	else if ( keyboard_check_pressed( vk_down ) )
	{
		audio_play_sound(snd_FightSelect, 1, false);
		if (ds_list_size(global.Pocket) > c_save and c_chest == 1)
		{
			c_save++;
		}
		else if (ds_list_size(global.Pocket) == c_save and c_chest == 1)
		{
			c_save = 9;
		}
		else if (ds_list_size(global.Chest) > c_save and c_chest == 2)
		{
			c_save++;
		}
		else if (ds_list_size(global.Chest) == c_save and c_chest == 2)
		{
			c_save = 9;
		}
		else
		{
			c_save = 1;
		}
	}
	else if ( keyboard_check_pressed( vk_left ) or keyboard_check_pressed( vk_right ) )
	{
		audio_play_sound(snd_FightSelect, 1, false);
		if (c_chest == 1)
		{
			if ( (ds_list_size(global.Chest) > 0 and c_chest == 1 and ds_list_size(global.Chest) >= c_save )  or (c_save == 9) )
			{
				c_chest = 2;
			}
			else if (ds_list_size(global.Chest) <= c_save and ds_list_size(global.Chest) > 0)
			{
				c_chest = 2;
				c_save = ds_list_size(global.Chest);
			}
		}
		else
		{
			if ( (ds_list_size(global.Pocket) > 0 and c_chest == 2 and ds_list_size(global.Pocket) >= c_save ) or (c_save == 9) )
			{
				c_chest = 1;
			}
			else if (ds_list_size(global.Pocket) <= c_save and ds_list_size(global.Pocket) > 0)
			{
				c_chest = 1;
				c_save = ds_list_size(global.Pocket);
			}
		}
	}
	else 
	{
		if (keyboard_check_pressed( ord("Z") ) )
		{
			if (c_save < 9)
			{
				if (c_chest == 1 )
				{
					if (!ds_list_size(global.Pocket) == 0)
					{
						var selected_item = global.Pocket[| c_save - 1];
						audio_play_sound(snd_FightSelect, 1, false);
						// put into the chest
						ds_list_delete(global.Pocket, c_save - 1);
						ds_list_add(global.Chest, selected_item);
					}
				}
				else if (c_chest == 2 )
				{
					if (!ds_list_size(global.Chest) == 0)
					{
						var selected_item = global.Chest[| c_save - 1];
						audio_play_sound(snd_FightSelect, 1, false);
						// put into the pocket
						ds_list_delete(global.Chest, c_save - 1);
						ds_list_add(global.Pocket, selected_item);
					}
				}
			}
			else if (c_chest == 1)
			{
				if (ds_list_size(global.Chest) > 0)
				{
					audio_play_sound(snd_FightSelect, 1, false);
					for (var i = ds_list_size(global.Chest) - 1; i >= 0; i--)
					{
						var selected_item = global.Chest[| i];
						// put into the chest
						ds_list_delete(global.Chest, i);
						ds_list_add(global.Pocket, selected_item);
					}
				}
				else
				{
					audio_play_sound(snd_FightSelect, 1, false);
					for (var i = ds_list_size(global.Pocket) - 1; i >= 0; i--)
					{
						var selected_item = global.Pocket[| i];
						// put into the chest
						ds_list_delete(global.Pocket, i);
						ds_list_add(global.Chest, selected_item);
					}
				}
			}
			else if (c_chest == 2)
			{
				audio_play_sound(snd_FightSelect, 1, false);
				with (obj_Chara) 
				{
					state = PLAYER_STATE.FREE;
					image_speed = 0;     // Stop animation
					image_index = 0;     // Reset frame
				}
				chest = false;
				c_chest = 1;
			}
		}
	}
}

/*
if (instance_place(x, y, obj_Chara) and keyboard_check_pressed( ord("Z") ) )
{
    if (!chest)
	{
		if (c_save != 9)
		{
			audio_play_sound(snd_FightSelect, 1, false);
			obj_Chara.state = PLAYER_STATE.LOCKED;
			chest = true;
			c_save = 9;
			c_chest = 1;
		}
		else
		{
			c_save = 1;
		}
	} 
}
*/