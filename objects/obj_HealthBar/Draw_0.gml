if (obj_Fight.waiting_animation_health)
{
	draw_set_color(c_black);
	draw_rectangle(x - 2, y - 2, x + 2 + bar_width, y + 2 + bar_height, false);
	draw_set_color(c_gray);
	draw_rectangle(x, y, x + bar_width, y + bar_height, false);
	draw_set_color(c_green);
	draw_rectangle(x, y, x + lerp(0, bar_width, drawn_hp / max_hp), y + bar_height, false);
	draw_set_color(c_white);
}