draw_set_font(fnt_Dialogue_fight);

// generic dialogue
if (dialogue) and (!pause) {
    if (current_line != array_length(dialogue)) +1{
        if (current_time > last_time) {
            if (current_line == 0) draw_sprite_ext(sprite_dialogue, 1, 120, 410, 1, 1, 0, c_white, 1);

            if (current_line >0 ) {
                if (!text_complete && current_time > last_animation) {
                    if (c == 0 || c == 2) c += 1; else c -= 1;
                    last_animation = current_time + 50;
                }
                draw_sprite_ext(sprite_dialogue, c, 120, 410, 1, 1, 0, c_white, 1);
            }

			draw_sprite_ext(spr_textbox_fight,-1,250*2,85*2,2,2,0, c_white, 1);

            draw_set_color(c_black);
            draw_text(264*1.7, 95*1.3, string_copy(dialogue_text[current_line], 1, text_index));
        }
    }
}

