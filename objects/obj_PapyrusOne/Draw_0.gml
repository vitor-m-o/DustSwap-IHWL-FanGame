draw_set_color(c_white);
//draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
draw_sprite_ext(spr_PapyrusLegs, 0, x + legs_offset[0], y + legs_offset[1], 1.5, 1.5, 0, c_white, 1);
draw_sprite_ext(spr_PapyrusRightArm, 0, x + armR_offset[0], y + armR_offset[1] + arms_swing, 1.5, 1.5, 0, c_white, 1);
draw_sprite_ext(spr_PapyrusTorso, 0, x + body_offset[0], y + body_offset[1] + torso_swing, 1.5, 1.5, 0, c_white, 1);
draw_sprite_ext(spr_PapyrusLeftArm, 0, x + armL_offset[0], y + armL_offset[1] + arms_swing, 1.5, 1.5, 0, c_white, 1);
draw_sprite_ext(spr_PapyrusHead, 0, x + head_offset[0], y + head_offset[1] + head_swing, 1.5, 1.5, 0, c_white, 1);
draw_sprite_ext(spr_PapyrusCoatDetail, 0, x + detail[0], y + detail[1], 1.5, 1.5, detail_swing, c_white, 1);

