// Init param
//speed = 2;
velocity = 2;
image_xscale = 3;
image_yscale = 3;

start_y = 0;
start_x = 0;

enum TYPE_MID_BONE
{
    NORMAL,
    LEFT,
    RIGHT,
    FLOOR,
    WAVE_LEFT,
    WAVE_RIGHT
}

state = TYPE_MID_BONE.NORMAL;