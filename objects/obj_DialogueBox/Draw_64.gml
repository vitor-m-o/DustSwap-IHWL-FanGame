draw_set_font(fnt_Dialogue);

// Snowdin dialogue
if (instance_exists(obj_SnowdinEncounter)) {
    if (obj_SnowdinEncounter.dialogue) {
        if (obj_SnowdinEncounter.PapyrusIndexSnowdin == 2) {
            if (current_line != 3) {
                if (current_time > last_time) {

					draw_set_color(c_white);
					draw_rectangle(28, 344, 612, 480, false);

					draw_set_color(c_black);
					draw_rectangle(34, 350, 606, 474, false);
					
                    var spr_scale = 2; 
                    if (current_line == 0) draw_sprite_ext(spr_PapyrusDialogue, 8, 120, 410, spr_scale, spr_scale, 0, c_white, 1);

                    if (current_line == 1) {
                        if (!text_complete && current_time > last_animation) {
                            c = (c == 0) ? 1 : 0;
                            last_animation = current_time + 500;
                        }
                        draw_sprite_ext(spr_PapyrusDialogue, c, 120, 410, spr_scale, spr_scale, 0, c_white, 1);
                    }

                    if (current_line == 2) {
                        if (!text_complete && current_time > last_animation) {
                            c = (c == 2) ? 3 : 2;
                            last_animation = current_time + 500;
                        }
                        draw_sprite_ext(spr_PapyrusDialogue, c, 120, 410, spr_scale, spr_scale, 0, c_white, 1);
                    }


            draw_set_color(c_white);

            draw_text(180, 370, string_copy(dialogue[current_line], 1, text_index));
                  }
            }
        }
    }
}

//temie fuck
if (obj_Chara.wenis) {
    if (current_line != 4) {
        if (current_time > last_time) {


//vitor you did this in the most complicated way, it was so simple it was RIGHT THERE
					draw_set_color(c_white);
					draw_rectangle(28, 344, 612, 480, false);

					draw_set_color(c_black);
					draw_rectangle(34, 350, 606, 474, false);

            var spr_scale = 2;
            if (current_line == 0) draw_sprite_ext(spr_TemmieDialog, 1, 120, 410, spr_scale, spr_scale, 0, c_white, 1);

            if (current_line == 1 || current_line == 2 || current_line == 3|| current_line == 4) {
                if (!text_complete && current_time > last_animation) {
                    if (c == 0 || c == 2) c += 1; else c -= 1;
                    last_animation = current_time + 50;
                }
                draw_sprite_ext(spr_TemmieDialog, c, 120, 410, spr_scale, spr_scale, 0, c_white, 1);
            }


            draw_set_color(c_white);
            draw_text(180, 370, string_copy(dialogue[current_line], 1, text_index));
        }
    }
}
