if (keyboard_check_pressed(vk_enter)) 
{
	room_goto(room_Fight);
	audio_stop_sound(snd_Cold);
}

if (collision_rectangle(obj_Chara.x, obj_Chara.y, x+32, y+32, obj_coll_SnowPap, false, true)) {
	dialogue = true;
	
	if (current_time > last_time_dialogue and PapyrusIndexSnowdin > 1)
	{
		if (!obj_DialogueBox.ended_dialogue)
		{
		    obj_DialogueBox.dialogue = true;
		    obj_DialogueBox.dialogue_text = 
			[
				"* ...",
				"* Expecting me?",
				"* I don't think so."
			];
			obj_DialogueBox.typing_speed = 0.8;
			obj_DialogueBox.sprite_dialogue = asset_get_index(spr_PapyrusDialogue);
			obj_DialogueBox.sound_dialogue = asset_get_index(snd_PapyrusDialogue);
		}
		else
		{
			audio_pause_all();
			room_goto(room_Fight);
		}
	}
	else
	{
		last_time_dialogue = current_time + 10;
	}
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

// snow
if (dialogue) {
	if (current_time > last_time_three)
	{
		snow_alpha += 0.05 ; 
		last_time_three = current_time + 50;
	}
}