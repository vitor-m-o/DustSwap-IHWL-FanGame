draw_set_font(fnt_Dialogue);

if (dialogue)
{
	
}

if (save)
{
	draw_set_color(c_white);
	draw_rectangle(obj_Camera.x - 82, obj_Camera.y - 42, obj_Camera.x + 82, obj_Camera.y + 22, false);
	draw_set_color(c_black);
	draw_rectangle(obj_Camera.x - 80, obj_Camera.y - 40, obj_Camera.x + 80, obj_Camera.y + 20, false);
	draw_set_color(c_white)
	if (save_animation) draw_set_color(c_yellow);
	draw_text(obj_Camera.x - 70, obj_Camera.y - 38, "CHARA");
	draw_text(obj_Camera.x - 10, obj_Camera.y - 38, "LV");
	draw_text(obj_Camera.x + 7, obj_Camera.y - 38, global.PlayerLV);
	draw_text(obj_Camera.x + 41, obj_Camera.y - 38, 60 + global.MinutesPlayed);
	draw_text(obj_Camera.x + 56, obj_Camera.y - 38, ":");
	draw_text(obj_Camera.x + 60, obj_Camera.y - 38, seconds);
	draw_text(obj_Camera.x - 70, obj_Camera.y - 18, "Snowdin Encounter");
	if (save_animation)
	{
		draw_text(obj_Camera.x - 60, obj_Camera.y + 3, "File saved.");
		if (current_time > last_time_four)
		{
			save_animation = false;
			obj_Chara.control = true; 
			save = false;
			c_save = 1;
		}
	}
	else
	{	
		if (c_save == 1) x_soul = - 70; else x_soul = + 10;
		draw_sprite_ext(spr_Soul, 0, obj_Camera.x + x_soul, obj_Camera.y + 12, 0.55, 0.55, 0, c_white, 1)
		draw_text(obj_Camera.x - 60, obj_Camera.y + 3, "Save");
		draw_text(obj_Camera.x + 20, obj_Camera.y + 3, "Return");
		seconds = (global.SecondsPlayed < 10) ? "0" + string(global.SecondsPlayed) : string(global.SecondsPlayed);
		last_time_four = current_time + 1000;
	}
}
else if (chest)
{
	draw_set_color(c_white);
	draw_rectangle(obj_Camera.x - 77, obj_Camera.y - 72, obj_Camera.x + 72, obj_Camera.y + 82, false);
	draw_set_color(c_black);
	draw_rectangle(obj_Camera.x - 75, obj_Camera.y - 70, obj_Camera.x + 70, obj_Camera.y + 80, false);
	draw_set_color(c_white);
	draw_line_width(obj_Camera.x + 0, obj_Camera.y - 72, obj_Camera.x + 0, obj_Camera.y + 60, 2);
	draw_line_width(obj_Camera.x - 77, obj_Camera.y + 60, obj_Camera.x + 72, obj_Camera.y + 60, 2);
	if (c_save == 9 and c_chest == 1) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(obj_Camera.x - 55, obj_Camera.y + 62, "move all");
	if (c_save == 9 and c_chest == 2) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(obj_Camera.x + 17, obj_Camera.y + 62, "return");
	
	var start_y = -65;

	// Pocket
	for (var i = 0; i < ds_list_size(global.Pocket); i++)
	{
		var y_item = start_y + i * 15;
		if (c_chest == 1 && c_save == i + 1) draw_set_color(c_yellow);
		else draw_set_color(c_white);
		draw_text(obj_Camera.x - 55, obj_Camera.y + y_item, global.Pocket[| i].name);
	}
	
	// Chest
	for (var i = 0; i < ds_list_size(global.Chest); i++)
	{
	    var y_item = start_y + i * 15;
	    if (c_chest == 2 && c_save == i + 1) draw_set_color(c_yellow);
	    else draw_set_color(c_white);
	    draw_text(obj_Camera.x + 15, obj_Camera.y + y_item, global.Chest[| i].name);
	}
	
	if (c_save == 1) 
	{
		y_soul = - 55;
	}
	else if (c_save == 2)
	{
		y_soul = - 40;
	}
	else if (c_save == 3)
	{
		y_soul = - 25;
	}
	else if (c_save == 4)
	{
		y_soul = - 10;
	}
	else if (c_save == 5)
	{
		y_soul = + 5;
	}
	else if (c_save == 6)
	{
		y_soul = + 20;
	}
	else if (c_save == 7)
	{
		y_soul = + 35;
	}
	else if (c_save == 8)
	{
		y_soul = + 50;
	}
	else
	{
		y_soul = + 72;
	}
	
	if (c_chest == 1) x_soul = - 65; else x_soul = + 9;
	
	draw_sprite_ext(spr_Soul, 0, obj_Camera.x + x_soul , obj_Camera.y + y_soul, 0.55, 0.55, 0, c_white, 1)
}

// debug collision view
//draw_set_color(c_red);
//draw_rectangle(obj_Chara.x, obj_Chara.y + 20, obj_Chara.x + 15, obj_Chara.y + 50, false);