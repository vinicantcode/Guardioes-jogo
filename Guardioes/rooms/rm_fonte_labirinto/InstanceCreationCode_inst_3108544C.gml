resultado_do_trigger = function(){
	var _azulejo = instance_create_layer(x, y, "items", obj_pedaco_azulejo2);
	obj_controlador_camera.focar_ponto_temp(_azulejo, O_Player, 2)
	inventario_checado.retirar_item_array(global.lista_item.projeteis);
}