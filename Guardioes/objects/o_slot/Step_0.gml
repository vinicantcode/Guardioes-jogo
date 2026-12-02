var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
var _is_mouse_sobre_slot =  point_in_rectangle(_mx, _my, bbox_left, bbox_top, bbox_right, bbox_bottom);

if(_is_mouse_sobre_slot){
	is_destacado = true;
} else {
	is_destacado = false;
}

/*
if(mouse_check_button_pressed(mb_left) and _is_mouse_sobre_slot){
	alarm[0] = 0.5 * game_get_speed(gamespeed_fps);
	click_flag = true;
}
*/

if(mouse_check_button_pressed(mb_left) and _is_mouse_sobre_slot){
	is_selecionado = true;
}

if(mouse_check_button_pressed(mb_left) and !_is_mouse_sobre_slot){
	is_selecionado = false;
}

if(is_selecionado and mouse_check_button(mb_left) and _is_mouse_sobre_slot){
	is_arrastado = true;
} 



if(is_destacado or is_selecionado){
	sprite_index = s_slot_inventario_hover;
} else{
	sprite_index = S_Slot_Inventario
}