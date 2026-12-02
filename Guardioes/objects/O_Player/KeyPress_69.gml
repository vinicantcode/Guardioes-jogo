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