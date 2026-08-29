draw_set_font(fnt_OverWorld);

draw_sprite_ext(spr_AttackButton, sprite_c, x, y, 0.5, 0.5, 0, c_white, 1);

if (menu)
{
	draw_set_colour(c_white);
	draw_rectangle(x_item - 7, y_item - 7, x_item + 52, y_item + 82, false);

	draw_set_colour(c_black);
	draw_rectangle(x_item - 5, y_item - 5, x_item + 50, y_item + 80, false);

	for (var i = 0; i < array_length(menu_items); i++) {
		if (mouse_x > x_item && mouse_x < x_item + 50 && mouse_y > y_item + i*20 && mouse_y < y_item  + i*20 + 20)
		{
			if (mouse_check_button_pressed(mb_left))
			{
				selected = true;
				attack_selected = i;
				draw_set_color(c_black);
			}
			else
			{
				draw_set_color(c_yellow);
			}
		}
		else
		{
			draw_set_color(c_white);
		}
    
		draw_text_transformed(x_item, y_item + i*20, menu_items[i],1,1, 0);

	}
}

if (selected_menu)
{
	draw_set_colour(c_white);
	draw_rectangle(x_item - 87, y_item - 42, x_item - 10, y_item + 52, false);

	draw_set_colour(c_black);
	draw_rectangle(x_item - 85, y_item - 40, x_item - 12, y_item + 50, false);

	for (var i = 0; i < array_length(edit_items); i++) {
		if (mouse_x > x_item - 80 && mouse_x < x_item - 12 && mouse_y > y_item - 40 + i*20 && mouse_y < y_item - 40 + i*20 + 20)
		{
			if (mouse_check_button_pressed(mb_left))
			{
				edit_selected = true;
				edit_select = i;
				draw_set_color(c_black);
			}
			else
			{
				draw_set_color(c_yellow);
			}
		}
		else
		{
			draw_set_color(c_white);
		}
    
		draw_text_transformed(x_item - 80, y_item - 40 + i*20, edit_items[i],1,1, 0);

	}
}