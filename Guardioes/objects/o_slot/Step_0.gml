if(mouse_check_button_pressed(mb_left)){
	if(point_in_rectangle(mouse_x, mouse_y, bbox_left, bbox_top, bbox_right, bbox_bottom)){
		is_selecionado = true;
	} else{
		is_selecionado = false;
	}
}
if(is_destacado){
	sprite_index = s_slot_inventario_hover;
} else{
	sprite_index = S_Slot_Inventario
}