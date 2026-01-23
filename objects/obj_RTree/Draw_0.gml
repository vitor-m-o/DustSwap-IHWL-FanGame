var _sway_offset = sin((current_time + time_offset) / sway_speed) * sway_amount;

var _x1 = x - sprite_xoffset;
var _x2 = x + (sprite_width - sprite_xoffset);
var _y_topo = y - sprite_height; 
var _y_base = y;

draw_sprite_pos(
    sprite_index, image_index, 
    _x1 + _sway_offset, _y_topo, 
    _x2 + _sway_offset, _y_topo,
    _x2, _y_base,               
    _x1, _y_base,              
    1                            
);