function array_equals_deep(_items_array1, _items_array2){
	var iguais = true;
	if(array_length(_items_array1) != array_length(_items_array2)){
		return false;
	}
	if(array_length(_items_array1) == array_length(_items_array2)){
		for(var i = 0; i < array_length(_items_array1); i++){
			if(!variable_instance_exists(_items_array1[i], "nome") or !variable_instance_exists(_items_array2[i], "nome")){
				return false
			}
			if(_items_array1[i].nome != _items_array2[i].nome){
				iguais = false;
				break;
			}
		}
	}

	return iguais;
}