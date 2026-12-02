sprite_index = -1 
treshold = 0.15
control_screen_ratio_x = 1/4;
control_screen_ratio_y = 1/2;
var _height = display_get_gui_height();
var _width = display_get_gui_width();
var _offset_x = 10
var _offset_y = -5

var _bottom= _height + _offset_y
var _right=  floor(_width*control_screen_ratio_x) + _offset_x
var _left=   0 + _offset_x
var _top=    0 + control_screen_ratio_y * _height + _offset_y

control_area = {
	bottom: _bottom,
	right:  _right,
	left:   _left,
	top:    _top,
	center_x: (_left+_right)/2,
	center_y: (_top+_bottom)/2,
}
joy_x = 0
joy_y = 0
joy_sprite_x      = control_area.center_x
joy_sprite_x_lay1 = control_area.center_x
joy_sprite_x_lay2 =	control_area.center_x
joy_sprite_x_lay3 =	control_area.center_x
joy_sprite_y      =	control_area.center_y
joy_sprite_y_lay1 =	control_area.center_y
joy_sprite_y_lay2 =	control_area.center_y
joy_sprite_y_lay3 =	control_area.center_y

active = false
