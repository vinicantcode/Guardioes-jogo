if(is_aberto){
	with(O_Gerencia_Itens){
		for(var i = 0; i < array_length(inventario.items_inventario); i++){
			if(inventario.items_inventario[i] != 0){
				draw_sprite(
					inventario.items_inventario[i].sprite,
					0,
					O_inventario_hud.slots[i].x,
					O_inventario_hud.slots[i].y
				);
			}
		}
	

		for(var i = 0; i < array_length(inventario.items_inventario); i++){
			if(O_inventario_hud.slots[i].is_selecionado and inventario.items_inventario[i] != 0){
				draw_sprite(
					inventario.items_inventario[i].sprite,
					0,
					O_Player.x,
					O_Player.y - (O_Player.sprite_height + sprite_get_height(inventario.items_inventario[i].sprite))/2
				);
			}
		}
	}
}