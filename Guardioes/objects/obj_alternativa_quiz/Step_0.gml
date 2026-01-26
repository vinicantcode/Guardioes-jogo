//show_debug_message("existe" + string(current_time));
if(mouse_check_button_pressed(mb_left) and point_in_rectangle(O_mouse.x, O_mouse.y, bbox_left, bbox_top, bbox_right, bbox_bottom)){
	if(instance_exists(obj_controlador_quiz)){
		obj_controlador_quiz.checar_resposta(alternativa_id);
	}
	
}
