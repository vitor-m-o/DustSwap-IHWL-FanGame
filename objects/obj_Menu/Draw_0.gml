draw_set_font(fnt_Undertale);

draw_set_colour(c_gray);
draw_rectangle(0, 0, room_width, room_height, false);

draw_sprite_ext(spr_Mountain, 0, x_mountain, y_mountain, 3.1, 3.1, 0, c_gray, 0.5);
draw_sprite_ext(spr_Mountain, 0, x_mountain_ext, y_mountain, 3.1, 3.1, 0, c_gray, 0.5);

switch(current_menu) {
    case "main": menu_items = main_menu; break;
    case "options": menu_items = options_menu; break;
    case "debug": menu_items = debug_menu; break;
    case "room_select": menu_items = room_select_menu; break;
	case "fight_select": menu_items = fight_select_menu; break;
}

var start_y = 280;
if (intro_done)
{
	for (var i = 0; i < array_length(menu_items); i++) {
	    if (i + 1 == menu_index) draw_set_color(c_yellow);
	    else draw_set_color(c_white);
    
		draw_text_transformed(280, start_y + i*30, menu_items[i],1,1, 0);

	}
}
else
{
	draw_set_color(c_white);
	draw_text(280, y_start_actual, "start");
	draw_text(280, y_options_actual, "options");
	draw_text(280, y_leave_actual, "leave");
	draw_text(280, y_debug_actual, "debug");
}

draw_sprite_ext(spr_title, 0, 65, y_logo_actual, 1.5, 1.5, 0, c_white, 1);

draw_set_colour(c_black);
draw_set_alpha(black_alpha);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);