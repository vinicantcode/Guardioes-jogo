var is_mouse_sobre_slot_arrastado = false;
var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(slot_arrastado != -1){
	is_mouse_sobre_slot_arrastado = point_in_rectangle(_mx, _my, slot_arrastado.bbox_left, slot_arrastado.bbox_top, slot_arrastado.bbox_right, slot_arrastado.bbox_bottom);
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
			slot_arrastado = -1;
		}
		
	}
}

if(instance_exists(o_inventario)){
	for(var i = 0; i < array_length(slots); i++){
		slots[i].y = inventario.y + inventario_h/2;
	}
}

if(slot_arrastado != -1 and mouse_check_button_released(mb_left)){
		if(instance_exists(O_Player) and !point_in_rectangle(_mx, _my, inventario.bbox_left, inventario.bbox_top, inventario.bbox_right, inventario.bbox_bottom) and !point_in_rectangle(_mx, _my, o_conteiner_papel.bbox_left, o_conteiner_papel.bbox_top, o_conteiner_papel.bbox_right, o_conteiner_papel.bbox_bottom)){
			var is_zone_free_colisions = !TileSolido(O_Player.x + O_Player.sprite_width * O_Player.ultima_direcao_horizontal*1.5,
						  O_Player.y) and 
						  place_empty(O_Player.x + O_Player.sprite_width * O_Player.ultima_direcao_horizontal*1.5, O_Player.y, O_Solido)
			if(is_zone_free_colisions){
								O_Gerencia_Itens.inventario.dropar_item(O_Player,O_Player.ultima_direcao_horizontal, slots);
			}
		}
	
		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(point_in_rectangle(_mx, _my, slots[i].bbox_left, slots[i].bbox_top, slots[i].bbox_right, slots[i].bbox_bottom) ){
				O_Gerencia_Itens.inventario.trocar_item(slot_arrastado.indice, i);
			}
		}

	slots[slot_arrastado.indice].is_arrastado = false;
}

/*
if( is_mouse_sobre_slot_arrastado and O_mouse.click_flag and mouse_check_button_pressed(mb_left) and !is_undefined(O_Gerencia_Itens.inventario.items_inventario[slot_arrastado.indice].sprite_close_up)){
	global.paused = true;
	draw_sprite_especial_flag = true;
}else if(mouse_check_button_pressed(mb_left) and !(point_in_rectangle(_mx, _my, o_conteiner_papel.bbox_left, o_conteiner_papel.bbox_top, o_conteiner_papel.bbox_right, o_conteiner_papel.bbox_bottom) or is_mouse_sobre_slot_arrastado)){
	global.paused = false;
	draw_sprite_especial_flag = false;
	o_conteiner_papel.limpar();
	//o_conteiner_papel.texto =;
}

if(draw_sprite_especial_flag){
	temp_item = O_Gerencia_Itens.inventario.items_inventario[slot_arrastado.indice];
    o_conteiner_papel.sprite_index = temp_item.sprite_close_up;
	//o_conteiner_papel.texto = temp_item.texto;
}
*/