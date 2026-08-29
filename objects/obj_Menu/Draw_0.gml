draw_set_font(fnt_Undertale);

draw_set_colour(c_gray);
//draw_rectangle(0, 0, room_width, room_height, false);

draw_sprite_ext(spr_menubg5, 0, x_mountain2, y_mountain, 0.4666667, 0.4666667, 0, c_gray, 0.8);
draw_sprite_ext(spr_menubg5, 0, x_mountain_ext2, y_mountain, 0.4666667, 0.4666667, 0, c_gray, 0.8);

draw_sprite_ext(spr_menubg5, 0, x_mountain, y_mountain, 0.4666667, 0.4666667, 0, c_gray, 1);
draw_sprite_ext(spr_menubg2, 0, x_mountain, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, x_mountain + 178, 379, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg3, 0, x_mountain + 320, 424, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg2, 0, x_mountain + 416, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, x_mountain + 579, 379, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg5, 0, x_mountain_ext, y_mountain, 0.4666667, 0.4666667, 0, c_gray, 1);
draw_sprite_ext(spr_menubg2, 0, x_mountain_ext, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, x_mountain_ext + 178, 379, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg3, 0, x_mountain_ext + 320, 424, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg2, 0, x_mountain_ext + 416, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, x_mountain_ext + 579, 379, 1, 1, 0, c_gray, 1);

draw_sprite_ext(spr_menubg6, 0, 0, 64, 0.4666667, 0.4666667, 0, c_gray, 1);

switch(current_menu) {
    case "main": menu_items = main_menu; break;
    case "options": menu_items = options_menu; break;
    case "debug": menu_items = debug_menu; break;
    case "room_select": menu_items = room_select_menu; break;
	case "fight_select": menu_items = fight_select_menu; break;
}

var start_y = 280;
var start_x = 50;
if (intro_done)
{
	for (var i = 0; i < array_length(menu_items); i++) {
	    if (i + 1 == menu_index) draw_set_color(c_yellow);
	    else draw_set_color(c_white);
    
		draw_text_transformed(start_x + i*30, start_y + i*30, menu_items[i],1,1, 0);

	}
}
else
{
	draw_set_color(c_white);
	draw_text(x_start_actual, y_start_actual, "start");
	draw_text(x_options_actual, y_options_actual, "options");
	draw_text(x_leave_actual, y_leave_actual, "leave");
	draw_text(x_debug_actual, y_debug_actual, "debug");
}

draw_sprite_ext(spr_title, 0, 65, y_logo_actual, 1.5, 1.5, 0, c_white, 1);

draw_set_colour(c_black);
draw_set_alpha(black_alpha);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);