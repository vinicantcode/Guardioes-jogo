resultado_do_trigger = function(){
	instance_create_layer(x, y, "items", obj_pedaco_azulejo1);
	inventario_checado.retirar_item_array(global.lista_item.projeteis);
}