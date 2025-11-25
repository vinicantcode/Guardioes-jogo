function calc_movimento() 
{
	hmove = direita - esquerda;
	if(hmove != 0){
		ultima_direcao_horizontal = sign(hmove);
	}
	vmove = baixo - cima;
	if(hmove != 0 and place_meeting(x, y, obj_escada_esquerda)){
		var _objeto_sob_o_player = instance_place(x,y, obj_escada_esquerda);
		vmove = 1 * hmove * _objeto_sob_o_player.escada_sentido;
	}

	if((hmove != 0) or (vmove != 0)){
	var _dire = point_direction(0, 0, hmove, vmove);
	
		hmove = lengthdir_x(vel_move, _dire);
	
		vmove = lengthdir_y(vel_move, _dire);
	}
}