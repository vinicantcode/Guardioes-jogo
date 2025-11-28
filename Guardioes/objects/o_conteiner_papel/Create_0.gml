texto = [];
sprites = [];
objetos = [];
instancias_objetos = []
padding = 0;

function limpar(){
	sprite_index = -1;
	var arrays_limpadas = [texto, sprites, objetos];
	for(var i = 0; i <= array_length(texto); i++){
		array_pop(texto)
	}

	for(var i = 0; i <= array_length(sprites); i++){
		array_pop(sprites)
	}
	
	for(var i = 0; i <= array_length(objetos); i++){
		array_pop(objetos)
	}

	for(var i = 0; i <= array_length(instancias_objetos); i++){
		var _id = array_pop(instancias_objetos);
		if(_id != undefined){
			instance_destroy(_id, true);
		}
	}
	padding = 0;
}

function limpar_assets(){
	var arrays_limpadas = [texto, sprites, objetos];
	for(var i = 0; i <= array_length(texto); i++){
		array_pop(texto)
	}

	for(var i = 0; i <= array_length(sprites); i++){
		array_pop(sprites)
	}
	
	for(var i = 0; i <= array_length(objetos); i++){
		array_pop(objetos)
	}

	for(var i = 0; i <= array_length(instancias_objetos); i++){
		var _id = array_pop(instancias_objetos);
		if(_id != undefined){
			instance_destroy(_id, true);
		}
	}
}