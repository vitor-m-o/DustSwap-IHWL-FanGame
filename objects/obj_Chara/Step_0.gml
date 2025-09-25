// keyboard movement

// dev time little tricky
if (keyboard_check( ord("D") ) )
{
	velocity = 4;
}
else
{
	velocity = 1;
}

if (control)
{
	if (keyboard_check(vk_left))
	{
		if (!place_meeting(x - velocity, y, obj_Collision))
		{
			x = x - velocity;
			if (current_time > last_time)
			{
				if (c < 9 and c > 7)
				{
					if (current_time > last_time)
					{
						c++;
						last_time = current_time + 160;
					}
				}
				else
				{
					c = 8;
				}
				last_time = current_time + 160;
			}
		}
	}
	if (keyboard_check(vk_right))
	{
		if (!place_meeting(x + velocity, y, obj_Collision))
		{
			x = x + velocity;
			if (current_time > last_time)
			{
				if (c < 11 and c > 9)
				{
					if (current_time > last_time)
					{
						c++;
						last_time = current_time + 160;
					}
				}
				else
				{
					c = 10;
				}
				last_time = current_time + 160;
			}
		}
	}
	if (keyboard_check(vk_up))
	{
		if (!place_meeting(x, y - velocity, obj_Collision))
		{
			y = y - velocity;
			if (current_time > last_time)
			{
				if (c < 7 and c > 3)
				{
					if (current_time > last_time)
					{
						c++;
						last_time = current_time + 160;
					}
				}
				else
				{
					c = 4;
				}
				last_time = current_time + 160;
			}
		}
	}
	if (keyboard_check(vk_down))
	{
		if (!place_meeting(x, y + velocity, obj_Collision))
		{
			y = y + velocity;
				if (c < 3 and c > -1)
				{
					if (current_time > last_time)
					{
						c++;
						last_time = current_time + 160;
					}
				}
				else
				{
					if (current_time > last_time)
					{
						c = 0;
						last_time = current_time + 160;
					}
				}
		}
	}

if (!keyboard_check(vk_down) and !keyboard_check(vk_up) and !keyboard_check(vk_right) and !keyboard_check(vk_left) )
{
	if (c < 3 and c >= 0)
	{
		c = 0;
		
	}
	else if (c < 7 and c > 3)
	{
		c = 4;
	}
	else if (c < 9 and c > 7)
	{
		c = 8;
	}
	else if (c < 11 and c > 9)
	{
		c = 10;
	}
}

}

// animation
image_index = c;


// gamepad movement
if gamepad_id > -1
{
    var _h = gamepad_axis_value(gamepads[0], gp_axislh);
    var _v = gamepad_axis_value(gamepads[0], gp_axislv);
    x += _h * velocity;
    y += _v * velocity;
}


