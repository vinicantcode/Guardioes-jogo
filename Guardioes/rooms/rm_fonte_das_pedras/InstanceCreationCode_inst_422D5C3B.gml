puzzle_objetos = [o_alavanca, o_alavanca, o_alavanca, o_alavanca, o_alavanca]
puzzle_atualizar_instancias();

puzzle_condicao = function(objeto_instancia){
	// condição somente utilizada nas alavancas
	if(objeto_instancia.object_index == o_alavanca){
		return objeto_instancia.ativada;
	}else{
		return true;
	}
}

puzzle_vitoria = function(){
	var premio = instance_create_layer(x+40, y+100, "items", obj_chave);
	obj_controlador_camera.focar_ponto_temp(premio, O_Player, 2)
}