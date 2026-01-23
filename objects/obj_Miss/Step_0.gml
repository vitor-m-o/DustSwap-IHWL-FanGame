if (obj_Fight.waiting_animation_miss)
{
	if (!set_animation)
	{
		alarm_set(0, 60);
		set_animation = true;
	}
}
else
{
	completed = false;
	set_animation = false;
}

x = obj_Fight.enemy_x - obj_Fight.enemy_width/2;