
if (!bone_type == TYPE.EDITOR)
{
	if (x < obj_BulletBoard.border_l || x > obj_BulletBoard.border_r || !obj_Soul.control) {
	    instance_destroy();
	}
}

image_yscale = bone_scale;

switch (bone_type)
{
	case TYPE.EDITOR:
	
		if (!finish)
		{
			if (replace)
			{
				selected = false;
				replace = false;
			}
			
			if (remove)
			{
				remove = false;
				instance_destroy();
			}
			
			if (!selected)
			{
				x = mouse_x;
				y = mouse_y;
			}
			else
			{
			
			}
		
			if (mouse_check_button_pressed(mb_left) && !selected)
			{
				selected = true;
				x = mouse_x;
				y = mouse_y;
			}
		}
		else
		{
			if (obj_AttackEditor.cursor_time > time + 30 || obj_AttackEditor.cursor_time < time - 30)
			{
				image_alpha = 0;
			}
			else
			{
				image_alpha = 1;
			}
		}
		
		break;
}

switch (state)
{	
    case DIRECTION.NORMAL:
        //...
        break;
                
    case DIRECTION.LEFT:
        x = x - velocity;
		y = start_y;
        break;
		
    case DIRECTION.RIGHT:
        x = x + velocity;
		y = start_y;
        break;
                
    case DIRECTION.WAVE_LEFT:
        x = x - velocity;
		y = random_range(start_y - 2, start_y + 2);
        break;
		
    case DIRECTION.WAVE_RIGHT:
        x = x + velocity;
		y = random_range(start_y - 2, start_y + 2);
        break;
	
	case DIRECTION.EDITOR:
		x = mouse_x;
		y = mouse_y;
		break;
}