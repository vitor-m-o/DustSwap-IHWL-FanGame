//draw_sprite_ext(spr_Chara, c, x, y + 25, -1, 1, 180, c_black, 0.4);
if (chara_visible)
{
	draw_sprite_ext(spr_Chara, c, x, y, chara_x_scale, chara_y_scale, 0, c_white, 1);
}
else
{
	draw_sprite_ext(spr_Chara, c, x, y, chara_x_scale, chara_y_scale, 0, c_black, 1);
}