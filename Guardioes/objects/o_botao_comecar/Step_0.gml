if(ativado){
	return
}
var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(point_in_rectangle(
		_mx,
		_my,
		bbox_left,
		bbox_top,
		bbox_right,
		bbox_bottom
	)){
	if(device_mouse_check_button_pressed(0, mb_left)){
		sprite_index = spr_btn_start_pressed
		ativado = true
	} else{
		sprite_index = spr_btn_start_hover
	}
} else{
	sprite_index = s_botao
}