
 // look at my code dawg im going to jail
// font looks so fucked up eew...


draw_set_font(fnt_Undertale);

switch(current_menu) {
    case "main": menu_items = main_menu; break;
    case "options": menu_items = options_menu; break;
    case "debug": menu_items = debug_menu; break;
    case "room_select": menu_items = room_select_menu; break;
	case "fight_select": menu_items = fight_select_menu; break;
}

var start_y = 280;
for (var i = 0; i < array_length(menu_items); i++) {
    if (i + 1 == menu_index) draw_set_color(c_yellow);
    else draw_set_color(c_white);
    
	draw_text_transformed(280, start_y + i*30, menu_items[i],1,1, 0);

}

draw_sprite_ext(spr_GameTittle, 0, 140, 110, 2, 2, 0, c_white, 1);
draw_sprite_ext(spr_GameIcon, 0, 280, 190, 2, 2, 0, c_white, 1);
