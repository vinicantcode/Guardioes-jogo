function calc_movimento() 
{
	//var vel_move_x = vel_move;
	var vel_move_y = vel_move;
	
	hmove_final = direita - esquerda;
	
	if(sign(hmove_final) != 0){
		ultima_direcao_horizontal = sign(hmove_final);
	}
	
	vmove_final = baixo - cima;
	if(sign(vmove_final) != 0){
		ultima_direcao_vertical = sign(vmove_final);
	}
	
	
	if((hmove_final != 0 or vmove_final != 0) and place_meeting(x, y, obj_escada_pai)){
		var _objeto_sob_o_player = instance_place(x,y, obj_escada_pai);
		if(_objeto_sob_o_player.escada_sentido != 0 and hmove_final != 0){
			vmove_final += hmove_final * _objeto_sob_o_player.escada_sentido;
		} else if(variable_instance_exists(_objeto_sob_o_player,"escada_fator_ingreme")){
			vel_move_y *= (cima == 1)?_objeto_sob_o_player.escada_fator_ingreme : _objeto_sob_o_player.escada_fator_ingreme * 1.75;
		}
	}

	if((hmove_final != 0) or (vmove_final != 0)){
		//if((hmove_final != 0) and (vmove_final != 0)){
		//	hmove_final = hmove_final*vel_move;
		//	vmove_final = vmove_final*vel_move;
		//} else{
			var _dire = point_direction(0, 0, hmove_final, vmove_final);
			hmove_final = lengthdir_x(vel_move, _dire);
			vmove_final = lengthdir_y(vel_move_y, _dire);
		//}
	}
	hmove = lerp(hmove, hmove_final, 0.25);
	vmove = lerp(vmove, vmove_final, 0.25);
}