if (keyboard_check_pressed(vk_enter)) 
{
	room_goto(room_Fight);
	audio_stop_sound(snd_Rain);
}

if (snow_intro)
{
	obj_DialogueBox.dialogue = true;
	obj_DialogueBox.dialogue_text = 
	[
		"* ...",
		"* after all of this, you gotta find a place to rest.."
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
				"* you made it.",
				"* after so long, we finally meet again.",
				"* ...",
				"* y'now, he was the last person i suspected to do this.",
				"* ...",
				"* i change my mind.",
				"* gimmie some space, wouldja?", // 8, now walk forward
				"* what are-", //9
				"* oh. ", //10
				"* i get it now.", //11
				"* you're the one.. ", //12
				"* ...", //13
				"* ahem", //14
				"* Human!", //15
				"* If you take one more step, i will have to take you to miss alphys myself!", //16
				"* And I-", //17
				"* ...", //18
				"* Well.", //19
				"* you give me no other choise.", //20
			];
			obj_DialogueBox.typing_speed = 0.4;
			if(obj_DialogueBox.current_line <= 12)
			{		
				obj_DialogueBox.sprite_dialogue = asset_get_index(spr_None);
			}
			else
			{
				obj_DialogueBox.sprite_dialogue = asset_get_index(spr_SansDialogue);
				obj_DialogueBox.spr_scale = 2;
			}
			obj_DialogueBox.sound_dialogue = asset_get_index(snd_SansDialogue);
			
			if(obj_DialogueBox.current_line == 7){
				PapyrusIndexSnowdin = 21;
			}
			else if(obj_DialogueBox.current_line == 8){
				PapyrusIndexSnowdin = 25;
				obj_Chara.target_y = 105;
				obj_Chara.target_x = obj_Chara.x;
				obj_Chara.auto_move = true;
				obj_Chara.auto_speed = 1;
				
				if (obj_Chara.y <= 105)
				{
					obj_DialogueBox.skip = true;
				}
			}
			else if(obj_DialogueBox.current_line == 16)
			{
				obj_Chara.target_y = 90;
				obj_Chara.target_x = obj_Chara.x;
				obj_Chara.auto_move = true;
				obj_Chara.auto_speed = 1;
				if (obj_Chara.y <= 90)
				{
					obj_DialogueBox.skip = true;
				}
			}
			
			if(obj_DialogueBox.current_line >= 19)
			{
				if (keyboard_check_pressed( ord("Z") ))
				{
					obj_DialogueBox.ended_dialogue = true;
				}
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
				room_goto(room_Fight);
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