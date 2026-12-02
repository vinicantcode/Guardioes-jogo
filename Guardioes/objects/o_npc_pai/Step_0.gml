// Inherit the parent event
event_inherited();

if(player_no_raio){
	if(temp_dialog_id == noone){
		if(!layer_exists("dialogue")){
			layer_create(-999, "dialogue")
		}
		temp_dialog_id = instance_create_layer(x, y, "dialogue", obj_temp_dialogo,
			{
				offset_y_speed: offset_y_speed,
				offset_y_magnetude: offset_y_magnetude,
				sprite: sprite,
				origem_x: origem_x,
				escala: escala,
				texto_scribble: texto_scribble,
				texto_x: texto_x,
				texto_y: texto_y,
				typist: typist
			}
		)
	}
}else if(temp_dialog_id != noone){
	instance_destroy(temp_dialog_id, true)
	temp_dialog_id = noone
}
