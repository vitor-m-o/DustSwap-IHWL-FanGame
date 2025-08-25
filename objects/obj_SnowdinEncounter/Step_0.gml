if (keyboard_check_pressed(vk_enter)) 
{
	room_goto(room_Fight);
	audio_stop_sound(snd_Cold);
}

if (collision_rectangle(obj_Chara.x, obj_Chara.y, x+32, y+32, obj_FightCollision, false, true)) {
	dialogue = true;
}

if (dialogue)
{
	obj_Chara.c = 10;
	obj_Chara.control = false;
	obj_Camera.camera_follow = false;
	if (c == 1)
	{
		if (current_time > last_time)
		{
			if (obj_Camera.x < 380)
			{
				obj_Camera.x++
			}	
			else if (obj_Camera.x >= 38
			)
			{
				last_time = current_time + 500;
				c = 2;
			}
			
			obj_Camera.y = lerp(obj_Camera.y, 320, 0.05);
		
		}
	}
	else if (c == 2)
	{
		if (PapyrusIndexSnowdin < 2)
		{
			if (current_time > last_time)
			{
				PapyrusIndexSnowdin++;
				last_time = current_time + 1000;
			}
		}
	}
}
else
{
	last_time = current_time + 500;
}


if (collision_rectangle(obj_Chara.x, obj_Chara.y + 20, obj_Chara.x + 15, obj_Chara.y + 50, obj_SaveStar, false, true) and keyboard_check_pressed( ord("Z") ) and !save_animation )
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
				obj_Chara.control = true;
				chest = false;
				c_chest = 1;
			}
		}
	}
}

if (collision_rectangle(obj_Chara.x, obj_Chara.y + 20, obj_Chara.x + 15, obj_Chara.y + 50, obj_Chest, false, true) and keyboard_check_pressed( ord("Z") ) )
{
    if (!chest)
	{
		if (c_save != 9)
		{
			audio_play_sound(snd_FightSelect, 1, false);
			obj_Chara.control = false; 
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


// snow
if (dialogue) {
	if (current_time > last_time_three)
	{
		snow_alpha += 0.05 ; 
		last_time_three = current_time + 50;
	}
}