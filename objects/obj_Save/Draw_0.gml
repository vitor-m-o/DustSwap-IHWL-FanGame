draw_sprite_ext(spr_SaveStar, 0, x, y, 1, 1, image_angle, c_white, 1);
		
if (save)
{
	draw_set_color(c_white);
	draw_rectangle(obj_Camera.x - 82, obj_Camera.y - 42, obj_Camera.x + 82, obj_Camera.y + 22, false);
	draw_set_color(c_black);
	draw_rectangle(obj_Camera.x - 80, obj_Camera.y - 40, obj_Camera.x + 80, obj_Camera.y + 20, false);
	draw_set_color(c_white)
	if (save_animation) draw_set_color(c_yellow);
	draw_text(obj_Camera.x - 70, obj_Camera.y - 38, "CHARA");
	draw_text(obj_Camera.x - 10, obj_Camera.y - 38, "LV");
	draw_text(obj_Camera.x + 7, obj_Camera.y - 38, global.PlayerLV);
	draw_text(obj_Camera.x + 41, obj_Camera.y - 38, 60 + global.MinutesPlayed);
	draw_text(obj_Camera.x + 56, obj_Camera.y - 38, ":");
	draw_text(obj_Camera.x + 60, obj_Camera.y - 38, seconds);
	draw_text(obj_Camera.x - 70, obj_Camera.y - 18, "Snowdin Encounter");
	if (save_animation)
	{
		draw_text(obj_Camera.x - 60, obj_Camera.y + 3, "File saved.");
		if (current_time > last_time_four)
		{
			save_animation = false;
			obj_Chara.control = true; 
			save = false;
			c_save = 1;
		}
	}
	else
	{	
		if (c_save == 1) x_soul = - 70; else x_soul = + 10;
		draw_sprite_ext(spr_Soul, 0, obj_Camera.x + x_soul, obj_Camera.y + 12, 0.55, 0.55, 0, c_white, 1);
		draw_text(obj_Camera.x - 60, obj_Camera.y + 3, "Save");
		draw_text(obj_Camera.x + 20, obj_Camera.y + 3, "Return");
		seconds = (global.SecondsPlayed < 10) ? "0" + string(global.SecondsPlayed) : string(global.SecondsPlayed);
		last_time_four = current_time + 1000;
	}
}