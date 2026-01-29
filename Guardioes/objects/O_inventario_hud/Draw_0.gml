if(is_aberto and instance_exists(O_Player)){
		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(slots[i].is_selecionado and O_Gerencia_Itens.inventario.items_inventario[i] != 0){
				draw_sprite(
					O_Gerencia_Itens.inventario.items_inventario[i].sprite,
					0,
					floor(O_Player.x),
					floor(O_Player.y - (O_Player.sprite_height + sprite_get_height(O_Gerencia_Itens.inventario.items_inventario[i].sprite))/2)
				);
			}
		}
}
