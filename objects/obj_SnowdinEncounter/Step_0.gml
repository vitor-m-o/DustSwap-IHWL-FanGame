if (keyboard_check_pressed(vk_enter)) 
{
	room_goto(rm_CutsceneSans);
	audio_stop_sound(snd_Rain);
}

if (snow_intro)
{
	obj_DialogueBox.dialogue = true;
	obj_DialogueBox.dialogue_text = 
	[
		"* ...",
		"* after all of this, you gotta find a place to rest."
	];
	obj_DialogueBox.typing_speed = 0.4;	
	obj_DialogueBox.sprite_dialogue = asset_get_index(spr_None);
	obj_DialogueBox.sound_dialogue = asset_get_index(snd_Dialogue);
	
	if(obj_DialogueBox.current_line >= 2)
	{		
		obj_DialogueBox.dialogue = false;
		snow_intro = false;
		with (obj_DialogueBox) {
			current_line = 0;    
			text_index = 0;      
			text_complete = false;
			obj_DialogueBox.ended_dialogue = false;
		}
	}
}

if (collision_fight) {
	dialogue = true;
	
	if (current_time > last_time_dialogue and c == 3)
	{
		if (!obj_DialogueBox.ended_dialogue)
		{
		    obj_DialogueBox.dialogue = true;
		    obj_DialogueBox.dialogue_text = 
			[
				"* ...",
				"* who's there?",
				"* oh... it's you.",
				"* hey kiddo, what are you doing here?",
				"* it's raining outside and... well, you should be at your home.",
				"* my bad, you don't have a house..",
				"* dont worry, you can stay at mine.", // side
				"* just wait here while i finish something.", // 8, now walk forward
				"* i wont take-", //9
				"* ..did you hear what i said?", //10
				"* i really can't have you there.", //11
				"* so please, just wait here for one moment.", //11
				"* you sure can-", //12
				"* ...i see.", //13
				"* so you're it.", //14
				" ", //15
			];
			obj_DialogueBox.typing_speed = 0.4;
			obj_DialogueBox.sound_dialogue = asset_get_index(snd_SansDialogue);
			if(obj_DialogueBox.current_line < 3)
			{		
				obj_DialogueBox.sprite_dialogue = asset_get_index(spr_None);
			}
			if(obj_DialogueBox.current_line == 3)
			{
				obj_DialogueBox.c = 2;
				obj_DialogueBox.animate = false;
				obj_DialogueBox.spr_scale = 2;
				obj_DialogueBox.sprite_dialogue = asset_get_index(spr_SansDialogue);
			}
			if(obj_DialogueBox.current_line == 4)
			{
				obj_DialogueBox.c = 3;
			}
			if(obj_DialogueBox.current_line == 5)
			{
				obj_DialogueBox.c = 4;
			}
			if(obj_DialogueBox.current_line == 6)
			{
				obj_DialogueBox.c = 2;
			}
			if(obj_DialogueBox.current_line == 7)
			{
				PapyrusIndexSnowdin = 21;
				obj_DialogueBox.c = 2;
			}
			if(obj_DialogueBox.current_line == 8)
			{
				PapyrusIndexSnowdin = 25;
				obj_Chara.target_y = 105;
				obj_Chara.target_x = obj_Chara.x;
				obj_Chara.auto_move = true;
				obj_Chara.auto_speed = 1;
				
				if (obj_Chara.y <= 105)
				{
					obj_DialogueBox.skip = true;
				}
				obj_DialogueBox.c = 2;
			}
			if(obj_DialogueBox.current_line == 9)
			{
				obj_DialogueBox.c = 5;
			}
			if(obj_DialogueBox.current_line == 10)
			{
				obj_DialogueBox.c = 3;
			}
			if(obj_DialogueBox.current_line == 11)
			{
				obj_DialogueBox.c = 2;
			}
			if(obj_DialogueBox.current_line == 12)
			{
				obj_DialogueBox.c = 2;
				obj_Chara.target_y = 90;
				obj_Chara.target_x = obj_Chara.x;
				obj_Chara.auto_move = true;
				obj_Chara.auto_speed = 1;
				if (obj_Chara.y <= 90)
				{
					obj_DialogueBox.skip = true;
				}
			}
			if(obj_DialogueBox.current_line == 13)
			{
				obj_DialogueBox.c = 3;
			}
			if(obj_DialogueBox.current_line == 14)
			{
				obj_DialogueBox.c = 6;
			}
			if(obj_DialogueBox.current_line == 15)
			{
				obj_DialogueBox.c = 6;
				obj_DialogueBox.ended_dialogue = true;
				obj_DialogueBox.visible_ui = false;
			}
		}
		else
		{
			if (c_l_t == 0)
			{
				last_time_two = current_time + 1500;
				last_time = current_time + 300;
				c_l_t = 1;
				// battle encounter sound effect
				audio_play_sound(snd_BattleEncounter, 1, false);
				audio_stop_sound(snd_Rain);
			}
			if (current_time > last_time_two)
			{
				global.RainIntensity = 0;
				audio_pause_all();
				room_goto(rm_CutsceneSans);
				instance_destroy();
			}
		}
	}
	else
	{
		last_time_dialogue = current_time + 10;
	}
}

if (dialogue)
{
	audio_sound_gain(snd_Rain, 2.5, 0);
	obj_Camera.camera_follow = false;
	with (obj_Chara) 
	{
		state = PLAYER_STATE.CUTSCENE;
	}
	
	if (c == 0)
	{
		obj_Chara.target_y = 120;
		if (obj_Chara.x > obj_SansOverEnc.x + 12 + 10 || obj_Chara.x < obj_SansOverEnc.x + 12 - 10)
		{
			obj_Chara.target_x = obj_SansOverEnc.x + 12;
		}
		else
		{
			obj_Chara.target_x = obj_Chara.x;
		}
		obj_Chara.auto_move = true;
		obj_Chara.auto_speed = 1;
		obj_Chara.move_step = 1;
		c = 1;
	}
	else if (c == 1)
	{
		if (current_time > last_time)
		{
			if (obj_Camera.y > 100)
			{
				obj_Camera.y--
				global.RainIntensity += 1;	
				part_type_alpha2(global.pt_Rain, 0.6, 0.05); 
				global.leafAlpha = 0;
			}	
			else if (obj_Camera.x >= 38)
			{
				last_time = current_time + 500;
				c = 2;
			}
			
			obj_Camera.x = lerp(obj_Camera.x, obj_SansOverEnc.x + 12, 0.05);
		
		}
	}
	else if (c == 2)
	{
		if (PapyrusIndexSnowdin != 25)
		{
			obj_Chara.c = 4;
			if (current_time > last_time)
			{
				PapyrusIndexSnowdin = 25;
				last_time = current_time + 1000;
			}
		}
		else if (PapyrusIndexSnowdin == 25)
		{
			c = 3;
		}
	}
}
else
{
	last_time = current_time + 500;
}

// snow
if (dialogue) {
	if (current_time > last_time_three)
	{
		snow_alpha += 0.05 ; 
		last_time_three = current_time + 50;
	}
}