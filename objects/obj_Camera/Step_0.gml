zoom = lerp(zoom, zoom_target, zoom_spd);

var zoom_w = round(width_ * zoom);
var zoom_h = round(height_ * zoom);

camera_set_view_size(view_camera[0], zoom_w, zoom_h);

if (camera_follow) 
{
	if (instance_exists(target_))
	{
		// soft camera move
	    x = lerp(x, target_.x, 0.1);
	    y = lerp(y, target_.y, 0.1);
	}
	// cenary limits
	x = clamp(x, zoom_w/2, world_w - zoom_w/2 );
	y = clamp(y, zoom_h/2, world_h - zoom_h/2 );
	
}
else if (camera_lock)
{
	x = lerp(x, target_x, 0.1);
	y = lerp(y, target_y, 0.1);
	x = clamp(x, zoom_w/2, world_w - zoom_w/2 );
	y = clamp(y, zoom_h/2, world_h - zoom_h/2 );
}
var cam_x = x - zoom_w/2;
var cam_y = y - zoom_h/2;

if (shake_mag > 0) {
    cam_x += random_range(-shake_mag, shake_mag);
    cam_y += random_range(-shake_mag, shake_mag);
    
    shake_mag -= (1 / shake_length);
    if (shake_mag <= 0) shake_mag = 0;
}

camera_set_view_pos(view_camera[0], cam_x, cam_y);

