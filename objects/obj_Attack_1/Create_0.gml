spawn_rate = 40; //time_in_frames
spawn_timer = 20;
soul_turn_timer = 60 * 10;
attack_timer = 60 * 17; // second number is seconds
obj_Soul.state = STATE.RED;
obj_Soul.blue_floor = 0;
obj_Camera.camera_follow = false;
obj_Camera.camera_lock = true;
obj_Camera.x = 320;
obj_Camera.y = 32;
obj_Camera.zoom = 0.1;
obj_Camera.zoom_target = 1;

obj_ParticleSystem.battle = true;