draw_set_font(fnt_Undertale);
if (!options)
{
	draw_sprite_ext(spr_GameTittle, 0, 140, 110, 2, 2, 0, c_white, 1);
	draw_sprite_ext(spr_GameIcon, 0, 280, 190, 2, 2, 0, c_white, 1);
	if (c == 1) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(295, 280, "start");

	if (c == 2) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(288, 310, "options");

	if (c == 3) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(295, 340, "leave");
}
else
{
	draw_text(280, 150, "*");
	if (c == 1) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(295, 150, "volume");

	if (c == 2) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(295, 180, "-");

	if (c == 3) draw_set_color(c_yellow); else draw_set_color(c_white);
	draw_text(295, 210, "back");
}