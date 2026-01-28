resultado_do_trigger = function(){
	instance_create_layer(obj_spawn_pos.x, obj_spawn_pos.y, "Colisoes", obj_escada_cima_alcapao);
	inventario_checado.retirar_item_array(global.lista_item.franca_bandeira);
}