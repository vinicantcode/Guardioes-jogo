	for(var i = 0; i < qtd_alternativas; i++){
		var id_alternativa = array_pop(alternativas_instance);
		if(instance_exists(id_alternativa)){
			id_alternativa.alarm[0] = 2;
		}
	}