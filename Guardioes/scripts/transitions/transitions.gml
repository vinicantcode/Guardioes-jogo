global.mid_transition = false;
global.room_target = -1;
global.transition_type_in = -1;

function transition_place_sequence(_type){
	if(sequence_exists(_type) and layer_exists("transition")) {
		layer_sequence_create("transition", 0, 0, _type);
	}	
}

function transition_start(_room_target, _type_out, _type_in){
	if(!global.mid_transition){
		global.mid_transition = true;
		global.room_target = _room_target;
		transition_place_sequence(_type_out);
		global.transition_type_in = _type_in;
		global.pause = true;
		return true;
	}
	return false;
}

function transition_change_room(){
	room_goto(global.room_target);
	transition_place_sequence(global.transition_type_in);
	global.transition_type_in = -1;
}

function transition_finish(){
	layer_sequence_destroy(self.elementID);
	global.mid_transition = false;
	global.pause = false;
}