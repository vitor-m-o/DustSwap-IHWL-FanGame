// Initial parameters necessary for game
window_set_fullscreen(true);

global.tempo_inicio = current_time;
global.defense = 0;

global.BorderWidth = 570;
global.BorderHeight = 120;

global.SoulSpeed = 2;
global.PlayerHP = 35;
global.PlayerMaxHP = 35;
global.PlayerEXP = 0;
global.PlayerLV = 2;

//ATACK
global.Damage = 1;

global.PlayerAttack = 25;
global.PlayerDefense = 0;

global.SaveRoom = room;

global.Volume=0.5;

// Particles initial config

global.RainIntensity = 0;
global.LeafAlpha = 0;

// Add items to test chests and heal
global.Pocket = ds_list_create();
global.Chest  = ds_list_create();

global.pie = {
    name: "Pie",
    heal: 90,
    info: "You just ate Asgore's stolen pie.",
    effect: 0
};

global.hot_tea = {
    name: "Hot Tea",
    heal: 5,
    info: "You just drank a REALLY hot tea.",
    effect: 0
};

global.ice = {
    name: "Ice",
    heal: 20,
    info: "You just ate a REALLY cold ice (somehow).",
    effect: 0
};

global.candy = {
    name: "Candy",
    heal: 15,
    info: "You just ate a a given candy.",
    effect: 0
};

global.taco = {
    name: "Taco",
    heal: 35,
    info: "You just ate a REALLY good taco.",
    effect: 0
};

global.mustard = {
    name: "Mustard",
    heal: 40,
    info: "You just drank mustard (why?).",
    effect: 0
};

ds_list_add(global.Pocket, global.pie);
ds_list_add(global.Pocket, global.hot_tea);
ds_list_add(global.Pocket, global.ice);
ds_list_add(global.Pocket, global.candy);

ds_list_add(global.Chest, global.taco);
ds_list_add(global.Chest, global.mustard);