draw_set_font(fnt_Undertale);
		
if (save)
{
	draw_set_color(c_white);
	draw_rectangle(_gui_w - 154, _gui_h - 64, _gui_w + 154, _gui_h + 59, false);
	draw_set_color(c_black);
	draw_rectangle(_gui_w - 150, _gui_h - 60, _gui_w + 150, _gui_h + 55, false);
	draw_set_color(c_white)
	if (save_animation) draw_set_color(c_yellow);
	draw_text(_gui_w - 125, _gui_h - 44, "CHARA");
	draw_text(_gui_w - 35, _gui_h - 44, "LV");
	draw_text(_gui_w - 5, _gui_h - 44, global.PlayerLV);
	draw_text(_gui_w + 47, _gui_h - 44, 60 + global.MinutesPlayed);
	draw_text(_gui_w + 73, _gui_h - 44, ":");
	draw_text(_gui_w + 85, _gui_h - 44, seconds);
	draw_text(_gui_w - 125, _gui_h - 18, "Snowdin Encounter");
	if (save_animation)
	{
		draw_text(_gui_w - 100, _gui_h + 20, "File saved.");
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
		if (c_save == 1) x_soul = - 114; else x_soul = + 10;
		draw_sprite_ext(spr_Soul, 0, _gui_w + x_soul, _gui_h + 32, 0.95, 0.95, 0, c_white, 1);
		draw_text(_gui_w - 100, _gui_h + 20, "Save");
		draw_text(_gui_w + 25, _gui_h + 20, "Return");
		seconds = (global.SecondsPlayed < 10) ? "0" + string(global.SecondsPlayed) : string(global.SecondsPlayed);
		last_time_four = current_time + 1000;
	}
}