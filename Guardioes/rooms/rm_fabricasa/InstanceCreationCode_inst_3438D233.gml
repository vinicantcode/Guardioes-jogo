puzzle_objetos = [o_alavanca, o_alavanca, o_alavanca, o_alavanca, o_alavanca, o_parede_desativavel_lateral]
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
	//desativação da parede
	for(var i = 0; i < array_length(puzzle_objetos_instacias); i++){
		if(object_get_parent(puzzle_objetos_instacias[i].object_index) == obj_solido_desativavel){
			puzzle_objetos_instacias[i].desativar_solido();
			obj_controlador_camera.objeto_seguido = puzzle_objetos_instacias[i];
			O_Player.alarm[0] = 2 * game_get_speed(gamespeed_fps);
		}
	}
}