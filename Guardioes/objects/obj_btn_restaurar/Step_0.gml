if(!global.is_touch_control_enabled){
	return;
}

if(global.receita_disponivel){
	active_sprite = spr_btn_restaurar_unpressed_detected
} else{
	active_sprite = spr_btn_restaurar_unpressed
}

var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(device_mouse_check_button_pressed(0, mb_left) and 
	point_in_rectangle(
		_mx,
		_my,
		control_area.left,
		control_area.top,
		control_area.right,
		control_area.bottom
	)
){
	active_sprite = spr_btn_restaurar_pressed
	if(instance_exists(O_Player)){
		O_Player.restaurar()
	}
}

if(device_mouse_check_button_released(0, mb_left)){
	active_sprite = spr_btn_restaurar_unpressed
}