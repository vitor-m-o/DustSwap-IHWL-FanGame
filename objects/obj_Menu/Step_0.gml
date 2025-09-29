//vitor WHEN I GET YOU


var menu_items;

switch(current_menu) {
    case "main": menu_items = main_menu; break;
    case "options": menu_items = options_menu; break;
    case "debug": menu_items = debug_menu; break;
    case "room_select": menu_items = room_select_menu; break;
	case "fight_select": menu_items = fight_select_menu; break;
}

if (keyboard_check_pressed(vk_down)) {
    audio_play_sound(snd_FightSelect, 1, false);
    menu_index += 1;
    if (menu_index > array_length(menu_items)) menu_index = 1;
}

if (keyboard_check_pressed(vk_up)) {
    audio_play_sound(snd_FightSelect, 1, false);
    menu_index -= 1;
    if (menu_index < 1) menu_index = array_length(menu_items);
}

if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"))) {
    audio_play_sound(snd_FightSelect, 1, false);
    switch(current_menu) {
        case "main":
            switch(menu_index) {
                case 1: global.tempo_inicio = current_time; room_goto(room_FlowerBed); break;
                case 2: current_menu = "options"; menu_index = 1; break;
                case 3: game_end(); break;
                case 4: current_menu = "debug"; menu_index = 1; break;
            }
            break;
        case "options":
            switch(menu_index) {
                case 1: break;
                case 2: break;
                case 3: current_menu = "main"; menu_index = 2; break;
            }
            break;
        case "debug":
            switch(menu_index) {
                case 1: current_menu = "room_select"; menu_index = 1; break;	
		        case 2: current_menu = "fight_select"; menu_index = 1; break;			
                case 3: current_menu = "main"; menu_index = 4; break;
            }
            break;
        case "room_select":
            switch(menu_index) {
                case 1: room_goto(room_FlowerBed); break;
                case 2: room_goto(room_SnowdinEncounter); break;
                case 3: room_goto(room_Tem); break;
                case 4: current_menu = "debug"; menu_index = 1; break;
            }
            break;
		case "fight_select":
            switch(menu_index) {
                case 1: room_goto(room_FightTem); break;
                case 2: room_goto(room_Fight); break;
                case 3: current_menu = "debug"; menu_index = 1; break;
            }
            break;
    }
}
