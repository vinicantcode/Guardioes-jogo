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

	}else{
		var is_esquerda = keyboard_check(ord("A")) || keyboard_check(vk_left);
		var is_direita = keyboard_check(ord("D")) || keyboard_check(vk_right);
		var is_cima = keyboard_check(ord("W")) || keyboard_check(vk_up);
		var is_baixo = keyboard_check(ord("S")) || keyboard_check(vk_down);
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
}