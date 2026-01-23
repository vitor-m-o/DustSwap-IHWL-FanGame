var _cam_x = camera_get_view_x(view_camera[0]);
var _cam_y = camera_get_view_y(view_camera[0]);
var _cam_w = camera_get_view_width(view_camera[0]);

if (global.RainIntensity > 0)
{
	var _qt = global.RainIntensity * 20; 
    
	repeat(_qt)
	{
	    var _xx = _cam_x + random(_cam_w + 100) - 50;
	    part_particles_create(global.P_System, _xx, _cam_y - 10, global.pt_Rain, 1);
	}
	
	if (random(100) < 35) {

	    var _xx = 190 + irandom(room_width - 440);
	    var _yy = irandom(room_height);

	    part_particles_create(global.P_System, _xx, _yy, global.pt_Splash, 1);
	}
}