dialog = false;
alarm[0] = 20;
interact_1 =true;
interact_2 =false;

obj_Soul.image_xscale = 1.5;
obj_Soul.image_yscale = 1.5;

move_x = -20;
move_y = -70;

scale = 2;

head_offset = [240 + move_x, 120 + move_y];
face_offset = [278 + move_x, 185 + move_y];
hand_offset = [330 + move_x, 218 + move_y];
shop_offset = [140 + move_x, 40 + move_y];
detail = [10 + move_x, 22 + move_y];

// Simple animation
last_time = 0;
animation_time = 0;

// swings animation

t = 0;

head_swing = 0;
face_swing = 0;
hand_swing = 0;
shop_swing = 0;
detail_swing = 0;

// music
audio_play_sound(snd_PapyrusEncounter, 1, true);
audio_sound_gain(snd_PapyrusEncounter, 0, 0);

if (!variable_global_exists("Act")) {
    global.Act = ds_list_create();
}

global.info_pap0 = {
	name: "Inspect",
    action1: "Papyrus",
    action2: "28 ATK 32 DEF",
    action3: "He wasn't supossed to be here.",
    stats: 0
};

global.make_fun_pap0 = {
    name: "Make fun",
    action1: "You made fun of papyrus..",
    action2: "He didn't like it.",
    stats: 0
};

ds_list_add(global.Act, global.info_pap0);
ds_list_add(global.Act, global.make_fun_pap0);

is_attacking = false;
current_attack_index = 0;
attack_timer = 0;

attack_sequence = [
    //[scr_bone_attack, 2, 200]
];