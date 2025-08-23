for(var i = 0; i < array_length(O_Gerencia_Itens.inventario.items_inventario); i++){
	var item = O_Gerencia_Itens.inventario.items_inventario[i];
	if( item != 0 and instance_exists(O_inventario_hud.slots[i]) and O_inventario_hud.slots[i].is_selecionado){
		instance_create_layer(
		(x + sprite_width),
		y,
		"items",
		ds_map_find_value(global.mapa_item_objeto, O_Gerencia_Itens.inventario.items_inventario[i])
		);
		O_Gerencia_Itens.inventario.items_inventario[i] = 0;
	}
}