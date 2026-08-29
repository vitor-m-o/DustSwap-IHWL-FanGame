if (control)
{
	if (Bullet_Board)
	{
		obj_BulletBoard.Soul_Control = true;
	}
    switch (state)
    {
        case STATE.RED:
			image_index = 0;
			// keyboard movement
			velocity = global.SoulSpeed;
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
            break;
                
        case STATE.BLUE:
			image_index = 1;
			velocity_x = global.SoulSpeed;
			
			if (keyboard_check(vk_left) || keyboard_check(ord("A")) )
			{
				x = x - velocity_x;
			}
			if (keyboard_check(vk_right) || keyboard_check(ord("D")) )
			{
				x = x + velocity_x;
			}
			
			if (blue_floor == 0)
			{
				bullet_floor = obj_BulletBoard.border_d - 8;
				velocity_y += soul_gravity;
				image_angle = 0;
			}
			else if (blue_floor == 1)
			{
				bullet_floor = obj_BulletBoard.border_u + 8;
				velocity_y -= soul_gravity;
				image_angle = 180;
			}
			
			y += velocity_y;
			
			if ((y >= bullet_floor and blue_floor == 0) or (y <= bullet_floor and blue_floor == 1))
			{
				y = bullet_floor;
				velocity_y = 0;
				touching_floor = true;
			}
			else
			{
				touching_floor = false;
			}
			
			if (((keyboard_check(vk_up) and blue_floor == 0) or (keyboard_check(vk_down) and blue_floor == 1)) && touching_floor)
			{
				if (blue_floor == 0) { velocity_y = jump_force;}
				else if (blue_floor == 1) {velocity_y = -jump_force;}
				touching_floor = false;
			}
			
			if (((keyboard_check(vk_up) and blue_floor == 0) or (keyboard_check(vk_down) and blue_floor == 1)) && !touching_floor && ((velocity_y < 0 and blue_floor == 0) or (velocity_y > 0 and blue_floor == 1)))
			{
				soul_gravity = 0.15;
			}
			else
			{
				soul_gravity = 0.4;
			}
			
            break;
	}
}

/*
var _hit_bullet = instance_place(x, y, obj_Bullet_Parent);

if (_hit_bullet != noone)
{
	if (_hit_bullet.damage_timer > 0)
	{
		if (!timer)
		{
			alarm_set(0, 100);
			timer = true;
		}
	}
}
*/
