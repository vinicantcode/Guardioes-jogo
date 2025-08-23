if(is_transicao){
	if(is_aberto){
		if(inventario.y >= inventario_target_y){
			inventario.y -= velocidade_de_trasicao;
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y -= velocidade_de_trasicao;
			}
		}
		if(inventario.y <= inventario_target_y){
			inventario.y = inventario_target_y;
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y = inventario_target_y + inventario_h/2;
			}
			is_transicao = false;
		}
		
	} else{
		if(inventario.y <= inventario_y){
			inventario.y += velocidade_de_trasicao;
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y += velocidade_de_trasicao;
			}
		}
	
		if(inventario.y >= inventario_y){
			inventario.y = inventario_y;
			for(var i = 0; i < array_length(slots); i++){
				slots[i].y = inventario_y + inventario_h;
			}
			instance_destroy(inventario);
			slots_destruir(slots);
			is_transicao = false;
		}
		
	}
}