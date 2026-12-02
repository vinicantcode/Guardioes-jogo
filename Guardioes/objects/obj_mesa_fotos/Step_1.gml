if(!is_showing_foto){
	return
}

if(!global.is_mobile and keyboard_check_pressed(vk_anykey)){
	if(global.is_touch_control_enabled){
		global.is_touch_control_enabled = false
	}
	is_showing_foto = false
}

var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(device_mouse_check_button_pressed(0, mb_any) and
!point_in_rectangle(
	_mx,
	_my,
	area.left,
	area.top,
	area.right,
	area.bottom
)){
	if(!global.is_touch_control_enabled){
		global.is_touch_control_enabled = true
	}
	is_showing_foto = false
}