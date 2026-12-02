if(!global.is_touch_control_enabled){
	return;
}

var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(device_mouse_check_button(0, mb_left) and point_in_rectangle(
			_mx,
			_my,
			control_area.left,
			control_area.top,
			control_area.right,
			control_area.bottom
		)){
	active = true;
} else if(device_mouse_check_button_released(0, mb_left)) {
	active = false;
	joy_sprite_x      = control_area.center_x
	joy_sprite_x_lay1 = control_area.center_x
	joy_sprite_x_lay2 =	control_area.center_x
	joy_sprite_x_lay3 =	control_area.center_x
	joy_sprite_y      =	control_area.center_y
	joy_sprite_y_lay1 =	control_area.center_y
	joy_sprite_y_lay2 =	control_area.center_y
	joy_sprite_y_lay3 =	control_area.center_y
}


joy_x = 0
joy_y = 0
if(active){
	var _joy_x = clamp((_mx-control_area.center_x)/(control_area.right - control_area.left) , -1, 1)
	if( abs(_joy_x) > treshold)
		joy_x =  _joy_x
	var _joy_y = clamp((_my-control_area.center_y)/(control_area.bottom - control_area.top), -1, 1)
	if(abs(_joy_y) > treshold)
		joy_y =  _joy_y
	joy_sprite_x = round(clamp(_mx, control_area.left, control_area.right))
	var _f1 = 0.75, _f2 = 0.50, _f3 = 0.25
	joy_sprite_x_lay1 = round(control_area.center_x - 0.75*(control_area.center_x - joy_sprite_x))
	joy_sprite_x_lay2 = round(control_area.center_x - 0.50*(control_area.center_x - joy_sprite_x))
	joy_sprite_x_lay3 = round(control_area.center_x - 0.25*(control_area.center_x - joy_sprite_x))

	joy_sprite_y = round(clamp(_my, control_area.top, control_area.bottom))
	joy_sprite_y_lay1 = round(control_area.center_y - 0.75*(control_area.center_y-joy_sprite_y))
	joy_sprite_y_lay2 = round(control_area.center_y - 0.50*(control_area.center_y-joy_sprite_y))
	joy_sprite_y_lay3 = round(control_area.center_y - 0.25*(control_area.center_y-joy_sprite_y))
}

var _p = matrix_get(matrix_projection);
var _v = matrix_get(matrix_view);
