//retorna se todos os islots de um inventário (uma array de objetos) existem
//@param array de slots
function slots_existem(_slots){
	for(var i = 0; i < array_length(_slots); i++){
		if(instance_exists(_slots[i])){
			return false;
		}
	}
	return true;
}