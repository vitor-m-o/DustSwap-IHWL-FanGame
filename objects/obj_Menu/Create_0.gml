c = 1;
options = false;

x_mountain = 0;
y_mountain = 0;

x_mountain_ext = 896;
y_mountain_ext = 0;

x_mountain2 = -256;

x_mountain_ext2 = 640;

velocity_mountain = 1;
velocity_mountain2 = 0.7;

y_logo_final = 10;
y_logo_actual = room_height/2;

y_start_final = 280;
y_start_actual = room_height/2;

y_options_final = 280 + 30 * 1;
y_options_actual = room_height/2;

y_leave_final =  280 + 30 * 2;
y_leave_actual = room_height/2;

y_debug_final =  280 + 30 * 3;
y_debug_actual = room_height/2;

x_start_final = 50;
x_start_actual = 280;

x_options_final = 80;
x_options_actual = 280;

x_leave_final =  110;
x_leave_actual = 280;

x_debug_final =  140;
x_debug_actual = 280;

x_chara_final =  room_width/2 + 15;
x_chara_actual = -30;

Smooth_Speed = 0.1;

intro_done = false;

start_intro = false;
start_intro_done = false;
black_alpha = 0;

audio_gain = global.Volume;
audio_stop_all();
audio_play_sound(snd_Menu, 1, true, audio_gain);

current_menu = "main";
menu_index = 1; 
debug = false;   
main_menu = ["start", "options", "leave", "debug"];
options_menu = ["volume", "-", "back"];
debug_menu = ["room select","fight select", "back"];
room_select_menu = ["room_FlowerBed", "room_SnowdinEncounter", "room_AttackEditor", "Back"];
fight_select_menu = ["NULL", "Sans Encounter", "Back"];