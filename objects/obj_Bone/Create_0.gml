// Init param
//speed = 2;
velocity = 2;
image_xscale = 1;
image_yscale = 1;

bone_scale = 0.2;

start_y = 0;
start_x = 0;

normal_height = sprite_get_height(spr_BoneTop) * 3;
one_tall_height = 14 * 3;

enum TYPE
{
    NORMAL,
    EDITOR
}
bone_type = TYPE.NORMAL;

enum DIRECTION
{
    NORMAL,
    LEFT,
    RIGHT,
    FLOOR,
    WAVE_LEFT,
    WAVE_RIGHT,
	EDITOR
}

state = TYPE.NORMAL;

// EDITOR MODE

selected = false;

finish = false;
replace = false;
remove = false;
time = 0;