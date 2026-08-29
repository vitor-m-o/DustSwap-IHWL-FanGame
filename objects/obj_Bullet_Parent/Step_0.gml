if (damage_dealt)
{
	damage_timer = damage_time;
}

damage_timer--;
if (damage_timer <= 0)
{
	can_damage = true;
}