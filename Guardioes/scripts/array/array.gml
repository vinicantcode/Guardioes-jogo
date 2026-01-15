function array_get_subarray(_inicio, _fim, _array){
	var _array_retorno = [];
	if(!is_array(_array)){
		_array = [_array]
	}
	
	if(_inicio < 0 or _fim > array_length(_array)){
		return -1;
	}
	
	for(var i = _inicio; i < _fim; i++){
	if( variable_instance_exists(_array[i], "nome") and _array[i].nome == "Cascalho"){
		show_debug_message("casacalho");
	}
		array_push(_array_retorno, _array[i]);
	}
	
	return _array_retorno;
}

function array_check(_array, value){
	size = array_length(_array);
	for(var i = 0; i < size; i++){
		if(array[i] == value){
			return true;
		}
	}
	
	return false;
} 