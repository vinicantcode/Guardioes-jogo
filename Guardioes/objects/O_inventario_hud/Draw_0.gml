var _pos_items_x = 0;
var _pos_item_y = 0;
if(is_aberto){
		for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
			if(O_Gerencia_Itens.inventario.items_inventario[i] != 0){
				if(slots[i].is_arrastado){
					slot_arrastado = slots[i];
					_pos_items_x = mouse_x;
					_pos_item_y = mouse_y;
				} else{
					_pos_items_x = slots[i].x;
					_pos_item_y = slots[i].y
				}
				draw_sprite(
					O_Gerencia_Itens.inventario.items_inventario[i].sprite,
					0,
					_pos_items_x,
					_pos_item_y
				);
			}
		}
	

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