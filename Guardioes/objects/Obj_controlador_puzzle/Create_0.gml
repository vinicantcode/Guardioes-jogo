puzzle_objetos = [];
puzzle_objetos_instacias = [];

puzzle_atualizar_instancias = function(){
	var _puzzle_objetos_instacias = [];
	var _id = noone;
	for(var i = 0; i < array_length(puzzle_objetos); i++){
		with(puzzle_objetos[i]){
			_id = (puzzle_id != -1)? id : noone;
		}
		if(_id != noone){
			array_push(_puzzle_objetos_instacias, _id);
		}
	}
	puzzle_objetos_instacias = _puzzle_objetos_instacias;
}

puzzle_condicao = function(objeto_instancia){
	show_error("metodo abstrato sem declaração utilizado", true);
}

puzzle_vitoria = function(){
	show_error("metodo abstrato sem declaração utilizado", true);
}

puzzle_checar_condicao = function(){
	var condicao_atingida = false;
	for(var i = 0; i < array_length(puzzle_objetos_instacias); i++){
		if(!puzzle_condicao(puzzle_objetos_instacias[i])){
			condicao_atingida = false;
			exit;
		}
	}
	puzzle_vitoria();
}

