textos = [];
num_textos = 0;
textos_indice = 0;
padding = 4;
proximo_texto = function(){
	textos_indice++;
}

set_textos = function(_textos){
	var _array_textos;
	if(!is_array(_textos)){
		_array_textos = [_textos];
	} else{
		_array_textos = _textos;
	}
	num_textos = array_length(_array_textos);
	textos = _array_textos;
}

reset_textos = function(){
	num_textos = 0;
	textos = [];
}