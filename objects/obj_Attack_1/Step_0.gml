spawn_timer--;

if (spawn_timer <= 0)
{
	obj_Soul.state = STATE.BLUE;
	spawn_timer = spawn_rate;
	
	var leftd_bone = instance_create_layer(obj_BulletBoard.border_r, obj_BulletBoard.border_d, "Bullets", obj_Bone);
	leftd_bone.start_y = obj_BulletBoard.border_d;
	leftd_bone.state = DIRECTION.LEFT;
	leftd_bone.bone_scale = 0.3
	leftd_bone.velocity = 3;
	
	var rightd_bone = instance_create_layer(obj_BulletBoard.border_l, obj_BulletBoard.border_d, "Bullets", obj_Bone);
	rightd_bone.start_y = obj_BulletBoard.border_d;
	rightd_bone.state = DIRECTION.RIGHT;
	rightd_bone.bone_scale = 0.3
	rightd_bone.velocity = 3;
		
	var rightu_bone = instance_create_layer(obj_BulletBoard.border_l, obj_BulletBoard.border_u, "Bullets", obj_Bone);
	rightu_bone.start_y = obj_BulletBoard.border_u;
	rightu_bone.image_angle = 180;
	rightu_bone.state = DIRECTION.RIGHT;
	rightu_bone.bone_scale = 0.4
	rightu_bone.velocity = 3;
	
	var leftu_bone = instance_create_layer(obj_BulletBoard.border_r, obj_BulletBoard.border_u, "Bullets", obj_Bone);
	leftu_bone.start_y = obj_BulletBoard.border_u;
	leftu_bone.image_angle = 180;
	leftu_bone.state = DIRECTION.LEFT;
	leftu_bone.bone_scale = 0.4
	leftu_bone.velocity = 3;
	
}

soul_turn_timer--;
if (soul_turn_timer <= 0)
{
	obj_Soul.blue_floor = 1;
	spawn_rate = 50;
}

attack_timer--;
if (attack_timer <= 0)
{
	obj_Soul.state = STATE.RED;
	obj_Soul.blue_floor = 0;
	obj_Fight.attack_finished = true;
	instance_destroy();
}