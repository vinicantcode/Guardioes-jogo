if(!global.is_touch_control_enabled and !O_inventario_hud.is_aberto){
	return;
}

//for(var _i = 0; _i < 5; _i++){
if(device_mouse_check_button_pressed(0, mb_left)){
	var _mx = device_mouse_x_to_gui(0)
	var _my = device_mouse_y_to_gui(0)
	var _is_inside_sprite = point_in_rectangle(
			_mx,
			_my,
			control_area.left,
			control_area.top,
			control_area.right,
			control_area.bottom
		)
	if(_is_inside_sprite){
		activated = true
		active_sprite = spr_btn_inventario
	    O_inventario_hud.abrir_inventario()
	}else if(O_inventario_hud.is_aberto and !point_in_rectangle(
			_mx,
			_my,
			O_inventario_hud.get_inventario_bboxes().left,
			O_inventario_hud.get_inventario_bboxes().top,
			O_inventario_hud.get_inventario_bboxes().right,
			O_inventario_hud.get_inventario_bboxes().bottom
		)){
		O_inventario_hud.abrir_inventario()
		activated = false
	}
}

if(device_mouse_check_button_released(0, mb_left)){
	active_sprite = spr_btn_inventario
	activated = false
}
//}