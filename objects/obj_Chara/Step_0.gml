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

if (state == PLAYER_STATE.FREE)
{
	control = true;
	interact = true;
}
else if (state == PLAYER_STATE.BUSY)
{
	control = true;
	interact = false;
}
else if (state == PLAYER_STATE.LOCKED)
{
	control = false;
	interact = false;
}
else if (state == PLAYER_STATE.CUTSCENE)
{
	control = false;
	interact = true;
	
	if (auto_move)
	{
		switch (move_step)
		{
			case 1:
				if (x != target_x)
				{
					if (x > target_x)
					{
						move = "left";
						move_step = 2;
					}
					else
					{
						move = "right";
						move_step = 2;
					}
				}
				
				if (y != target_y)
				{
					if (y > target_y)
					{
						move = "up";
						move_step = 2;
					}
					else
					{
						move = "down";
						move_step = 2;
					}
				}
				break;
				
			case 2:
				switch (move)
				{
					case "left":
						if (x < target_x)
						{
							x = target_x;
							move = "idle";
							move_step = 3;
						}
						break;
					case "right":
						if (x > target_x)
						{
							x = target_x;
							move = "idle";
							move_step = 3;
						}
						break;
					case "up":
						if (y < target_y)
						{
							y = target_y;
							move = "idle";
							move_step = 3;
						}
						break;
					case "down":
						if (y > target_y)
						{
							y = target_y;
							move = "idle";
							move_step = 3;
						}
						break;
				}
				break;
			case 3:
				move = "idle";
				move_step = 1;	
				if (x == target_x && y == target_y)
				{
					auto_move = false;	
				}
				break;
		}
	}
}

if (control)
{
	if (keyboard_check(vk_left))
	{
		move = "left";
	}
	else if (keyboard_check(vk_right))
	{
		move = "right";
	}
	else if (keyboard_check(vk_up))
	{
		move = "up";
	}
	else if (keyboard_check(vk_down))
	{
		move = "down";
	}
	else if (!keyboard_check(vk_down) and !keyboard_check(vk_up) and !keyboard_check(vk_right) and !keyboard_check(vk_left) )
	{
		move = "idle";
	}
}

if (move == "left" || (keyboard_check(vk_left) && control) )
{
	if (!instance_place(x - 1, y, obj_coll_Wall))
	{
		x = x - velocity;
		if (current_time > last_time)
		{
			if (c < 11 and c > 7)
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
if (move == "right" || (keyboard_check(vk_right) && control) )
{
	if (!place_meeting(x + velocity, y, obj_coll_Wall))
	{
		x = x + velocity;
		if (current_time > last_time)
		{
			if (c < 15 and c > 11)
			{
				if (current_time > last_time)
				{
					c++;
					last_time = current_time + 160;
				}
			}
			else
			{
				c = 12;
			}
			last_time = current_time + 160;
		}
	}
}
if (move == "up" || (keyboard_check(vk_up) && control) )
{
	if (!place_meeting(x, y - velocity, obj_coll_Wall))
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
if (move == "down" || (keyboard_check(vk_down) && control) )
{
	if (!place_meeting(x, y + velocity, obj_coll_Wall))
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

if (move == "idle")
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

// animation
image_index = c;
depth = -y;

x_interact = x + 1;
y_interact = y + 1;

if (place_meeting(x_interact, y_interact, obj_interact_father) )
{
	var something_interacted = instance_place(x_interact, y_interact, obj_interact_father);
	
	if (something_interacted != noone)
	{
		with (something_interacted)
	    {
	        event_user(0); 
	    }
	}
}

if (place_meeting(x_interact, y_interact, obj_interact_father) )
{
}