var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(mouse_check_button(mb_left) and !click_cooldown and 
	point_in_rectangle(
		_mx,
		_my,
		bbox_left,
		bbox_top,
		bbox_right,
		bbox_bottom
	)){
	with(obj_controlador_jornal){
		if(pagina_indice+2 < num_paginas){
			pagina_indice +=2;
			atualizar();
			click_cooldown = true
			alarm[0] = 1.5 * game_get_speed(gamespeed_fps);
		}
	}
}

show_debug_message(instance_number(object_index))