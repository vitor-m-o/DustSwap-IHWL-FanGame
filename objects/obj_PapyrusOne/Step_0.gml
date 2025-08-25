
head_offset = [10 + move_x, 20 + move_y];
body_offset = [0 + move_x, 0 + move_y];
armL_offset = [-25 + move_x, 8 + move_y];
armR_offset = [25 + move_x, 10 + move_y];
legs_offset = [0 + move_x, 60 + move_y];
legs_offset = [0 + move_x, 60 + move_y];
detail = [move_x + 10, 10 + move_y + 12];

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
    head_swing = t * 1.5;
	torso_swing = t * 0.5;
	arms_swing = t * 0.3;
	coat_thing_swing = t * 0.3;
} else {
    head_swing = t * 0.5;
	torso_swing = t * 1.5
	arms_swing = t * 1.3;
}

//arm_swing = sin(animation_time) * 10;
detail_swing = sin(animation_time + pi + 0.5) * 5;