draw_set_color(c_white);
//draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
draw_sprite_ext(spr_TemShopBattle, 0, x + shop_offset[0], y + shop_offset[1] + shop_swing, scale, scale, 0, c_white, 1);
draw_sprite_ext(spr_TemHeadBattle, 0, x + head_offset[0], y + head_offset[1] + head_swing, scale, scale, 0, c_white, 1);
draw_sprite_ext(spr_TemFaceBattle, 0, x + face_offset[0], y + face_offset[1] + face_swing, scale, scale, 0, c_white, 1);
draw_sprite_ext(spr_TemHandBattle, 0, x + hand_offset[0], y + hand_offset[1] + hand_swing, scale, scale, 0, c_white, 1);
//draw_sprite_ext(spr_PapyrusCoatDetail, 0, x + detail[0], y + detail[1], 1.5, 1.5, detail_swing, c_white, 1);

