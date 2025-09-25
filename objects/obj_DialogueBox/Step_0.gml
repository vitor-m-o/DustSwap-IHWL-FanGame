//Hate. Let me tell you how much I've come to hate you since I began to live.
//There are 387.44 million miles of printed circuits and wafer thin layers that fill my complex. 
//If the word hate was engraved on each natrum of those hundreds of millions of miles, 
//it would not equal 11 billionth of the hate I feel for humans at this micro instant for you. Hate hate.
if (instance_exists(obj_SnowdinEncounter)) {

if (obj_SnowdinEncounter.dialogue)
{
	if (sound_music > 0.4)
	{
		sound_music -= 0.05;
	}
	audio_sound_gain(snd_Cold, 0.5, 0);
	
	if (obj_SnowdinEncounter.PapyrusIndexSnowdin == 2)
	{
		if (current_time > last_time)
		{
			if (!text_complete) {
			    text_index += typing_speed;
    
			    if (text_index >= string_length(dialogue[current_line])) 
				{
			        text_index = string_length(dialogue[current_line]);
			        text_complete = true;
			    }
				audio_sound_gain(snd_PapyrusDialogue, 1.8, 0);
				audio_play_sound(snd_PapyrusDialogue, 1, false);
			}

			if (text_complete && keyboard_check_pressed( ord("Z") ) ) 
			{
		        if (current_line < array_length(dialogue) - 1) {
		            current_line += 1;
		            text_index = 0;
		            text_complete = false;
		        } 
		        else {
		            current_line += 1; 
		        }
			}

			if (keyboard_check_pressed( ord("X") ) ) 
			{
					typing_speed = 100;
			}
			else
			{
				if(keyboard_check_released( ord("X") ) ) {
				typing_speed = 0.5;
			}	}
	
			if (current_line == 3) {
				if (c_l_t == 0)
				{
					last_time_two = current_time + 1500;
					last_time = current_time + 300;
					c_l_t = 1;

					audio_play_sound(snd_BattleEncounter, 1, false);
					audio_stop_sound(snd_Cold);
				}
				if (current_time > last_time_two)
				{
					room_goto(room_Fight);
					instance_destroy();
				}
		    }
		}
	}
}
}

if(room=room_Tem) and (obj_Chara.wenis){
			if (current_time > last_time)
		{
			if (!text_complete) {
			    text_index += typing_speed;
    
			    if (text_index >= string_length(dialogue[current_line])) 
				{
			        text_index = string_length(dialogue[current_line]);
			        text_complete = true;
			    }
				audio_sound_gain(snd_tem5, 1.3, 0);
				audio_play_sound(snd_tem5, 1, false,);
			}

			if (text_complete && keyboard_check_pressed( ord("Z") ) ) 
			{
		        if (current_line < array_length(dialogue) - 1) {
		            current_line += 1;
		            text_index = 0;
		            text_complete = false;
		        } 
		        else {
		            current_line += 1; 
		        }
			}
			
			// PUT IN PAPYRUS DIALOG
			if (keyboard_check_pressed( ord("X") ) ) 
			{
					typing_speed = 100;
			}
			else
			{
				if(keyboard_check_released( ord("X") ) ) {
				typing_speed = 0.5;
			}	}
	
			if (current_line == 4) {
				if (c_l_t == 0)
				{
					last_time_two = current_time + 1500;
					last_time = current_time + 300;
					c_l_t = 1;
				}

				if (current_time > last_time_two)
				{
					room_goto(room_FightTem);
					instance_destroy();
				}
		    }
		}
}