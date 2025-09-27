if !(room=room_Menu) // || room=room_Name if u wanna add another room
{

draw_set_alpha(alpha);
draw_set_color(c_black);
draw_rectangle(0, 0, 640, 480, false);
draw_set_alpha(1);

if (alpha > 0) {
    alpha -= fade_speed;
}
}