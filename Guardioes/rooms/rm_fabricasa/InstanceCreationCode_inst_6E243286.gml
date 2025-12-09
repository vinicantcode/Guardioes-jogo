puzzle_objetos = [o_botao, o_parede_desativavel_lateral]
puzzle_atualizar_instancias();

puzzle_condicao = function(objeto_instancia){
	return true;
}

puzzle_vitoria = function(){
	//desativação da parede
	for(var i = 0; i < array_length(puzzle_objetos_instacias); i++){
		if(object_get_parent(puzzle_objetos_instacias[i].object_index) == obj_solido_desativavel){
			puzzle_objetos_instacias[i].desativar_solido();
			obj_controlador_camera.focar_ponto_temp(puzzle_objetos_instacias[i], O_Player, 2)
		}
	}
}