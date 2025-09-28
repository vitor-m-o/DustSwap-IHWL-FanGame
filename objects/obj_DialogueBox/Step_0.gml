if (dialogue) {
	obj_Chara.control = false;
	if (!text_complete) {
		text_index += typing_speed;
    
		if (text_index >= string_length(dialogue_text[current_line])) 
		{
			text_index = string_length(dialogue_text[current_line]);
			text_complete = true;
		}
		audio_sound_gain(sound_dialogue, 1, false);
		audio_play_sound(sound_dialogue, 1, false);
	}

	if (text_complete && keyboard_check_pressed( ord("Z") ) ) 
	{
		if (current_line < array_length(dialogue_text) - 1) {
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
		typing_speed = 0.5;
	}
	
	if (current_line == array_length(dialogue_text) ) {
		if (c_l_t == 0)
		{
			last_time_two = current_time + 1500;
			last_time = current_time + 300;
			c_l_t = 1;
		}
		dialogue = false;
		ended_dialogue = true;
	}
}
