if (!obj_Fight.player_turn) {
    obj_Fight.image_alpha = 0;
	
    switch (step)
    {
        case STEPS.SET:
			var attack_manager = instance_create_layer(0,0, "Controllers", attack_sequence[obj_Fight.turn]);
			//var attack_manager = instance_create_layer(0,0, "Controllers", attack_sequence[0]); // TEST
			step = STEPS.RUN;
            break;
                
        case STEPS.RUN:
            if (obj_Fight.attack_finished)
			{
				step = STEPS.END;
			}
            break;
                
        case STEPS.END:
			with (obj_Bullet_Parent)
			{
				instance_destroy();
			}
	        obj_Fight.select = true;
			obj_Fight.player_turn = true;
			step = STEPS.SET;
			obj_Fight.attack_finished = false;
	        obj_Soul.control = false;
	        obj_Fight.image_alpha = 1;
            break;
    }
}

animation_time += 0.1;

if (obj_Slash.image_alpha == 1)
{
	if (sprite_index != spr_SansMiss) {
        sprite_index = spr_SansMiss;
        image_index = 0; 
    }
	sprite_index = spr_SansMiss;
	move_x = lerp(move_x, -170, 0.15);
}
else if (obj_Fight.waiting_animation_miss)
{
	if (sprite_index != spr_SansRecover) {
        sprite_index = spr_SansRecover;
        image_index = 0; 
    }
}
else
{
	if (sprite_index != spr_SansHead) {
        sprite_index = spr_SansHead;
        image_index = 0; 
    }
	move_x = lerp(move_x, -20, 0.15);
}

miss_offset = [- 75 + move_x, - 135 + move_y];
rec_offset = [- 150 + move_x, - 185 + move_y];
head_offset = [- 5 + move_x, - 60 + move_y];
torso_offset = [0 + move_x, 0 + move_y];
legs_offset = [0 + move_x, 0 + move_y];
detail = [10 + move_x, 22 + move_y];