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
	
	var id_caixa = instance_create_layer(obj_spawn_pos.x, obj_spawn_pos.y, "items", o_caixa_de_madeira)
	obj_controlador_camera.focar_ponto_temp(id_caixa, O_Player, 2)
	is_finished = true;
}

puzzle_restart = function(){
	//ativação da parede
	if(is_finished){
		for(var i = 0; i < array_length(puzzle_objetos_instacias); i++){
			if(object_get_parent(puzzle_objetos_instacias[i].object_index) == obj_solido_desativavel){
				puzzle_objetos_instacias[i].ativar_solido();
				obj_controlador_camera.focar_ponto_temp(puzzle_objetos_instacias[i], O_Player, 2)
			}
		}
		is_finished = false;
	}
}