c = 1;
options = false;
global.tempo_inicio = current_time;
global.Volume = 0;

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