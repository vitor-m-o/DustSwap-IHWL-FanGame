obj_Soul.state = STATE.BLUE;

spawn_timer--;

if (spawn_timer <= 0)
{
	spawn_timer = spawn_rate;
	var attack = instance_create_layer(0,0, "Bullets", obj_Bone);
	attack.start_y = obj_BulletBoard.border_d - 3;
	attack.x = obj_BulletBoard.border_l + 15;
	attack.state = DIRECTION.RIGHT;
}

attack_timer--;
if (attack_timer <= 0)
{
	obj_Soul.state = STATE.RED;
	obj_Fight.attack_finished = true;
	instance_destroy();
}