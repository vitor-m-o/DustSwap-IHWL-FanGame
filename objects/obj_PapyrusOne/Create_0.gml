//move_x = -200;
move_x = -20;
move_y = -70;

papyrus_scale = 2;

head_offset = [24 + move_x, 26 + move_y];
body_offset = [0 + move_x, 0 + move_y];
armL_offset = [0 + move_x, 55 + move_y];
armR_offset = [65 + move_x, 50 + move_y];
detail = [10 + move_x, 22 + move_y];
legs_offset = [0 + move_x, 60 + move_y];
legs_offset = [0 + move_x, 60 + move_y];

// Simple animation
last_time = 0;
animation_time = 0;

// swings animation

head_swing = 0;
torso_swing = 0;
arms_swing = 0;
coat_thing_swing = 0;
head_swing = 0;
torso_swing = 0
arms_swing = 0;
detail_swing = 0;

// music
audio_play_sound(snd_PapyrusEncounter, 1, true);
audio_sound_gain(snd_PapyrusEncounter, 0.7, 0);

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

// SISTEMA DE ATAQUE
is_attacking = false;
current_attack_index = 0;
attack_timer = 0;
// Defina a sequência de ataques.
attack_sequence = [
    [scr_bone_attack, 2, 200], // Passa a velocidade e a duração
    [scr_bone_attack, 5, 500], // Passa a velocidade e a duração
    [scr_bone_attack, 10, 500], // Passa a velocidade e a duração
    //[scr_papyrus_blaster_attack, 20],
];