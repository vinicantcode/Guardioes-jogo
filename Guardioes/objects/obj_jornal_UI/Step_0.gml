if(!is_ativado){
	return
}

if(global.pause or instance_exists(obj_cutscene)){
	visible = false
	return
}
if(!visible and room != rm_start_menu){
	visible = true
}

var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)

if(instance_exists(obj_controlador_jornal)){
	if( mouse_check_button_pressed(mb_left) and point_in_rectangle(_mx, _my, bbox_left, bbox_top, bbox_right, bbox_bottom)){
		obj_controlador_jornal.aparecer()
		click_cooldown = true
		alarm[0] = 1.5 * game_get_speed(gamespeed_fps);
	} else if(
	obj_controlador_jornal.is_desenhando_sprite_especial and 
	!click_cooldown and
	(keyboard_check_pressed(vk_anykey) or 
	( mouse_check_button_pressed(mb_left) and 
	!(point_in_rectangle(_mx, _my, o_conteiner_papel.bbox_left, o_conteiner_papel.bbox_top, o_conteiner_papel.bbox_right, o_conteiner_papel.bbox_bottom) or 
	place_meeting(_mx, _my , obj_botao_pagina))))){
		obj_controlador_jornal.desaparecer();
	}
}