enum STATE
{
    RED,
    BLUE,
    GREEN
}

state = STATE.RED;

velocity = 0;
velocity_x = 0;
velocity_y = 0;
soul_gravity = 0.4;
jump_force = -5;
blue_floor = 0;
// 0 - down
// 1 - up
// 2 - left
// 3 - right

bullet_floor = 0;
touching_floor = false;

Bullet_Board = true;

soul_react = false;
timer = false;