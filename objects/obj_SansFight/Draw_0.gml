draw_set_color(c_white);

if (obj_Slash.image_alpha == 1)
{
	draw_sprite_ext(spr_SansMiss, image_index, x + miss_offset[0], y + miss_offset[1], scale, scale, 0, color, 1);
}
else if (obj_Fight.waiting_animation_miss)
{
	draw_sprite_ext(spr_SansRecover, image_index, x + rec_offset[0], y + rec_offset[1], scale, scale, 0, color, 1);
}
else
{
	//draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_SansLeg, 0, x + legs_offset[0], y + legs_offset[1], scale, scale, 0, color, 1);
	draw_sprite_ext(spr_SansTorso, 0, x + torso_offset[0], y + torso_offset[1] + torso_swing, scale, scale, 0, color, 1);
	draw_sprite_ext(spr_SansHead, 0, x + head_offset[0], y + head_offset[1], scale, scale, 0, color, 1);
	//draw_sprite_ext(spr_PapyrusRightArm, 0, x + armR_offset[0], y + armR_offset[1] + arms_swing, papyrus_scale, papyrus_scale, 0, c_white, 1);
	//draw_sprite_ext(spr_PapyrusCoatDetail, 0, x + detail[0], y + detail[1], 1.5, 1.5, detail_swing, c_white, 1);
}