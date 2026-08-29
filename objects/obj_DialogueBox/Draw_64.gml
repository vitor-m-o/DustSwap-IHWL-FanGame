draw_set_font(fnt_Dialogue);

// generic dialogue
if (dialogue && visible_ui) {
    if (current_line != array_length(dialogue)) +1{
        if (current_time > last_time) {

			draw_set_color(c_white);
			draw_rectangle(28, 344, 612, 480, false);

			draw_set_color(c_black);
			draw_rectangle(34, 350, 606, 474, false);

            if (current_line == 0) draw_sprite_ext(sprite_dialogue, 1, 120, 410, spr_scale, spr_scale, 0, c_white, 1);

            if (current_line >0 ) {
                if (!text_complete && current_time > last_animation) {
					if (animate)
					{
						if (c == 0 || c == 2) c += 1; else c -= 1;
					}
                    last_animation = current_time + 50;
                }
                draw_sprite_ext(sprite_dialogue, c, 120, 410, spr_scale, spr_scale, 0, c_white, 1);
            }

			if (sprite_dialogue = spr_None)
			{
				text_width = 550;
				x_text = 50;
			}
			else
			{
				text_width = 400;
				x_text = 180;
			}
            draw_set_color(c_white);
            draw_text_ext(x_text, 370, string_copy(dialogue_text[current_line], 1, text_index), 35, text_width);
        }
    }
}
