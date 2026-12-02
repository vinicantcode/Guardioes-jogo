event_inherited()
controlador_puzzle = noone;

atualizar_puzzle = function(){
	var _instance = noone
	for(var i = 0; i <  instance_number(Obj_controlador_puzzle); i++){
		_instance = instance_find(Obj_controlador_puzzle, i);
		if(_instance.puzzle_id == puzzle_id){
			controlador_puzzle = _instance;
			exit;
		}
	}
	controlador_puzzle = _instance;
}

checar_vitoria = function(){
	controlador_puzzle.puzzle_checar_condicao()
}
