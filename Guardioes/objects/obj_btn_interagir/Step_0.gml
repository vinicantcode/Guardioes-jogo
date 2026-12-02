if(!global.is_touch_control_enabled){
	return;
}

if(global.interact_permitido){
	active_sprite = spr_interagir_unpressed_detected
} else {
	active_sprite = spr_interagir_unpressed
}

var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(device_mouse_check_button_pressed(0, mb_left) and 
	point_in_rectangle(
		_mx,
		_my,
		control_area.left,
		control_area.top,
		control_area.right,
		control_area.bottom
	)
){
	active_sprite = spr_interagir_pressed
	if(instance_exists(O_Player)){
		var _area_interact = O_Player.get_interact_area();
		var _interactable = collision_rectangle(
			_area_interact.left,
			_area_interact.up,
			_area_interact.right,
			_area_interact.down,
			[obj_interagivel, obj_npc_fantasma],
			false,
			true
		)
		if(_interactable != noone and variable_instance_exists(_interactable, "interagir")){
			_interactable.interagir();
		}
	}
}

if(device_mouse_check_button_released(0, mb_left)){
	active_sprite = spr_interagir_unpressed
}
