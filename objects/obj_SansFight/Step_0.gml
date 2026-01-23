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
    } else {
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
		last_time = current_time + 10;
	}
}

// Swings
//head_swing = sin(animation_time) * 0.5;
var t = sin(animation_time);


if (t > 0) {
    head_swing = t * 2;
	//torso_swing = t * 0.5;
	//arms_swing = t * 0.8;
	//coat_thing_swing = t * 0.3;
} else {
    head_swing = t * 0.8;
	//torso_swing = t * 1.5
	//arms_swing = t * 2;
}


//arm_swing = sin(animation_time) * 10;
detail_swing = sin(animation_time + pi + 0.5) * 5;