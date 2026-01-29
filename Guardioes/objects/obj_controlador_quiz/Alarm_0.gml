	for(var i = 0; i < qtd_alternativas; i++){
		array_pop(alternativas_instance).alarm[0] = 2;
	}
	obj_npc_fantasma.quiz_end();
	if(instance_exists(obj_block_casarao)){
		obj_block_casarao.progredir(azulejo);
		obj_mundo.quizes_passados[azulejo] = true;
	}