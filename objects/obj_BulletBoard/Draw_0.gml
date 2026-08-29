border_l = 320 - (current_width/2);
border_r = 320 + (current_width/2);
border_u = 384 - current_height;
border_d = 384;

if (Soul_Control)
{
	obj_Soul.x = clamp(obj_Soul.x, border_l + 12, border_r - 12);
	obj_Soul.y = clamp(obj_Soul.y, border_u + 12, border_d - 10);
}

// draw background
//draw_sprite_ext(spr_FightBack, 0, 28, 0, 0.2, 0.2, 0, c_white, 0.8);

// set transparency
draw_set_alpha(1);

// draw the white part of the bullet board
draw_set_color(c_white);
draw_set_color(#0099FF);
draw_rectangle(border_l - 1.5, border_u - 1.5, border_l + 1.5, border_d + 1.5, false);
draw_rectangle(border_r - 1.5, border_u - 1.5, border_l + 1.5, border_u + 1.5, false);
draw_rectangle(border_r - 1.5, border_d - 1.5, border_l + 1.5, border_d + 1.5, false);
draw_rectangle(border_r - 1.5, border_u - 1.5, border_r + 1.5, border_d + 1.5, false);

// blur the black part of the bulllet board
draw_set_color(c_black);