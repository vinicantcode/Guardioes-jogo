if(is_aberto){
		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(slots[i].is_selecionado and O_Gerencia_Itens.inventario.items_inventario[i] != 0){
				draw_sprite(
					O_Gerencia_Itens.inventario.items_inventario[i].sprite,
					0,
					O_Player.x,
					O_Player.y - (O_Player.sprite_height + sprite_get_height(O_Gerencia_Itens.inventario.items_inventario[i].sprite))/2
				);
			}
		}
}
