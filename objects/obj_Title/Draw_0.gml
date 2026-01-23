var results = video_draw();

if (results[0] == 0) {
    draw_surface_stretched(results[1], 0, room_height / 8, room_width, room_height / 2 + room_height / 4);
}