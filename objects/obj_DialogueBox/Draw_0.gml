draw_set_font(fnt_Dialogue);
if (obj_SnowdinEncounter.dialogue)
{
	if (obj_SnowdinEncounter.PapyrusIndexSnowdin == 2)
	{
		if (current_line != 3)
		{
			if (current_time > last_time)
			{
				draw_set_color(c_white);
				draw_rectangle(obj_Camera.x - 112, obj_Camera.y + 28, obj_Camera.x + 112, obj_Camera.y + 87, false);
				draw_set_color(c_black);
				draw_rectangle(obj_Camera.x - 110, obj_Camera.y + 30, obj_Camera.x + 110, obj_Camera.y + 85, false);
				if (current_line == 0) draw_sprite_ext(spr_PapyrusDialogue, 8, obj_Camera.x - 110, obj_Camera.y + 25, 1, 1, 0, c_white, 1);
				if (current_line == 1) 
				{
					if (!text_complete) 
					{
						if (current_time > last_animation)
						{
							if (c == 0) c = 1; else c = 0;
							last_animation = current_time + 500;
						}
					}
					draw_sprite_ext(spr_PapyrusDialogue, c, obj_Camera.x - 110, obj_Camera.y + 25, 1, 1, 0, c_white, 1);
				}
				if (current_line == 2) 
				{
					if (!text_complete) 
					{
						if (current_time > last_animation)
						{
							if (c == 2) c = 3; else c = 2;
							last_animation = current_time + 500;
						}
					}
					draw_sprite_ext(spr_PapyrusDialogue, c, obj_Camera.x - 110, obj_Camera.y + 25, 1, 1, 0, c_white, 1);
				}
				draw_set_color(c_white);
				draw_text(obj_Camera.x - 50, obj_Camera.y + 38, string_copy(dialogue[current_line], 1, text_index));
			}
		}
		else
		{
			if (current_time > last_time)
			{
				// background
				draw_set_color(c_black);
				draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
				// chara
				draw_sprite_ext(spr_Chara, 10, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
				// papyrus
				draw_sprite_ext(spr_PapyrusOver, 10, obj_PapsOverworldSnowdin.x, obj_PapsOverworldSnowdin.y, 1, 1, 0, c_white, 1);
			}
			if (current_time > last_time + 50)
			{
				// background
				draw_set_color(c_black);
				draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
				
				// chara
				draw_sprite_ext(spr_Chara, 10, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
				draw_sprite_ext(spr_Soul, 0, obj_Chara.x + 10, obj_Chara.y + 10, 0.5, 0.5, 0, c_white, 1);
				
				// papyrus
				draw_sprite_ext(spr_PapyrusOver, 10, obj_PapsOverworldSnowdin.x, obj_PapsOverworldSnowdin.y, 1, 1, 0, c_white, 1);
				draw_sprite_ext(spr_GameIcon, 0, obj_PapsOverworldSnowdin.x + 10, obj_PapsOverworldSnowdin.y + 10, 0.2, 0.2, 0, c_white, 1);
			}
			if (current_time > last_time + 100)
			{
				// background
				draw_set_color(c_black);
				draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
				// chara
				draw_sprite_ext(spr_Chara, 10, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
				// papyrus
				draw_sprite_ext(spr_PapyrusOver, 10, obj_PapsOverworldSnowdin.x, obj_PapsOverworldSnowdin.y, 1, 1, 0, c_white, 1);
			}
			if (current_time > last_time + 150)
			{
				// background
				draw_set_color(c_black);
				draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
				// chara
				draw_sprite_ext(spr_Chara, 10, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
				draw_sprite_ext(spr_Soul, 0, obj_Chara.x + 10, obj_Chara.y + 10, 0.5, 0.5, 0, c_white, 1);
				// papyrus
				draw_sprite_ext(spr_PapyrusOver, 10, obj_PapsOverworldSnowdin.x, obj_PapsOverworldSnowdin.y, 1, 1, 0, c_white, 1);
				draw_sprite_ext(spr_GameIcon, 0, obj_PapsOverworldSnowdin.x + 10, obj_PapsOverworldSnowdin.y + 10, 0.2, 0.2, 0, c_white, 1);
			}
			if (current_time > last_time + 200)
			{
				// background
				draw_set_color(c_black);
				draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
				// chara
				draw_sprite_ext(spr_Chara, 10, obj_Chara.x, obj_Chara.y, 1, 1, 0, c_white, 1);
				// papyrus
				draw_sprite_ext(spr_PapyrusOver, 10, obj_PapsOverworldSnowdin.x, obj_PapsOverworldSnowdin.y, 1, 1, 0, c_white, 1);
			}
			if (current_time > last_time + 250)
			{
				draw_set_color(c_black);
				draw_rectangle(obj_Camera.x - 150, obj_Camera.y - 100, obj_Camera.x + 500, obj_Camera.y + 500, false);
				// chara
				obj_Chara.x = lerp(obj_Chara.x, 380, 0.05);
				obj_Chara.y = lerp(obj_Chara.y, 350, 0.05);
				draw_sprite_ext(spr_Soul, 0, obj_Chara.x, obj_Chara.y, 0.4, 0.4, 0, c_white, 1);
				
				// papyrus
				obj_PapsOverworldSnowdin.x = lerp(obj_PapsOverworldSnowdin.x, 380, 0.05);
				obj_PapsOverworldSnowdin.y = lerp(obj_PapsOverworldSnowdin.y, 280, 0.05);
				draw_sprite_ext(spr_GameIcon, 0, obj_PapsOverworldSnowdin.x + 10, obj_PapsOverworldSnowdin.y + 10, 0.2, 0.2, 0, c_white, 1);
			}
		}
	}
	else
	{
		last_time = current_time + 500;
	}
}