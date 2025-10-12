if (control)
{
	// keyboard movement

	var velocity = global.SoulSpeed;
	if (keyboard_check(vk_left) || keyboard_check(ord("A")) )
	{
		x = x - velocity;
	}
	if (keyboard_check(vk_right) || keyboard_check(ord("D")) )
	{
		x = x + velocity;
	}
	if (keyboard_check(vk_up) || keyboard_check(ord("W")) )
	{
		y = y - velocity;
	}
	if (keyboard_check(vk_down) || keyboard_check(ord("S")) )
	{
		y = y + velocity;
	}

	// gamepad movement
	if gamepad_id > -1
	{
	    var _h = gamepad_axis_value(gamepads[0], gp_axislh);
	    var _v = gamepad_axis_value(gamepads[0], gp_axislv);
	    x += _h * velocity;
	    y += _v * velocity;
	}
}
