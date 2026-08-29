// Important stuff
player_turn = true;
select = true;
fight = false;
attack = false;
act = false;
acted = 0;
item = false;
mercy = false;
is_dead = false;
defense = 1;
dodge_chance = 0;
max_hp = 1;
hp = 1;
damage_hit = false;

item_number = 0;
text_width = 500; 

enemy_x = 0;
enemy_y = 0;
enemy_width = 0;
enemy_height = 0;

// alarm debug thing
second = 60;

//ENEMY TURN VARIABLES
attack_finished = false;
turn = -1;
last_turn = true;

//animations 
waiting_animation_slash = false;
waiting_animation_health = false;
waiting_animation_miss = false;

finish_turn_fight = false;

bullet_box_message = "default.";
character_name = "default";

//debug
last_pressed = false;

// options
c = 1; // x
c2 = 1; // y

// selected image index variants 
i1 = 1;
i2 = 0;
i3 = 0;
i4 = 0;

// slash
x1 = 100;
y1 = 280;
x2 = 100;
y2 = 370;
hit = false;

mercyful = false;
escapeful = false;

// timer 
last_time = 0;

c3 = 1;

page = 1;

x_soul = 0;
y_soul = 0;

last_hit = 0;

reverse = true;

if (!variable_global_exists("Act")) {
    global.Act = ds_list_create();
}

text_index = 0;
typing_speed = 0.5; 
text_complete = false;

interaction_step = 1;
