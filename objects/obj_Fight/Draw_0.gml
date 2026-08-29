draw_set_font(fnt_Fight);
draw_set_color(c_white);
draw_set_color(#0099FF);

draw_sprite_ext(spr_icn_Chara, 0, 30, 387, 2, 2, 0, c_white, 1);
draw_text(70, 385, "CHARA");

draw_sprite_ext(spr_icon_LV, 0, 170, 392, 1.6, 1.6, 0, c_white, 1);
draw_text(197, 385, "LV");
draw_text(230, 385, global.PlayerLV);

draw_sprite_ext(spr_icn_Bandade, 0, 260, 387, 2, 2, 0, c_white, 1);
draw_text(285, 385, "HP");

draw_set_color(c_red);
draw_rectangle(320, 394, 420, 411, false);
draw_set_color(c_green);
draw_rectangle(320, 394, 320 + lerp(0, 100, global.PlayerHP / global.PlayerMaxHP), 411, false);
draw_set_color(c_white);

draw_set_color(#0099FF);

draw_text(430, 385, global.PlayerHP);
draw_text(460, 385, "/");
draw_text(475, 385, global.PlayerMaxHP);

draw_sprite_ext(spr_icn_Shield, global.defense, 538, 405, 2, 2, 0, c_white, 1);
draw_text(553, 385, "DF");

if (player_turn)
{
	if (select)
	{
		draw_set_color(#0099FF);
		draw_text(obj_BulletBoard.border_l + 12, obj_BulletBoard.border_u + 10, bullet_box_message);
		if (c == 1) 
		{
			i1 = 1; 
			obj_Soul.x = 52; 
			obj_Soul.y = 445; 
		}
		else i1 = 0; // FIGHT
		draw_sprite(spr_FightBut, i1, 35, 420);

		if (c == 2) 
		{
			i2 = 1; 
			obj_Soul.x = 215; 
			obj_Soul.y = 445; 
		}
		else i2 = 0; //ACT
		draw_sprite(spr_ActBut, i2, 195, 420);

		if (c == 3) 
		{
			i3 = 1; 
			obj_Soul.x = 375; 
			obj_Soul.y = 445; 
		}
		else i3 = 0; //ITEM
		draw_sprite(spr_ItemBut, i3, 355, 420);
	
		if (c == 4) 
		{
			i4 = 1; 
			obj_Soul.x = 535; 
			obj_Soul.y = 445; 
		}
		else i4 = 0; //MERCY
		draw_sprite(spr_MercyBut, i4, 515, 420);
	}
	else if (fight)
	{	
		draw_sprite(spr_FightBut, 1, 35, 420);
		draw_sprite(spr_ActBut, 0, 195, 420);
		draw_sprite(spr_ItemBut, 0, 355, 420);
		draw_sprite(spr_MercyBut, 0, 515, 420);
		
		if (!attack)
		{
			draw_text(obj_BulletBoard.border_l + 52, obj_BulletBoard.border_u + 10, character_name);
			obj_Soul.x = obj_BulletBoard.border_l + 32;
			obj_Soul.y = obj_BulletBoard.border_u + 25;
			last_time = current_time + 1400;
		}
		else
		{
			obj_Soul.x = - 1000;
			obj_Soul.y = - 1000;
			draw_sprite_ext(spr_BulletFight, 0, 170, 285, 1, 1, 0, c_white, 1);
			// set transparency
			draw_set_alpha(c3);
			draw_set_color(c_black);
			draw_rectangle(x1 - 2, y1 - 2, x2 + 4, y2 + 4, false);
			draw_set_color(c_white);
			draw_rectangle(x1, y1, x2 + 2, y2 + 2, false);
		
			// set transparency
			draw_set_alpha(1);
		
			if (current_time < last_time - 1200 and !hit)
			{
				c3 = c3 + 0.1;
			}
		
			if (current_time > last_time - 200 and !hit)
			{
				c3 = c3 - 0.1;
			}
			
			if (hit)
			{
				if (alarm[0] <= 0) {
				    alarm_set(0, second / 15);
				}
				if (reverse)
				{		
					draw_set_alpha(c3);
					draw_set_color(c_white);
					draw_rectangle(x1 - 2, y1 - 2, x2 + 4, y2 + 4, false);
					draw_set_color(c_black);
					draw_rectangle(x1, y1, x2 + 2, y2 + 2, false);
				}
				else
				{
					draw_set_alpha(c3);
					draw_set_color(c_black);
					draw_rectangle(x1 - 2, y1 - 2, x2 + 4, y2 + 4, false);
					draw_set_color(c_white);
					draw_rectangle(x1, y1, x2 + 2, y2 + 2, false);
				}
				
				if (current_time > last_hit && !waiting_animation_slash)
				{
					obj_Slash.image_alpha = 1;
				    var damage = 0;
    
				    var dice = random(100);
        
				    if (dice < dodge_chance) {
				        damage = 0;
				        show_debug_message("MISSED SANS!");
				    } else {
						damage_hit = true;
				        damage = max(1, global.PlayerAttack - defense); 
				        hp -= damage;
				        show_debug_message("DAMAGE CAUSED: " + string(damage));
				        show_debug_message("HP: " + string(hp));
				    }
        
					// win
				    if (hp <= 0) {
				        is_dead = true;
				        // Death Sound
				        instance_destroy(); 
				        room_goto_next(); //temp
				    }
					
					waiting_animation_slash = true
					
				}
				
				if (waiting_animation_slash  && current_time > last_hit)
				{	
					// finished animation
					if (obj_Slash.image_index >= 8)
					{
						//reset
						obj_Slash.image_alpha = 0;
						
						if (damage_hit)
						{
							waiting_animation_health = true;
						}
						else
						{
							waiting_animation_miss = true;
						}
						
					}
				}
				else
				{
					obj_Slash.image_alpha = 0;
					obj_Slash.image_index = 0;
				}
				
				if (waiting_animation_health)
				{
					if (obj_HealthBar.completed)
					{
						finish_turn_fight = true;
					}
				}
				
				if (waiting_animation_miss)
				{
					if (obj_Miss.completed)
					{
						finish_turn_fight = true;
					}
				}
				
				if (finish_turn_fight)
				{
						show_debug_message("should have ended");
						damage_hit = false;
						waiting_animation_health = false;
						waiting_animation_miss = false;
						waiting_animation_slash = false;
						finish_turn_fight = false;
						// return to the enemy turn
						fight = false;
						attack = false;
						hit = false;
						x1 = 100; y1 = 280; x2 = 100; y2 = 370;
						player_turn = false;
						obj_Soul.x = obj_BulletBoard.border_r/2; 
						obj_Soul.y = obj_BulletBoard.border_d/2;
						obj_Soul.visible = true;
				}
				
			}
			else if ( current_time > last_time and !player_turn)
			{
				draw_set_color(c_white); 
				draw_text(50, 290, "miss");
			}
			else if (current_time > last_time and !hit)
			{
				player_turn = false;
				obj_Soul.x = obj_BulletBoard.current_width/2;
				obj_Soul.y = obj_BulletBoard.current_height/2;
				last_time = current_time + 500;
			}
			else
			{
				x1 = x1 + 5;
				x2 = x2 + 5;
			}
			
			if (!hit)
			{
				last_hit = current_time + 500;
			}
		}
		
	}
	else if (act)
	{
		draw_sprite(spr_FightBut, 0, 35, 420);
		draw_sprite(spr_ActBut, 1, 195, 420);
		draw_sprite(spr_ItemBut, 0, 355, 420);
		draw_sprite(spr_MercyBut, 0, 515, 420);
		
		obj_Soul.x = x_soul;
		obj_Soul.y = y_soul;
		
		if (acted == 0)
		{
			if (ds_list_size(global.Act) > 0) 
			{
				if (c == 1 and c2 == 1) 
				{
					draw_set_color(c_white);
					x_soul = 96;
					y_soul = 292;
				}
				else draw_set_color(#0099FF); // act one
				draw_text(115, 275, "* " + global.Act[|0].name) ;
			}

			if (ds_list_size(global.Act) > 1) 
			{
				if (c == 2 and c2 == 1) 
				{
					draw_set_color(c_white);
					x_soul = 362;
					y_soul = 292;
				}
				else draw_set_color(#0099FF); // act two
				draw_text(380, 275, "* " + global.Act[|1].name);
			}

			if (ds_list_size(global.Act) > 2) {
				if (c == 1 and c2 == 2) 
				{
					draw_set_color(c_white);
					x_soul = 96;
					y_soul = 352;
				}
				else draw_set_color(#0099FF); // act three
				draw_text(115, 335, "* " + global.Act[|2].name);
			}
	
			if (ds_list_size(global.Act) > 3) {
				if (c == 2 and c2 == 2) 
				{
					draw_set_color(c_white);
					x_soul = 362;
					y_soul = 352;
				}
				else draw_set_color(#0099FF); // act four
				draw_text(380, 335, "* " + global.Act[|3].name);
			}
		}
		else
		{
			x_soul = -362;
			y_soul = -352;
			draw_set_color(#0099FF);
			draw_text(obj_BulletBoard.border_l + 12, obj_BulletBoard.border_u + 10, "* " + string_copy(global.Act[|acted - 1].action1, 1, text_index));
		}
	}
	else if (item)
	{
		draw_sprite(spr_FightBut, 0, 35, 420);
		draw_sprite(spr_ActBut, 0, 195, 420);
		draw_sprite(spr_ItemBut, 1, 355, 420);
		draw_sprite(spr_MercyBut, 0, 515, 420);
		
		if (interaction_step == 1)
		{
			if (!ds_list_size(global.Pocket) > 0)
			{
				draw_text(obj_BulletBoard.border_l + 12, obj_BulletBoard.border_u + 10, "* No more items left..");
				draw_text(obj_BulletBoard.border_l + 40, obj_BulletBoard.border_u + 85, "* Return?");
				x_soul = obj_BulletBoard.border_l + 24; 
				y_soul = obj_BulletBoard.border_u + 101; 
			}
		
			obj_Soul.x = x_soul;
			obj_Soul.y = y_soul;
		
			if (page == 1)
			{
				if (ds_list_size(global.Pocket) > 0) {
					if (c == 1 and c2 == 1) 
					{
						draw_set_color(c_white);
						x_soul = 96;
						y_soul = 292;
					}
					else draw_set_color(#0099FF); // item one
					draw_text(115, 275, "* " + global.Pocket[|0].name) ;
				}

				if (ds_list_size(global.Pocket) > 1) {
					if (c == 2 and c2 == 1) 
					{
						draw_set_color(c_white);
						x_soul = 362;
						y_soul = 292;
					}
					else draw_set_color(#0099FF); // item two
					draw_text(380, 275, "* " + global.Pocket[|1].name);
				}

				if (ds_list_size(global.Pocket) > 2) {
					if (c == 1 and c2 == 2) 
					{
						draw_set_color(c_white);
						x_soul = 96;
						y_soul = 352;
					}
					else draw_set_color(#0099FF); // item three
					draw_text(115, 335, "* " + global.Pocket[|2].name);
				}
	
				if (ds_list_size(global.Pocket) > 3) {
					if (c == 2 and c2 == 2) 
					{
						draw_set_color(c_white);
						x_soul = 362;
						y_soul = 352;
					}
					else draw_set_color(#0099FF); // item four
					draw_text(380, 335, "* " + global.Pocket[|3].name);
				}
			}
			else
			{
				if (ds_list_size(global.Pocket) > 4) {
					if (c == 1 and c2 == 1) 
					{
						draw_set_color(c_white);
						x_soul = 96;
						y_soul = 292;
					}
					else draw_set_color(#0099FF); // item five
					draw_text(115, 275, "* " + global.Pocket[|4].name) ;
				}

				if (ds_list_size(global.Pocket) > 5) {
					if (c == 2 and c2 == 1) 
					{
						draw_set_color(c_white);
						x_soul = 362;
						y_soul = 292;
					}
					else draw_set_color(#0099FF); // item six
					draw_text(380, 275, "* " + global.Pocket[|5].name);
				}

				if (ds_list_size(global.Pocket) > 6) {
					if (c == 1 and c2 == 2) 
					{
						draw_set_color(c_white);
						x_soul = 96;
						y_soul = 352;
					}
					else draw_set_color(#0099FF); // item seven
					draw_text(115, 335, "* " + global.Pocket[|6].name);
				}
	
				if (ds_list_size(global.Pocket) > 7) {
					if (c == 2 and c2 == 2) 
					{
						draw_set_color(c_white);
						x_soul = 362;
						y_soul = 352;
					}
					else draw_set_color(#0099FF); // eight
					draw_text(380, 335, "* " + global.Pocket[|7].name);
				}
			}
		}
		else if (interaction_step == 2)
		{
			x_soul = -362;
			y_soul = -352;
			draw_set_color(#0099FF);
			draw_text_ext(obj_BulletBoard.border_l + 12, obj_BulletBoard.border_u + 10, "* " + string_copy(global.Pocket[|item_number].info, 1, text_index), 35, text_width);
		}
	}
	else if (mercy)
	{
		draw_sprite(spr_FightBut, 0, 35, 420);
		draw_sprite(spr_ActBut, 0, 195, 420);
		draw_sprite(spr_ItemBut, 0, 355, 420);
		draw_sprite(spr_MercyBut, 1, 515, 420);
		
		if (c == 1)
		{
			obj_Soul.x = obj_BulletBoard.border_l + 24; 
			obj_Soul.y = obj_BulletBoard.border_u + 21;
		}
		else
		{
			obj_Soul.x = obj_BulletBoard.border_l + 24; 
			obj_Soul.y = obj_BulletBoard.border_u + 51;
		}
		
		if (mercyful)
		{
			draw_set_color(c_white);
		}
		else draw_set_color(#0099FF);
		draw_text(obj_BulletBoard.border_l + 52, obj_BulletBoard.border_u + 5, "* Spare");
		
		if (escapeful)
		{
			draw_set_color(c_white);
		}
		else draw_set_color(#0099FF);
		draw_text(obj_BulletBoard.border_l + 52, obj_BulletBoard.border_u + 35, "* Run");
	}
}
else
{
	draw_sprite(spr_FightBut, 0, 35, 420);
	draw_sprite(spr_ActBut, 0, 195, 420);
	draw_sprite(spr_ItemBut, 0, 355, 420);
	draw_sprite(spr_MercyBut, 0, 515, 420);
}