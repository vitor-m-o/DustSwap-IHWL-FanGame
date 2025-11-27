border_l = 320 - (current_width/2);
border_r = 320 + (current_width/2);
border_u = 384 - current_height;
border_d = 384;

if (obj_Soul.control)
{
	obj_Soul.x = clamp(obj_Soul.x, border_l + 10, border_r - 9);
	obj_Soul.y = clamp(obj_Soul.y, border_u + 11, border_d - 8);
}

// draw background
//draw_sprite_ext(spr_FightBack, 0, 28, 0, 0.2, 0.2, 0, c_white, 0.8);

// set transparency
draw_set_alpha(1);

// draw the white part of the bullet board
draw_set_color(c_white);
draw_rectangle(border_l - 3.5, border_u - 3.5, border_l + 3.5, border_d + 3.5, false);
draw_rectangle(border_r - 3.5, border_u - 3.5, border_l + 3.5, border_u + 3.5, false);
draw_rectangle(border_r - 3.5, border_d - 3.5, border_l + 3.5, border_d + 3.5, false);
draw_rectangle(border_r - 3.5, border_u - 3.5, border_r + 3.5, border_d + 3.5, false);

// blur the black part of the bulllet board
draw_set_color(c_black);
draw_rectangle(border_l, border_u, border_r, border_d, false);