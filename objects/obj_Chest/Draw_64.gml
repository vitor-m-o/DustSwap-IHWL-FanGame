draw_set_font(fnt_Undertale);


if (chest)
{
	draw_set_color(c_white);
	draw_rectangle(_gui_w - 144, _gui_h - 124, _gui_w + 144, _gui_h + 124, false);
	draw_set_color(c_black);
	draw_rectangle(_gui_w - 140, _gui_h - 120, _gui_w + 140, _gui_h + 120, false);
	draw_set_color(c_white);
	draw_line_width(_gui_w + 0, _gui_h - 124, _gui_w + 0, _gui_h + 124, 2);
	draw_line_width(_gui_w - 144, _gui_h + 95, _gui_w + 144, _gui_h + 95, 2);
	if (c_save == 9 and c_chest == 1) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(_gui_w - 117, _gui_h + 95, "move all");
	if (c_save == 9 and c_chest == 2) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(_gui_w + 40, _gui_h + 95, "return");
	
	var start_y = -115;

	// Pocket
	for (var i = 0; i < ds_list_size(global.Pocket); i++)
	{
		var y_item = start_y + i * 30;
		if (c_chest == 1 && c_save == i + 1) draw_set_color(c_yellow);
		else draw_set_color(c_white);
		draw_text(_gui_w - 115, _gui_h + y_item, global.Pocket[| i].name);
	}
	
	// Chest
	for (var i = 0; i < ds_list_size(global.Chest); i++)
	{
	    var y_item = start_y + i * 30;
	    if (c_chest == 2 && c_save == i + 1) draw_set_color(c_yellow);
	    else draw_set_color(c_white);
	    draw_text(_gui_w + 30, _gui_h + y_item, global.Chest[| i].name);
	}
	
	if (c_save == 1) 
	{
		y_soul = start_y + 15 * 1;
	}
	else if (c_save == 2)
	{
		y_soul = start_y + 15 + 30 * 1;
	}
	else if (c_save == 3)
	{
		y_soul = start_y + 15 + 30 * 2;
	}
	else if (c_save == 4)
	{
		y_soul = start_y + 15 + 30 * 3;
	}
	else if (c_save == 5)
	{
		y_soul = start_y + 15 + 30 * 4;
	}
	else if (c_save == 6)
	{
		y_soul = start_y + 15 + 30 * 5;
	}
	else if (c_save == 7)
	{
		y_soul = start_y + 15 + 30 * 6;
	}
	else if (c_save == 8)
	{
		y_soul = start_y + 15 + 30 * 7;
	}
	else
	{
		y_soul = + 110;
	}
	
	if (c_chest == 1) x_soul = -127; else x_soul = + 15;
	
	draw_sprite_ext(spr_Soul, 0, _gui_w + x_soul , _gui_h + y_soul, 1, 1, 0, c_white, 1)
}