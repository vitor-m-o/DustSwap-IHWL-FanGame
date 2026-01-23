depth = -9;

// Creation of global system
global.P_System = part_system_create();
part_system_depth(global.P_System, -16000);

// Leave system
global.pt_Leaf = part_type_create();
part_type_sprite(global.pt_Leaf, spr_Leaf, false, false, true); // pixel or sprite
part_type_size(global.pt_Leaf, 0.7, 1, 0, 0);  
//part_type_color3(global.pt_Leaf, c_lime, c_green, c_olive);
part_type_speed(global.pt_Leaf, 0.5, 0.8, 0, 0);
part_type_direction(global.pt_Leaf, 240, 300, 0, 2);
part_type_life(global.pt_Leaf, 20, 50);
part_type_orientation(global.pt_Leaf, -30, 30, 0, 0, 0);
part_type_alpha3(global.pt_Leaf, 1, 0.5, 0);
part_type_gravity(global.pt_Leaf, 0.002, 270);

// Rain system
global.pt_Rain = part_type_create();
part_type_shape(global.pt_Rain, pt_shape_line); 
part_type_size(global.pt_Rain, 0.1, 0.1, 0, 0);
part_type_color1(global.pt_Rain, c_ltgray);
part_type_alpha2(global.pt_Rain, 0.15, 0.05); 
part_type_speed(global.pt_Rain, 5, 7, 0, 0); 
part_type_direction(global.pt_Rain, 280, 280, 0, 0); 
part_type_life(global.pt_Rain, 60, 60); 
part_type_orientation(global.pt_Rain, 0, 0, 0, 0, 1);

// Splash system
global.pt_Splash = part_type_create();
part_type_shape(global.pt_Splash, pt_shape_pixel); 
part_type_color1(global.pt_Splash, c_ltgray); 
part_type_alpha3(global.pt_Splash, 0.8, 0.5, 0); 
part_type_speed(global.pt_Splash, 1, 2, 0, 0); 
part_type_direction(global.pt_Splash, 45, 135, 0, 0); 
part_type_gravity(global.pt_Splash, 0.3, 270); 
part_type_life(global.pt_Splash, 5, 15);