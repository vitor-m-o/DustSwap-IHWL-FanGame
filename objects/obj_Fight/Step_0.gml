if (keyboard_check( ord("C") ) )
{
	global.PlayerHP -= 1;
}

if (keyboard_check_pressed(ord("F"))) 
{
	if (global.defense < 3)
	{
		global.defense += 1;
	}
}

//dev temporary test thingy

if (global.PlayerHP <= 0)
{
	audio_stop_all();
	room_goto(rm_GameOver);
}

if (player_turn)
{
	if (select)
	{
		obj_Soul.control = false;
		obj_Soul.image_alpha = 1;
	
		if ( keyboard_check_pressed( ord("Z") ) )
		{
			if (c == 1) // FIGHT
			{
				fight = true; 
				select = false;
				c3 = 0;
			}
			
			if (c == 2) //ACT
			{
				act = true; 
				select = false;
				c = 1; 
				c2 = 1;
			}
			
			if (c == 3) //ITEM
			{
				item = true;
				select = false;
				c = 1; 
				c2 = 1;
			}
			
			if (c == 4)  //MERCY
			{
				mercy = true;
				select = false;
				c = 1;
			}
		}
	
		if (keyboard_check_pressed(vk_right) )
		{
			if (c == 1) c = 2;	else if (c == 2) c = 3; else if (c == 3) c = 4; else c = 1;
			audio_play_sound(snd_FightSelect, 1, false);
		}
		else if (keyboard_check_pressed(vk_left) )
		{
			if (c == 1) c = 4;	else if (c == 2) c = 1; else if (c == 3) c = 2; else c = 3;
			audio_play_sound(snd_FightSelect, 1, false);
		}
	}
	else if (fight)
	{
		if (!attack and keyboard_check_pressed(ord("Z"))) 
		{
			attack = true;
		}
		else if (attack and keyboard_check_pressed(ord("Z")) )
		{
			hit = true;
		}
		
		if (keyboard_check_pressed(ord("X")))
		{
			fight = false;
			select = true;
		}
	}
	else if (act)
	{
		if (acted != 0)
		{
			if (!text_complete) 
			{
				text_index += typing_speed;
				
				if (text_index >= string_length(global.Act[|acted-1].action1)) 
				{
					text_index = string_length(global.Act[|acted-1].action1);
					text_complete = true;
				}
				//audio_sound_gain(snd_PapyrusDialogue, 1, 0);
				//audio_play_sound(snd_PapyrusDialogue, 1, false);
			}
			else
			{
				if (keyboard_check_pressed( ord("Z") ) )
				{
					player_turn = false;
					act = false;
					acted = 0;
					text_index = 0;
					text_complete = false;
					select = true;
				}
			}
			
		}
		else
		{
			if (keyboard_check_pressed( ord("X") )) 
			{
				act = false;
				acted = 0;
				text_index = 0;
				text_complete = false;
				select = true;
				c = 2;
			}
				
			if (keyboard_check_pressed( ord("Z") ) )
			{
				if (ds_list_size(global.Act) > 0) {
					if (c == 1 and c2 == 1) 
					{
						acted = 1;
					}
				}

				if (ds_list_size(global.Act) > 1) {
					if (c == 2 and c2 == 1)
					{
						acted = 2;
					}
				}

				if (ds_list_size(global.Act) > 2) {
					if (c == 1 and c2 == 2) 
					{
						acted = 3;
					}
				}
	
				if (ds_list_size(global.Act) > 3) {
					if (c == 2 and c2 == 2) 
					{
						acted = 4;
					}
				}
			}
		}
		
		if (keyboard_check_pressed(vk_right))
		{
			if (c == 1) 
			{
				if (c2 == 1)
				{
					if (ds_list_size(global.Act) > 1)
					{
						c = 2;
					}
				}
				else
				{
					if (ds_list_size(global.Act) > 3)
					{
						c = 2;
					}
				}
			}
			else 
			{
				c = 1;
				c2 = 1;
			}
		}
		else if (keyboard_check_pressed(vk_left) )
		{
			if (c == 1) 
			{
				if (c2 == 1)
				{
					if (ds_list_size(global.Act) > 1) c = 2;
				}
				else
				{
					if (ds_list_size(global.Act) > 3) c = 2;
				}
			}
			else 
			{
				c = 1;
			}
		}
		else if (keyboard_check_pressed(vk_up))
		{
			if (c2 == 1) 
			{
				if (ds_list_size(global.Act) > 2 and c == 1)
				{
					c2 = 2;
				}
				else if (ds_list_size(global.Act) > 3 and c == 2)
				{
					c2 = 2;
				}
			}
			else 
			{
				c2 = 1;
			}
		}
		else if (keyboard_check_pressed(vk_down) )
		{
			if (c2 == 1) 
			{
				if (ds_list_size(global.Act) > 2 and c == 1)
				{
					c2 = 2; 
				}
				else if (ds_list_size(global.Act) > 3 and c == 2)
				{
					c2 = 2; 
				}
			}
			else 
			{
				c2 = 1;
			}
		}
	}
	else if (item)
	{
		if (!ds_list_size(global.Pocket) > 0)
		{
			if (keyboard_check_pressed( ord("Z") ) )
			{
				item = false;
				select = true;
				c = 3;
			}
		}
		else
		{
			if (interaction_step == 1)
			{
				if (keyboard_check_pressed( ord("X") )) 
				{
					item = false;
					select = true;
					c = 3;
				}
			}
		
			if (keyboard_check_pressed( ord("Z") ) && interaction_step == 1)
			{	
				text_complete = false;
				
				if (page == 1)
				{
					if (ds_list_size(global.Pocket) > 0) {
						if (c == 1 and c2 == 1) 
						{
							item_number = 0;
						}
					}

					if (ds_list_size(global.Pocket) > 1) {
						if (c == 2 and c2 == 1)
						{
							item_number = 1;
						}
					}

					if (ds_list_size(global.Pocket) > 2) {
						if (c == 1 and c2 == 2) 
						{
							item_number = 2;
						}
					}
	
					if (ds_list_size(global.Pocket) > 3) {
						if (c == 2 and c2 == 2) 
						{
							item_number = 3;
						}
					}
				}
				else
				{
					if (ds_list_size(global.Pocket) > 4) {
						if (c == 1 and c2 == 1) 
						{
							item_number = 4;
						}
					}

					if (ds_list_size(global.Pocket) > 5) {
						if (c == 2 and c2 == 1)
						{
							item_number = 5;
						}
					}

					if (ds_list_size(global.Pocket) > 6) {
						if (c == 1 and c2 == 2) 
						{
							item_number = 6;
						}
					}
	
					if (ds_list_size(global.Pocket) > 7) {
						if (c == 2 and c2 == 2) 
						{
							item_number = 7;
						}
					}
				}
				global.PlayerHP += global.Pocket[|item_number].heal;
				if (c == 2)
				{
					c = 1;	
				}
				else
				{
					if (c2 == 2)
					{
						c2 = 1;
						c = 2;
					}
					else 
					{
						if (page == 2)
						{
							if (ds_list_size(global.Pocket) < 5 )
							{
								page = 1;
							}
						}
					}
				}
				interaction_step = 2;
				//io_clear();
				//player_turn = false;
			}
			else if (interaction_step == 2)
			{
				obj_Soul.image_alpha = 0;
				if (!text_complete) 
				{
					text_index += typing_speed;
				
					if (text_index >= string_length(global.Pocket[|item_number].info)) 
					{
						text_index = string_length(global.Pocket[|item_number].info);
						text_complete = true;
					}
					audio_sound_gain(snd_PapyrusDialogue, 1, 0);
					audio_play_sound(snd_PapyrusDialogue, 1, false);
				}
				else
				{
					if (keyboard_check_pressed( ord("Z") ) )
					{
						ds_list_delete(global.Pocket, item_number);
						obj_Soul.image_alpha = 1;
						item_number = 0;
						interaction_step = 1;
						player_turn = false;
						text_index = 0;
						text_complete = false;
						select = true;
					}
				}
			}
		}
		
		if (keyboard_check_pressed(vk_right))
		{
			if (c == 1) 
			{
				if (page == 1)
				{
					if (c2 == 1)
					{
						if (ds_list_size(global.Pocket) > 1)
						{
							c = 2;
						}
					}
					else
					{
						if (ds_list_size(global.Pocket) > 3)
						{
							c = 2;
						}
					}
				}
				else if (page == 2)
				{
					if (c2 == 1)
					{
						if (ds_list_size(global.Pocket) > 5)
						{
							c = 2;
						}
					}
					else
					{
						if (ds_list_size(global.Pocket) > 7)
						{
							c = 2;
						}
					}
				}
			}
			else 
			{
				if (ds_list_size(global.Pocket) > 4)
				{
					if (page == 1) page = 2; else page = 1;
				}
				c = 1;
				c2 = 1;
			}
		}
		else if (keyboard_check_pressed(vk_left) )
		{
			if (c == 1) 
			{
				if (ds_list_size(global.Pocket) > 4)
				{
					if (page == 1) 
					{
						page = 2; 
						if (ds_list_size(global.Pocket) < 6 )
						{
							c = 1;
							c2 = 1;
						} 
						else if (ds_list_size(global.Pocket) < 7 )
						{
							c = 2;
							c2 = 1;
						}
						else if (ds_list_size(global.Pocket) < 8 )
						{
							c = 1;
							c2 = 2;
						}
						else
						{
							c = 2;
							c2 = 2;
						}
					}
					else page = 1;
				}
				else
				{
					if (page == 1)
					{
						if (c2 == 1)
						{
							if (ds_list_size(global.Pocket) > 1) c = 2;
						}
						else
						{
							if (ds_list_size(global.Pocket) > 3) c = 2;
						}
					}
					else
					{
						if (c2 == 1)
						{
							if (ds_list_size(global.Pocket) > 5) c = 2;
						}
						else
						{
							if (ds_list_size(global.Pocket) > 7) c = 2;
						}
					}
				}
			}
			else 
			{
				c = 1;
			}
		}
		else if (keyboard_check_pressed(vk_up))
		{
			if (c2 == 1) 
			{
				if (page == 1)
				{
					if (ds_list_size(global.Pocket) > 2 and c == 1)
					{
						c2 = 2;
					}
					else if (ds_list_size(global.Pocket) > 3 and c == 2)
					{
						c2 = 2;
					}
				}
				else
				{
					if (page == 2)
					{
						if (ds_list_size(global.Pocket) > 6  and c == 1)
						{
							c2 = 2;
						}
						else if (ds_list_size(global.Pocket) > 7  and c == 2)
						{
							c2 = 2;
						}
					}
				}
			}
			else 
			{
				c2 = 1;
			}
		}
		else if (keyboard_check_pressed(vk_down) )
		{
			if (c2 == 1) 
			{
				if (page == 1)
				{
					if (ds_list_size(global.Pocket) > 2 and c == 1)
					{
						c2 = 2; 
					}
					else if (ds_list_size(global.Pocket) > 3 and c == 2)
					{
						c2 = 2; 
					}
				}
				else
				{
					if (ds_list_size(global.Pocket) > 6 and c == 1)
					{
						c2 = 2; 
					}
					else if (ds_list_size(global.Pocket) > 7 and c == 2)
					{
						c2 = 2; 
					}
				}
			}
			else 
			{
				c2 = 1;
			}
		}
	}
	else if (mercy)
	{
		if (keyboard_check_pressed( ord("X") )) 
		{
			mercy = false;
			select = true;
			c = 4;
		}
		else if (keyboard_check_pressed( ord("Z") ))
		{
			if (mercyful)
			{
			}
		}
		
		if (keyboard_check_pressed( vk_up ) or keyboard_check_pressed( vk_down) )
		{
			if (c == 1) c = 2; else c = 1;
		}
	}
}
else
{
	obj_Soul.control = true;
	
	// little dev thingy
	if (keyboard_check_pressed( ord("R") ) ) 
	{
		player_turn = true;
		select = true;
	}
}
	
if (global.PlayerHP > global.PlayerMaxHP)
{
	global.PlayerHP = global.PlayerMaxHP;
}

if (player_turn != last_turn && !player_turn)
{
	turn++;
	show_debug_message("Actual turn: " + string(turn) );
}

last_turn = player_turn;