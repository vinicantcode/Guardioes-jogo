global.mid_transition = false;
global.room_target = -1;


function transition_place_sequence(_type){
	var _x = obj_controlador_camera.objeto_seguido.x - obj_controlador_camera.camera_w/2;
	var _y = obj_controlador_camera.objeto_seguido.y - obj_controlador_camera.camera_h/2;
	
	var old = layer_get_id("transition");
	if(layer_exists(old)) layer_destroy("transition")
	var _lay_id = layer_create(-9999, "transition");
	layer_sequence_create(_lay_id, _x, _y, _type);
}

function transition_start(_room_target, _type_out, _type_in){
	if(!global.mid_transition){
		global.mid_transition = true;
		global.room_target = _room_target;
		transition_place_sequence(_type_out);
		layer_set_target_room(_room_target);
		transition_place_sequence(_type_in);
		layer_reset_target_room();
		return true;
	}
	return false;
}

function transition_change_room(){
	room_goto(global.room_target);
}

function transition_finish(){
	layer_sequence_destroy(self.elementID);
	global.mid_transition = false;
}