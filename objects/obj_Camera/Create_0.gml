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
// Base dimensions (The size of your view when Zoom is 1.0)
base_width = 640;  // Replace with your project's default width
base_height = 480; // Replace with your project's default height

zoom_level = 1;    // 1 = Normal, 0.5 = Zoomed In (2x), 2 = Zoomed Out
target_zoom = 1;   // For smooth interpolation

// Get the aspect ratio (e.g., 1.33 for 4:3 or 1.77 for 16:9)
aspect_ratio = base_width / base_height;

// Toggle for the "Keep Pixel Size" experiment
keep_pixel_size_window = false;