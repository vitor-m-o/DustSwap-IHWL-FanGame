target_ = obj_Chara;
width_ = camera_get_view_width(view_camera[0]); 
height_ = camera_get_view_height(view_camera[0]);

camera_follow = true;

world_w = room_width;
world_h = room_height;

// initialize camera with character position
if (instance_exists(target_)) {
    x = target_.x;
    y = target_.y;
}