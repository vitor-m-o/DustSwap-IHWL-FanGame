if (dialog){
	obj_Fight.player_turn = false;
	obj_Soul.control = false;
	if (!obj_DialogueBox_fight.ended_dialogue)
	{
		obj_DialogueBox_fight.dialogue = true;
		obj_DialogueBox_fight.dialogue_text = 
		[
			"HoI!!!",
			"Dis is....",
			"Da BaTTle Syztem!",
			"Try moving!! ",
			"Yu Shuld be able to \nm0ve dAt Heart!",
			"WaT is dat heart?\nDAT is yur sole! \nDa very Culmination \nof yuor being!!",
		];
		if (keyboard_check( ord("X") ) ) 
				{
						obj_DialogueBox_fight.typing_speed = 100;
				}
				
				else
				
				{
					obj_DialogueBox_fight.typing_speed = 0.3;
				}

		obj_DialogueBox_fight.sprite_dialogue = asset_get_index(spr_TemFaceBattle);
		obj_DialogueBox_fight.sound_dialogue = asset_get_index(snd_TemVoice);
		}
}
if (obj_DialogueBox_fight.current_line == 4) and (interact_1) {
	obj_Soul.control = true;
	obj_DialogueBox_fight.pause = true;
	alarm[1]=100;
	interact_1=false; //reason for existence: because this is step, it constantly checks if this exists, so it will never continue. thats why you must disable this to continue the dialog as its the way of checking, "hmm, am i really paused? or am i trapped in a forever loop?"
}

if (obj_Soul.control) {
    obj_Fight.image_alpha = 0;
    
    if (current_attack_index < array_length(attack_sequence)) {
        
        var attack_data = attack_sequence[current_attack_index];
        var attack_script = attack_data[0];

        switch(attack_script) {
            case scr_bone_attack:
                var _speed = attack_data[1];
                var duration = attack_data[2];
                scr_bone_attack(self, _speed, duration);
                break;
        }

        attack_timer++;
    } else if (!dialog) {
        obj_Fight.player_turn = true;
        obj_Fight.select = true;
        
        obj_Soul.control = false;
        current_attack_index = 0;
        attack_timer = 0;
        
        obj_Fight.image_alpha = 1;
    }
}

animation_time += 0.1;

if (move_x < 50)
{
	if (current_time > last_time)
	{
		move_x = move_x + 2;
		last_time = current_time + 100;
	}
}

// Swings
t = sin(animation_time);


if (t > 0) {
	head_swing = t * 1.5;
	face_swing = t * 0.8;
	hand_swing = t * 0.5;
} else {
	head_swing = t * 0.8;
	face_swing = t * 1.5;
	hand_swing = t * 2;
}
