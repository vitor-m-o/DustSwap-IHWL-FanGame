gpu_set_texfilter(false);

velocity = 1;

chara_visible = true;

chara_x_scale = 1;
chara_y_scale = 1;

// animation
c = 0;
last_time = 0;

// Define the possible states of chara
enum PLAYER_STATE {
	FREE,
	LOCKED,
	BUSY,
	CUTSCENE
}

state = PLAYER_STATE.FREE;

// Parameters for chara

control = true;
interact = true;

target_x = 0;
target_y = 0;
auto_speed = 1;
auto_move = false;

move = "idle";
move_step = 1;