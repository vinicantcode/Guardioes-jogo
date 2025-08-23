function slots_destruir(_slots){
	for(var i = 0; i < array_length(_slots); i++){
		instance_destroy(_slots[i]);
	}
}