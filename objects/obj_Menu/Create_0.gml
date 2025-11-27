// WHY WHY WHY THE FUCK ARE THESE IN HERRREERERERERDVBVXV

audio_play_sound(snd_FightSelect, 1, false);
c = 1;
options = false;
global.tempo_inicio = current_time;
global.defense = 0;

global.Pocket = ds_list_create();
global.Chest  = ds_list_create();

global.pie = {
    name: "Pie",
    heal: 90
};

global.hot_tea = {
    name: "Hot Tea",
    heal: 5
};

global.ice = {
    name: "Ice",
    heal: 20
};

global.candy = {
    name: "Candy",
    heal: 15
};

global.taco = {
    name: "Taco",
    heal: 35
};

global.mustard = {
    name: "Mustard",
    heal: 40
};

ds_list_add(global.Pocket, global.pie);
ds_list_add(global.Pocket, global.hot_tea);
ds_list_add(global.Pocket, global.ice);
ds_list_add(global.Pocket, global.candy);

ds_list_add(global.Chest, global.taco);
ds_list_add(global.Chest, global.mustard);
//

current_menu = "main";
menu_index = 1; 
debug = false;   
main_menu = ["start", "options", "leave", "debug"];
options_menu = ["volume", "-", "back"];
debug_menu = ["room select","fight select", "back"];
room_select_menu = ["room_FlowerBed", "room_SnowdinEncounter", "room_Tem", "Back"];
fight_select_menu = ["Temmie Tutorial fight", "Papyrus encounter", "Back"];