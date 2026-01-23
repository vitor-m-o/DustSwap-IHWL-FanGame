if (obj_Fight.waiting_animation_health)
{
	actual_hp = obj_Fight.hp;
	
	if (drawn_hp > actual_hp)
	{
		drawn_hp -= drain_speed;
	}
	else if (!set_hp)
	{
		set_hp = true;
		alarm_set(0, 60);
		drawn_hp = actual_hp;
	}
}
else
{
	completed = false;
	set_hp = false;
	
	max_hp = obj_Fight.max_hp;
	drawn_hp = actual_hp;
}