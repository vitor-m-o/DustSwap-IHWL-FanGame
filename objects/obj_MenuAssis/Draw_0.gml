depth = 999999999999999;
draw_sprite_ext(spr_menubg2, 0, obj_Menu.x_mountain, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, obj_Menu.x_mountain + 178, 379, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg3, 0, obj_Menu.x_mountain + 320, 424, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg2, 0, obj_Menu.x_mountain + 416, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, obj_Menu.x_mountain + 579, 379, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg2, 0, obj_Menu.x_mountain_ext, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, obj_Menu.x_mountain_ext + 178, 379, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg3, 0, obj_Menu.x_mountain_ext + 320, 424, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg2, 0, obj_Menu.x_mountain_ext + 416, 363, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_menubg1, 0, obj_Menu.x_mountain_ext + 579, 379, 1, 1, 0, c_gray, 1);
draw_sprite_ext(spr_team_logo, 0, 474, 446, 0.2, 0.2, 0, c_white, 1);

shader_set(shd_glitch);
var uni_dist = shader_get_uniform(shd_glitch, "u_distancia");
var forca = abs(sin(current_time / 500)) * 0.005;
shader_set_uniform_f(uni_dist, forca);
draw_sprite_ext(spr_team_logo, 0, 474, 446, 0.2, 0.2, 0, c_white, 1);
shader_reset();

shader_set(shd_vignette);
var uni_res = shader_get_uniform(shd_vignette, "u_resolution");
shader_set_uniform_f(uni_res, room_width, room_height);
draw_rectangle(0, 0, room_width, room_height, false);
shader_reset();