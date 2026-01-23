if (dialogue) {
	obj_Chara.control = false;
	if (!text_complete && can_type) {
		if (keyboard_check_pressed( ord("X") ) )
		{
			text_index = string_length(dialogue_text[current_line]);
			text_complete = true;
		}
		text_index += typing_speed;
    
		if (text_index >= string_length(dialogue_text[current_line])) 
		{
			text_index = string_length(dialogue_text[current_line]);
			text_complete = true;
		}
		audio_sound_gain(sound_dialogue, 1, false);
		audio_play_sound(sound_dialogue, 1, false);
	}

	if (text_complete && ((keyboard_check_pressed( ord("Z") ) && can_continue) || skip)) 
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
else
{
	sprite_dialogue = spr_TemmieDialog; // default
	sound_dialogue = snd_noise; // default
	ended_dialogue = false;

	dialogue = false;
	dialogue_text = [
	    ".",
	];
	typing_speed = 0.2;

	current_line = 0;
	text_index = 0;
	text_complete = false;
	last_animation = 0;
	last_time_two = 0;
	c = 0;
	last_time = 0;
	c_l_t = 0;   
	sound_music=0.4

	spr_scale = 2;

	can_continue = true;
	can_type = true;

	text_width = 550; // without dialogue sprite
	text_width = 400; // with dialogue sprite

	x_text = 180;

	skip = false;
}

skip = false;