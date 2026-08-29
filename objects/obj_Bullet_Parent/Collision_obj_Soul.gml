
global.PlayerHP -= global.Damage * 0.1;
with (obj_Camera) 
{
	shake_mag = 2;
	shake_length = 5;
}
/*
if (can_damage)
{
	global.PlayerHP -= global.Damage;
	with (obj_Camera) 
	{
	    shake_mag = 2;
	    shake_length = 5;
	}
	damage_dealt = true;
}
*/