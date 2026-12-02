function reserve_touch_id(){
	for(var _i = 0; _i < NUM_TOUCH_IDS; i++){
		if(!global.touch_ids[_i]){
			global.touch_ids[_i] = true
			return _i
		}
	}
}

function unreserve_touch_id(_touch_id){
	global.touch_ids[_touch_id] = false
}


function spawn_touch_controls(){
	function spawn_obj(_obj){
		if(instance_exists(_obj)){
			return
		}
		
		if(!layer_exists("controladores")){
			layer_create(-999, "controladores")
		}
		instance_create_layer(0, 0, "controladores", _obj)
		array_push(global.touch_control_obj_ids, "controladores")
		
	}
	var _touch_objs = [
		obj_joystick_controlador,
		obj_btn_carregar,
		obj_btn_interagir,
		obj_btn_inventario,
		obj_btn_menu,
		obj_btn_restaurar
	]
	array_foreach(
		_touch_objs,
		spawn_obj
	)
}