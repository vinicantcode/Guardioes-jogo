function slots_criar(_sprite, _obj, _comeco_x, _y, quantidade_de_slots, _espaco_entre_slots, camada_de_instancia){
	var _slots = array_create(quantidade_de_slots);
	var slot_w = sprite_get_width(_sprite);
	var slot_h = sprite_get_height(_sprite);
	var espaco_total_slots =  quantidade_de_slots * slot_w+ ( quantidade_de_slots - 1) * _espaco_entre_slots;
	
	for(var i = 0; i < quantidade_de_slots; i++){
		var slot_x = _comeco_x + i * (slot_w + _espaco_entre_slots);
		//show_debug_message(slot_y);
		//show_debug_message(slot_x);
	
		_slots[i] = instance_create_layer(slot_x, _y,camada_de_instancia, _obj );
		_slots[i].indice = i;
	}
	return _slots;
}