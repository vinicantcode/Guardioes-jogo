if(is_undefined(current_alpha) and is_undefined(target_alpha)){
	return
}
current_alpha = lerp(current_alpha, target_alpha, 0.1);