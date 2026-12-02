is_passado = false;

progredir = function(_id_azulejo){
	if(id_azulejo == _id_azulejo){
		obj_mundo.ativar_trigger_azulejo(_id_azulejo);
		instance_destroy(self, true);
	}
}

depth = 750;