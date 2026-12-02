sprite_index = -1 
control_screen_ratio_x = 1/4;
control_screen_ratio_y = 1/2;
active_sprite = spr_btn_restaurar_unpressed;
var sprite_w = sprite_get_width(active_sprite)
var sprite_h = sprite_get_height(active_sprite)
var _offset_x = 32
var _offset_y = 48
var _height = display_get_gui_height();
var _width = display_get_gui_width();
var _center_x = _width-floor(_width*control_screen_ratio_x)+sprite_w/2+_offset_x
var _center_y =  _height*control_screen_ratio_y+sprite_h/2+_offset_y
control_area = {
	bottom: _center_y+sprite_h/2,
	right:  _center_x+sprite_w/2,
	left:   _center_x-sprite_w/2,
	top:    _center_y-sprite_h/2,
	center_x: _center_x,
	center_y: _center_y,
}
