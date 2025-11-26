if(mouse_check_button(mb_left) and place_meeting(x, y, O_mouse)){
	with(obj_controlador_jornal){
		if(pagina_indice < num_paginas+2){
			pagina_indice +=2;
			atualizar();
		}
	}
}