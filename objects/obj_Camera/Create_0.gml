target_ = obj_Chara;
	
width_ = camera_get_view_width(view_camera[0]); 
height_ = camera_get_view_height(view_camera[0]);

camera_follow = true;
camera_lock = false;

world_w = room_width;
world_h = room_height;

// initialize camera with character position
if (instance_exists(target_)) {
    x = target_.x;
    y = target_.y;
}
else
{
    x = width_/2;
    y = height_/2;
}

// Base dimensions (The size of your view when Zoom is 1.0)
base_width = 640;  // Replace with your project's default width
base_height = 480; // Replace with your project's default height

zoom = 1;
zoom_target = 1; 
zoom_spd = 0.05;  

shake_mag = 0;    
shake_length = 0;
target_y = y;
target_x = x;