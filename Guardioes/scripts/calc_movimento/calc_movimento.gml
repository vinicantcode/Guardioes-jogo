function calc_movimento() 
{
	//var vel_move_x = vel_move;
	var vel_move_y = vel_move;
	hmove = direita - esquerda;
	if(hmove != 0){
		ultima_direcao_horizontal = sign(hmove);
	}
	vmove = baixo - cima;
	if((hmove != 0 or vmove != 0) and place_meeting(x, y, obj_escada_pai)){
		var _objeto_sob_o_player = instance_place(x,y, obj_escada_pai);
		if(_objeto_sob_o_player.escada_sentido != 0 and hmove != 0){
			vmove += hmove * _objeto_sob_o_player.escada_sentido;
		} else if(variable_instance_exists(_objeto_sob_o_player,"escada_fator_ingreme")){
			vel_move_y *= (cima == 1)?_objeto_sob_o_player.escada_fator_ingreme : _objeto_sob_o_player.escada_fator_ingreme * 1.75;
		}
	}

	if((hmove != 0) or (vmove != 0)){
	var _dire = point_direction(0, 0, hmove, vmove);
		
		hmove = lengthdir_x(vel_move, _dire);
	
		vmove = lengthdir_y(vel_move_y, _dire);
	}
}