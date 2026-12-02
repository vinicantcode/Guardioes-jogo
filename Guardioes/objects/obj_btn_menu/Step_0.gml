if(!global.is_touch_control_enabled and !O_inventario_hud.is_aberto){
	return;
}
var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(device_mouse_check_button_pressed(0, mb_left)){
	if(point_in_rectangle(
			_mx,
			_my,
			control_area.left,
			control_area.top,
			control_area.right,
			control_area.bottom
		)
	){
		active_sprite = spr_btn_menu_pressed
	    Obj_manager.toggle_pause()
	}
}

if(device_mouse_check_button_released(0, mb_left)){
	active_sprite = spr_btn_menu_unpressed
}