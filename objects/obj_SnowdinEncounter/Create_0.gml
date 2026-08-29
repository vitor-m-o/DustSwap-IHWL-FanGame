global.RainIntensity = 0.5;
dialogue = false;
last_time = current_time;
last_time_two = current_time;
last_time_three = current_time;
last_time_four = current_time;
last_time_dialogue = 0;

snow_intro = true;

collision_fight = false;

save = false;
chest = false;

//steps
c = 0;
c_l_t = 0;

// draw
PapyrusIndexSnowdin = 21;

// snowy
snowX = 0;
snowA = 0;

audio_stop_all();
audio_play_sound(snd_Rain, 1, true, 0.1); // temp desactivated
audio_play_sound(snd_introtest, 1, true, 0.5); // temp desactivated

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

global.leafAlpha = 1;

obj_Camera.zoom_target = 0.8;