//vitor WHEN I GET YOU
audio_sound_gain(snd_Menu, global.Volume, 0);
//intro thing

y_logo_actual = lerp(y_logo_actual, y_logo_final, Smooth_Speed);
y_start_actual = lerp(y_start_actual, y_start_final, Smooth_Speed);
y_options_actual = lerp(y_options_actual, y_options_final, Smooth_Speed);
y_leave_actual = lerp(y_leave_actual, y_leave_final, Smooth_Speed);
y_debug_actual = lerp(y_debug_actual, y_debug_final, Smooth_Speed);
x_start_actual = lerp(x_start_actual, x_start_final, Smooth_Speed);
x_options_actual = lerp(x_options_actual, x_options_final, Smooth_Speed);
x_leave_actual = lerp(x_leave_actual, x_leave_final, Smooth_Speed);
x_debug_actual = lerp(x_debug_actual, x_debug_final, Smooth_Speed);

if (abs(y_leave_actual - y_leave_final) < 1)
{
	y_logo_actual = y_logo_final;
	y_start_actual = y_start_final;
	y_options_actual = y_options_final;
	y_leave_actual = y_leave_final; 
	y_debug_actual = y_debug_final;
	intro_done = true;
}

if (x_chara_actual < x_chara_final)
{
	x_chara_actual += 0.7;
}

//mountain thing

if (x_mountain > -896)
{
	x_mountain -= velocity_mountain;
}
else
{
	x_mountain = 895;
}

if (x_mountain_ext > -896)
{
	x_mountain_ext -= velocity_mountain;
}
else
{
	x_mountain_ext = 895;
}

if (x_mountain2 > -896)
{
	x_mountain2 -= velocity_mountain2;
}
else
{
	x_mountain2 = 895;
}

if (x_mountain_ext2 > -896)
{
	x_mountain_ext2 -= velocity_mountain2;
}
else
{
	x_mountain_ext2 = 895;
}

with (obj_Chara) 
{
	state = PLAYER_STATE.CUTSCENE;
	x = obj_Menu.x_chara_actual;
	y = room_height;
	target_y = y;
	target_x = room_width;
	auto_move = true;
	auto_speed = 0;
	chara_visible = false;
	chara_x_scale = 2;
	chara_y_scale = 2;
}

var menu_items;

switch(current_menu) {
    case "main": menu_items = main_menu; break;
    case "options": menu_items = options_menu; break;
    case "debug": menu_items = debug_menu; break;
    case "room_select": menu_items = room_select_menu; break;
	case "fight_select": menu_items = fight_select_menu; break;
}

if (keyboard_check_pressed(vk_down)) {
    audio_play_sound(snd_FightSelect, global.Volume, false);
    menu_index += 1;
    if (menu_index > array_length(menu_items)) menu_index = 1;
}

if (keyboard_check_pressed(vk_up)) {
    audio_play_sound(snd_FightSelect, global.Volume, false);
    menu_index -= 1;
    if (menu_index < 1) menu_index = array_length(menu_items);
}

if (start_intro)
{
	if (black_alpha < 1)
	{
		black_alpha += 0.1;
		audio_gain -= 0.1;
	}
	else
	{
		audio_stop_all();
		start_intro_done = true;
	}
}

if (start_intro_done)
{
	global.tempo_inicio = current_time; 
	room_goto(rm_Cutscene);
}

if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"))) {
    audio_play_sound(snd_FightSelect, global.Volume, false);
    switch(current_menu) {
        case "main":
            switch(menu_index) {
                case 1: 
					start_intro = true;
					break;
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
                case 3: room_goto(rm_AttackEditor); break;
                case 4: current_menu = "debug"; menu_index = 1; break;
            }
            break;
		case "fight_select":
            switch(menu_index) {
                case 1: room_goto(room_FightTem); break;
                case 2: room_goto(room_Fight); audio_stop_all(); break;
                case 3: current_menu = "debug"; menu_index = 1; break;
            }
            break;
    }
}


if (keyboard_check_pressed(ord("X"))) {
	audio_play_sound(snd_FightSelect, global.Volume, false);
    switch(current_menu) {
        case "main":
            break;
        case "options":
			current_menu = "main"; menu_index = 2;
            break;
        case "debug":
            current_menu = "main"; menu_index = 4;
            break;
        case "room_select":
            current_menu = "debug"; menu_index = 1;
            break;
		case "fight_select":
            current_menu = "debug"; menu_index = 2;
            break;
    }
}