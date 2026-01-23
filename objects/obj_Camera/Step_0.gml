if (camera_follow and instance_exists(target_)) {
	
	// soft camera move
    x = lerp(x, target_.x, 1);
    y = lerp(y, target_.y, 1);
	
	// cenary limits
	x = clamp(x, width_/2, world_w - width_/2 );
	y = clamp(y, height_/2, world_h - height_/2 );
	
	// REVIEW THAT AI BULLSHIT CODE LATER
	/*
	// 1. INPUT: Simple mouse wheel zooming
	if (mouse_wheel_up()) target_zoom -= 0.1;
	if (mouse_wheel_down()) target_zoom += 0.1;

	// Clamp zoom so we don't flip the camera or zoom infinitely
	target_zoom = clamp(target_zoom, 0.25, 2.0);

	// 2. SMOOTHING: Gently move current zoom towards target
	zoom_level = lerp(zoom_level, target_zoom, 0.1);

	// 3. CALCULATE NEW SIZE (Maintaining Aspect Ratio)
	// We multiply BOTH width and height by the same 'zoom_level' variable.
	// This guarantees no stretching/squashing.
	var _new_w = base_width * zoom_level;
	var _new_h = base_height * zoom_level;

	// Apply the new size to the camera
	camera_set_view_size(view_camera[0], _new_w, _new_h);

	// 4. RE-CENTERING (Crucial!)
	// When you zoom, the camera shrinks to the top-left corner by default.
	// You must shift the position to keep the player in the center.
	if (instance_exists(obj_Chara)) {
	    var _x = obj_Chara.x - (_new_w / 2);
	    var _y = obj_Chara.y - (_new_h / 2);
    
	    // Clamp to room bounds so we don't see outside the room
	    _x = clamp(_x, 0, room_width - _new_w);
	    _y = clamp(_y, 0, room_height - _new_h);
    
	    camera_set_view_pos(view_camera[0], _x, _y);
	}

	// --- "KEEP PIXEL SIZE" EXPERIMENT ---
	// If you want pixels to stay 1x1 (crisp) while zooming in, 
	// the WINDOW itself must shrink.
	if (keep_pixel_size_window) {
	    // Force the window on desktop to match the camera size exactly
	    if (window_get_width() != _new_w) {
	        window_set_size(_new_w, _new_h);
	        surface_resize(application_surface, _new_w, _new_h);
	    }
	}
	*/
}


camera_set_view_pos(view_camera[0], x - width_/2, y - height_/2);
