dialogue = false;
last_time = current_time;
last_time_three = current_time;
last_time_four = current_time;
last_time_dialogue = 0;

save = false;
chest = false;

//steps
c = 1;

// draw
PapyrusIndexSnowdin = 0;

// snowy
snowX = 0;
snowA = 0;

audio_play_sound(snd_Rain, 1, true);

near_dist  = 64;   
far_dist   = 100; 
snow_alpha = 0;   

x_soul = 0;
y_soul = 0;
c_save = 1;
c_chest = 1;
seconds = 0;

save_animation = false;

reverse = true;

_gui_w = display_get_gui_width() / 2; 
_gui_h = display_get_gui_height() / 2; 