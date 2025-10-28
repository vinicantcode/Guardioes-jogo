var is_mouse_sobre_slot_arrastado = false;

if(variable_instance_exists(slot_arrastado, "click_flag")){
	is_mouse_sobre_slot_arrastado = point_in_rectangle(mouse_x, mouse_y, slot_arrastado.bbox_left, slot_arrastado.bbox_top, slot_arrastado.bbox_right, slot_arrastado.bbox_bottom);
}

if(is_transicao){
	if(is_aberto){
		if(inventario.y >= inventario_target_y){
			inventario.y -= velocidade_de_trasicao;
			/*
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y -= velocidade_de_trasicao;
			}
			*/
		}
		if(inventario.y <= inventario_target_y){
			inventario.y = inventario_target_y;
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y = inventario_target_y + inventario_h/2;
			}
			is_transicao = false;
		}
		
	} else{
		if(inventario.y <= gui_h){
			inventario.y += velocidade_de_trasicao;
			/*
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y += velocidade_de_trasicao;
			}
			*/
		}
	
		if(inventario.y >= gui_h){
			inventario.y = gui_h;
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y = gui_h + inventario_h;
			}
			instance_destroy(inventario);
			slots_destruir(slots);
			is_transicao = false;
		}
		
	}
}

if(instance_exists(o_inventario)){
	for(var i = 0; i < array_length(slots); i++){
		slots[i].y = inventario.y + slot_h;
	}
}

if(variable_instance_exists(slot_arrastado, "indice") and mouse_check_button_released(mb_left)){
		if(!point_in_rectangle(mouse_x, mouse_y, inventario.bbox_left, inventario.bbox_top, inventario.bbox_right, inventario.bbox_bottom)){
			O_Gerencia_Itens.inventario.dropar_item(O_Player,O_Player.ultima_direcao_horizontal, slots);
		}
	
		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(point_in_rectangle(mouse_x, mouse_y, slots[i].bbox_left, slots[i].bbox_top, slots[i].bbox_right, slots[i].bbox_bottom)){
				O_Gerencia_Itens.inventario.trocar_item(slot_arrastado.indice, i);
			}
		}

	slots[slot_arrastado.indice].is_arrastado = false;
}

if( is_mouse_sobre_slot_arrastado and slot_arrastado.click_flag and mouse_check_button_pressed(mb_left)){
	global.paused = true;
	draw_sprite_especial_flag = true;
} else if(mouse_check_button_pressed(mb_left)){
	global.paused = false;
	draw_sprite_especial_flag = false;
}