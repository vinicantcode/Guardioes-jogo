puzzle_objetos = [];
puzzle_objetos_instacias = [];
is_finished = false;

puzzle_atualizar_instancias = function(){
	var _puzzle_objetos_instacias = [];
	var _id = noone;
	var _num_puzzle_instances = array_length(puzzle_objetos); 
	for(var i = 0; i < _num_puzzle_instances; i++){
		var _num_puzzle_object_instances = instance_number(puzzle_objetos[i]);
		for(var j = 0; j < _num_puzzle_object_instances; j++){
			_id = instance_find(puzzle_objetos[i], j).id;
			if(_id != noone and !variable_instance_exists(_id, "puzzle_id")){
				_id.alarm[0] = 5;
				continue;
			}
			if(_id != noone and _id.puzzle_id == puzzle_id){
				array_push(_puzzle_objetos_instacias, _id);
				if(obj_interagivel_puzzle == object_get_parent(_id.object_index)){
					_id.atualizar_puzzle();
				}
			}
		}

	}
	puzzle_objetos_instacias = _puzzle_objetos_instacias;
}

var puzzle_condicao = function(objeto_instancia){
	show_error("metodo abstrato sem declaração utilizado", true);
}

puzzle_vitoria = function(){
	show_error("metodo abstrato sem declaração utilizado", true);
}

puzzle_restart = function(){
	show_error("metodo abstrato sem declaração utilizado", true)
}

puzzle_checar_condicao = function(){
	var condicao_atingida = false;
	for(var i = 0; i < array_length(puzzle_objetos_instacias); i++){
		if(!puzzle_condicao(puzzle_objetos_instacias[i])){
			condicao_atingida = false;
			if(has_restart){
				puzzle_restart();
			}
			exit;
		}
	}
	puzzle_vitoria();
}
