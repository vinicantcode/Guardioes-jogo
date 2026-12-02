//show_debug_message("existe" + string(current_time));
var _mx = device_mouse_x_to_gui(0)
var _my = device_mouse_y_to_gui(0)
if(mouse_check_button_pressed(mb_left) and point_in_rectangle(_mx, _my, bbox_left, bbox_top, bbox_right, bbox_bottom)){
	if(instance_exists(obj_controlador_quiz)){
		obj_controlador_quiz.checar_resposta(alternativa_id);
	}
	
}
