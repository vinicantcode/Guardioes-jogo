puzzle_objetos = [o_alavanca, o_alavanca, o_alavanca, o_alavanca, o_alavanca, obj_placa_pressao, o_parede_desativavel_lateral]
puzzle_atualizar_instancias();

puzzle_condicao = function(objeto_instancia){
	// condição somente utilizada nas alavancas
	if(objeto_instancia.object_index == o_alavanca or objeto_instancia.object_index == obj_placa_pressao){
		return objeto_instancia.ativada;
	}else{
		return true;
	}
}

puzzle_vitoria = function(){
	//desativação da parede
	if(!is_finished){
		for(var i = 0; i < array_length(puzzle_objetos_instacias); i++){
			if(object_get_parent(puzzle_objetos_instacias[i].object_index) == obj_solido_desativavel){
				puzzle_objetos_instacias[i].desativar_solido();
				obj_controlador_camera.focar_ponto_temp(puzzle_objetos_instacias[i], O_Player, 2)
			}
		}
	}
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