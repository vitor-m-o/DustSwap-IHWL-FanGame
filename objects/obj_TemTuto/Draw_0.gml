if (papaya) {
	draw_set_color(c_white);
	draw_sprite_ext(spr_PapyrusLeftArm, 0, x + armL_offset[0], y + armL_offset[1] + arms_swing, papyrus_scale, papyrus_scale, 0, c_white, 1);
	draw_sprite_ext(spr_PapyrusTorso, 0, x + body_offset[0], y + body_offset[1] + torso_swing, papyrus_scale, papyrus_scale, 0, c_white, 1);
	draw_sprite_ext(spr_PapyrusRightArm, 0, x + armR_offset[0], y + armR_offset[1] + arms_swing, papyrus_scale, papyrus_scale, 0, c_white, 1);

}