draw_set_font(fnt_Dialogue);
depth = -99999999;
if (current_time > last_time_dialogue and c == 3 and obj_DialogueBox.ended_dialogue)
{
	if (current_time > last_time)
	{
		// background
		draw_set_color(c_black);
		draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
		// chara
		draw_sprite_ext(spr_Chara, obj_Chara.c, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
		// papyrus
		draw_sprite_ext(spr_SansOver, 10, obj_SansOverEnc.x, obj_SansOverEnc.y, 1, 1, 0, c_white, 1);
	}
	if (current_time > last_time + 50)
	{
		// background
		draw_set_color(c_black);
		draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
				
		// chara
		draw_sprite_ext(spr_Chara, obj_Chara.c, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
		draw_sprite_ext(spr_Soul, 0, obj_Chara.x, obj_Chara.y + 10, 0.5, 0.5, 0, c_white, 1);
				
		// papyrus
		//draw_sprite_ext(spr_SansOver, 10, obj_SansOverEnc.x, obj_SansOverEnc.y, 1, 1, 0, c_white, 1);
		//draw_sprite_ext(spr_GameIcon, 0, obj_SansOverEnc.x + 10, obj_SansOverEnc.y + 10, 0.2, 0.2, 0, c_white, 1);
	}
	if (current_time > last_time + 100)
	{
		// background
		draw_set_color(c_black);
		draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
		// chara
		draw_sprite_ext(spr_Chara, obj_Chara.c, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
		// papyrus
		draw_sprite_ext(spr_SansOver, 10, obj_SansOverEnc.x, obj_SansOverEnc.y, 1, 1, 0, c_white, 1);
	}
	if (current_time > last_time + 150)
	{
		// background
		draw_set_color(c_black);
		draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
		// chara
		draw_sprite_ext(spr_Chara, obj_Chara.c, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
		draw_sprite_ext(spr_Soul, 0, obj_Chara.x, obj_Chara.y + 10, 0.5, 0.5, 0, c_white, 1);
		// papyrus
		//draw_sprite_ext(spr_SansOver, 10, obj_SansOverEnc.x, obj_SansOverEnc.y, 1, 1, 0, c_white, 1);
		//draw_sprite_ext(spr_GameIcon, 0, obj_SansOverEnc.x + 10, obj_SansOverEnc.y + 10, 0.2, 0.2, 0, c_white, 1);
	}
	if (current_time > last_time + 200)
	{
		// background
		draw_set_color(c_black);
		draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
		// chara
		draw_sprite_ext(spr_Chara, obj_Chara.c, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
		// papyrus
		draw_sprite_ext(spr_SansOver, 10, obj_SansOverEnc.x, obj_SansOverEnc.y, 1, 1, 0, c_white, 1);
	}
	if (current_time > last_time + 250)
	{
		draw_set_color(c_black);
		draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
		// chara
		obj_Chara.x = lerp(obj_Chara.x, obj_Chara.x - 30, 0.05);
		obj_Chara.y = lerp(obj_Chara.y, obj_Chara.y + 47, 0.05);
		draw_sprite_ext(spr_Soul, 0, obj_Chara.x, obj_Chara.y, 0.4, 0.4, 0, c_white, 1);
				
		// papyrus
		//obj_SansOverEnc.x = lerp(obj_SansOverEnc.x, obj_SansOverEnc.x, 0.05);
		//obj_SansOverEnc.y = lerp(obj_SansOverEnc.y, obj_SansOverEnc.y - 5, 0.05);
		//draw_sprite_ext(spr_GameIcon, 0, obj_SansOverEnc.x, obj_SansOverEnc.y + 10, 0.2, 0.2, 0, c_white, 1);
	}
}

// debug collision view
//draw_set_color(c_red);
//draw_rectangle(obj_Chara.x, obj_Chara.y + 20, obj_Chara.x + 15, obj_Chara.y + 50, false);