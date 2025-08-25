if (camera_follow and instance_exists(target_)) {
	
	// soft camera move
    x = lerp(x, target_.x, 0.1);
    y = lerp(y, target_.y, 0.1);
	
	// cenary limits
	x = clamp(x, width_/2, world_w - width_/2 );
	y = clamp(y, height_/2, world_h - height_/2 );
}


camera_set_view_pos(view_camera[0], x - width_/2, y - height_/2);