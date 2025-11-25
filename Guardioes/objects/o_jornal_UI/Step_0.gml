if(instance_exists(obj_controlador_jornal)){
	if( mouse_check_button_pressed(mb_left) and point_in_rectangle(O_mouse.x, O_mouse.y, bbox_left, bbox_top, bbox_right, bbox_bottom)){
		obj_controlador_jornal.aparecer()
		click_cooldown = true
		alarm[0] = 1.5 * game_get_speed(gamespeed_fps);
	} else if((keyboard_check_pressed(vk_anykey) or ( mouse_check_button_pressed(mb_left) and !point_in_rectangle(O_mouse.x, O_mouse.y, o_conteiner_papel.bbox_left, o_conteiner_papel.bbox_top, o_conteiner_papel.bbox_right, o_conteiner_papel.bbox_bottom))) and obj_controlador_jornal.is_desenhando_sprite_especial and !click_cooldown){
		obj_controlador_jornal.desaparecer();
	}
}