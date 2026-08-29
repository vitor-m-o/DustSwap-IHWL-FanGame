//move_x = -200;
move_x = -20;
move_y = -70;

x = x + 20;
y = y + 75;

scale = 2;

miss_offset = [- 75 + move_x, - 135 + move_y];
rec_offset = [- 150 + move_x, - 185 + move_y];
head_offset = [- 5 + move_x, - 60 + move_y];
torso_offset = [0 + move_x, 0 + move_y];
legs_offset = [0 + move_x, 0 + move_y];
detail = [10 + move_x, 22 + move_y];

color = #0099FF;
color = c_white;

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
audio_play_sound(snd_SansTenseIntro, 1, true);
audio_sound_gain(snd_SansTenseIntro, 0.7, 0);

// ATTACK SYSTEM
hp = 200;
is_attacking = false;
current_attack_index = 0;
attack_timer = 0;
dodge_chance = 100;
defense = 1;

// ATTACK SEQUENCE
attack_sequence[0] = obj_Attack_1;
attack_sequence[1] = obj_Attack_2;

enum STEPS
{
    SET,
    RUN,
    END
}

step = STEPS.SET;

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

obj_Fight.bullet_box_message = "*Is he aware?";
obj_Fight.character_name = "Sans the Detective!";
obj_Fight.max_hp = hp;
obj_Fight.hp = hp;
obj_Fight.defense = defense;
obj_Fight.dodge_chance = dodge_chance;
obj_Fight.enemy_x = x;
obj_Fight.enemy_y = y;
obj_Fight.enemy_width = sprite_width;
obj_Fight.enemy_heigth = sprite_height;

obj_Fight.player_turn = false;

//global.RainIntensity = 60; cinematic rain
global.RainIntensity = 0.3;
obj_ParticleSystem.battle = true;