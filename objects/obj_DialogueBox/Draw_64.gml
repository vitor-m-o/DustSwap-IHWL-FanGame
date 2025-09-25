draw_set_font(fnt_Dialogue);

// Snowdin dialogue
if (instance_exists(obj_SnowdinEncounter)) {
    if (obj_SnowdinEncounter.dialogue) {
        if (obj_SnowdinEncounter.PapyrusIndexSnowdin == 2) {
            if (current_line != 3) {
                if (current_time > last_time) {

                    draw_set_color(c_white);
                    draw_rectangle(obj_Camera.x - 224, obj_Camera.y + 10, obj_Camera.x + 224, obj_Camera.y + 146, false);
                    draw_set_color(c_black);
                    draw_rectangle(obj_Camera.x - 222, obj_Camera.y + 12, obj_Camera.x + 222, obj_Camera.y + 144, false);

                    var spr_scale = 1.5; 
                    if (current_line == 0) draw_sprite_ext(spr_PapyrusDialogue, 8, obj_Camera.x - 200, obj_Camera.y + 30, spr_scale, spr_scale, 0, c_white, 1);

                    if (current_line == 1) {
                        if (!text_complete && current_time > last_animation) {
                            c = (c == 0) ? 1 : 0;
                            last_animation = current_time + 500;
                        }
                        draw_sprite_ext(spr_PapyrusDialogue, c, obj_Camera.x - 200, obj_Camera.y + 30, spr_scale, spr_scale, 0, c_white, 1);
                    }

                    if (current_line == 2) {
                        if (!text_complete && current_time > last_animation) {
                            c = (c == 2) ? 3 : 2;
                            last_animation = current_time + 500;
                        }
                        draw_sprite_ext(spr_PapyrusDialogue, c, obj_Camera.x - 200, obj_Camera.y + 30, spr_scale, spr_scale, 0, c_white, 1);
                    }


                    draw_set_color(c_white);
                    draw_text(obj_Camera.x - 150, obj_Camera.y + 50, string_copy(dialogue[current_line], 1, text_index));
                }
            }
        }
    }
}

//temie fuck
if (obj_Chara.wenis) {
    if (current_line != 4) {
        if (current_time > last_time) {


            draw_set_color(c_white);
            draw_rectangle(obj_Camera.x - 224, obj_Camera.y + 10, obj_Camera.x + 224, obj_Camera.y + 146, false);
            draw_set_color(c_black);
            draw_rectangle(obj_Camera.x - 222, obj_Camera.y + 12, obj_Camera.x + 222, obj_Camera.y + 144, false);

            var spr_scale = 1.5;
            if (current_line == 0) draw_sprite_ext(spr_TemmieDialog, 1, obj_Camera.x - 200, obj_Camera.y + 30, spr_scale, spr_scale, 0, c_white, 1);

            if (current_line == 1 || current_line == 2 || current_line == 3|| current_line == 4) {
                if (!text_complete && current_time > last_animation) {
                    if (c == 0 || c == 2) c += 1; else c -= 1;
                    last_animation = current_time + 500;
                }
                draw_sprite_ext(spr_TemmieDialog, c, obj_Camera.x - 200, obj_Camera.y + 30, spr_scale, spr_scale, 0, c_white, 1);
            }


            draw_set_color(c_white);
            draw_text(obj_Camera.x -100 , obj_Camera.y + 50, string_copy(dialogue[current_line], 1, text_index));
        }
    }
}
