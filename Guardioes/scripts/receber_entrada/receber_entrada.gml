function receber_entrada(sala) {
	if(sala==Barco){
		var is_cima = keyboard_check(ord("W")) || keyboard_check(vk_up);
		if (is_cima){
			cima = 1;
		}

		var is_baixo = keyboard_check(ord("S")) || keyboard_check(vk_down);
		if (is_baixo){
			baixo = 1;
		}
		return
	}
	
	var is_esquerda = false
	var is_direita  = false
	var is_cima     = false
	var is_baixo    = false
	if(instance_exists(obj_joystick_controlador)){
		is_esquerda = obj_joystick_controlador.joy_x < 0
		is_direita  = obj_joystick_controlador.joy_x > 0
		is_cima     = obj_joystick_controlador.joy_y < 0
		is_baixo    = obj_joystick_controlador.joy_y > 0
	}else{
		is_esquerda =keyboard_check(ord("A")) || keyboard_check(vk_left);
		is_direita  =keyboard_check(ord("D")) || keyboard_check(vk_right);
		is_cima     =keyboard_check(ord("W")) || keyboard_check(vk_up);
		is_baixo    =keyboard_check(ord("S")) || keyboard_check(vk_down);
	}
	
	if(is_esquerda or is_cima or is_direita or is_baixo){
		if (is_esquerda){
			esquerda = 1;
		}

		if (is_direita){
			direita = 1;
		}

		if (is_cima){
			cima = 1;
		}

	
		if (is_baixo){
			baixo = 1;
		}
		is_andando = true;
	} else{
		is_andando = false;
	}
}