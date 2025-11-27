// The action rpg interface
player_turn = true;
select = true;
fight = false;
attack = false;
act = false;
acted = 0;
item = false;
mercy = false;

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