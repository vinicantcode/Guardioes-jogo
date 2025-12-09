if(mouse_check_button(mb_left) and !click_cooldown and place_meeting(x, y, O_mouse)){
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