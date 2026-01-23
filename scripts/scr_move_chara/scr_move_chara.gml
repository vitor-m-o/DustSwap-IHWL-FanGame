function scr_move_chara(_target_x, _target_y, _speed)
{
	with (obj_Chara) 
	{
		state = PLAYER_STATE.CUTSCENE;
		target_y = _target_y;
		target_x = _target_x;
		auto_speed = _speed;
		auto_move = true;
		move_step = 1;
	}
}