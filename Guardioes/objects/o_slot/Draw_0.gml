draw_self();
taman = array_length(O_Gerencia_Itens.inventario.items_inventario)
if(variable_instance_exists(O_Gerencia_Itens.inventario.items_inventario[indice], "sprite")){
	var sprite = O_Gerencia_Itens.inventario.items_inventario[indice].sprite
	if(is_arrastado){
		O_inventario_hud.slot_arrastado = O_inventario_hud.slots[indice];
		_pos_items_x = O_mouse.x;
		_pos_item_y = O_mouse.y;
	} else{
		_pos_items_x = O_inventario_hud.slots[indice].x;
		_pos_item_y = O_inventario_hud.slots[indice].y;
	}
	draw_sprite(
		O_Gerencia_Itens.inventario.items_inventario[indice].sprite,
		0,
		_pos_items_x,
		_pos_item_y
	);
}