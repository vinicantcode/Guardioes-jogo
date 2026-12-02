var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)

if(point_in_rectangle(
			_mx,
			_my,
			bbox_left,
			bbox_top,
			bbox_right,
			bbox_bottom
		)
	){
		active_sprite = s_botao_sair_selecionado
		if(device_mouse_check_button_pressed(0, mb_left)){
		    Obj_manager.toggle_pause()
			game_restart();
			layer_set_visible("Menu",false);
		}

} else {
	active_sprite = s_botao_sair_normal
}


if(device_mouse_check_button_released(0, mb_left)){
	active_sprite = spr_btn_menu_unpressed
}

