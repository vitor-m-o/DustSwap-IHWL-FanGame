
if (mouse_check_button_pressed(mb_left) && global.attack == noone)
{
	var inst = instance_position(mouse_x, mouse_y, obj_Bullet_Parent);
    
    if (inst != noone) {
		selected_menu = true;
        global.attack = inst;
		global.attack.finish = false;
    } 
    else {
        global.attack = noone;
    }
}

if (mouse_x > x && mouse_x < x + sprite_width && mouse_y > y && mouse_y < y + sprite_height)
{
	if (mouse_check_button_pressed(mb_left))
	{
		sprite_c = 2;
		menu = !menu;
		/*
		var bone = instance_create_layer(0, 0, "Bullets", obj_Bone);
		bone.bone_type = TYPE.EDITOR;
		bone.bone_scale = 0.3
		*/
	}
	else
	{
		sprite_c = 1;
	}
}
else
{
	sprite_c = 0;
}


if (selected)
{
	selected_menu = true;
	global.attack = instance_create_layer(0, 0, "Bullets", menu_items_number[attack_selected]);
	global.attack.bone_type = TYPE.EDITOR;
	global.attack.bone_scale = 0.3
	selected = false;
}

if (selected_menu)
{
	if (edit_selected)
	{
		switch (edit_select)
		{
			case 0: //REPLACE
				global.attack.replace = true;
				break;
			case 1: //DELETE
				selected_menu = false;
				global.attack.remove = true;
				global.attack = noone;
				break;
			case 2: //FINISH
				selected_menu = false;
				global.attack.finish = true;
				global.attack.time = obj_AttackEditor.cursor_time;
				global.attack = noone;
				break;
		}
		edit_selected = false;
	}
}