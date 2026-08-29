/*
if (x < obj_BulletBoard.border_l or !obj_Soul.control) {
    instance_destroy();
}
*/

switch (state)
{
    case TYPE_MID_BONE.NORMAL:
        //...
        break;
                
    case TYPE_MID_BONE.LEFT:
        x = x - velocity;
		y = start_y;
        break;
		
    case TYPE_MID_BONE.RIGHT:
        x = x + velocity;
		y = start_y;
        break;
                
    case TYPE_MID_BONE.WAVE_LEFT:
        x = x - velocity;
		y = random_range(start_y - 2, start_y + 2);
        break;
		
    case TYPE_MID_BONE.WAVE_RIGHT:
        x = x + velocity;
		y = random_range(start_y - 2, start_y + 2);
        break;
}