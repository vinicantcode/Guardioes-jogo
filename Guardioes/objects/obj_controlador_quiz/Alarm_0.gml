
	var _num_fantasma = instance_number(obj_npc_fantasma)
		for(var _i = 0; _i < _num_fantasma; _i++){
			var  _id = instance_find(obj_npc_fantasma, _i)
			if(_id.azulejo_id != azulejo){
				continue
			}
			_id.quiz_end();
		}
	if(instance_exists(obj_block_casarao)){
		var _num = instance_number(obj_block_casarao)
		for(var _i = 0; _i < _num; _i++){
			var  _id = instance_find(obj_block_casarao, _i)
			if(_id != noone){
				_id.progredir(azulejo);
			}
		}
		
		obj_mundo.quizes_passados[azulejo] = true;
	}
	fechar_quizz()