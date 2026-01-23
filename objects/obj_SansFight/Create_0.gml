//move_x = -200;
move_x = -20;
move_y = -70;

x = x - 80;
y = y - 170;

scale = 0.6;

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
audio_play_sound(snd_SansFight, 1, true);
audio_sound_gain(snd_SansFight, 0.7, 0);

// ATTACK SYSTEM
hp = 200;
is_attacking = false;
current_attack_index = 0;
attack_timer = 0;
dodge_chance = 50;
defense = 1;

// Attack sequence
attack_sequence = [
    [scr_bone_attack, 2, 200],
    //[scr_papyrus_blaster_attack, 20],
];

if (!variable_global_exists("Act")) {
    global.Act = ds_list_create();
}

global.info_sans = {
	name: "Inspect",
    action1: "Sans",
    action2: "28 ATK 32 DEF",
    action3: "The best detective in the forest.",
    stats: 0
};

global.not_flirt = {
    name: "Not flirt",
    action1: "How didn't you flirt??",
    action2: "You made he expect something.",
    stats: 0
};

ds_list_add(global.Act, global.info_sans);
ds_list_add(global.Act, global.not_flirt);

obj_Fight.bullet_box_message = "The investigation begins!";
obj_Fight.character_name = "Sans the Detective!";
obj_Fight.max_hp = hp;
obj_Fight.hp = hp;
obj_Fight.defense = defense;
obj_Fight.dodge_chance = dodge_chance;
obj_Fight.enemy_x = x;
obj_Fight.enemy_y = y;
obj_Fight.enemy_width = sprite_width;
obj_Fight.enemy_heigth = sprite_height;

