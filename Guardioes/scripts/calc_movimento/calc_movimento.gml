function calc_movimento() 
{
	var _hmove = direita - esquerda;
	if(_hmove != 0){
		ultima_direcao_horizontal = sign(_hmove);
	}
	var _vmove = baixo - cima;

	if((_hmove != 0) or (_vmove != 0)){
	var _dire = point_direction(0, 0, _hmove, _vmove);
	
		_hmove = lengthdir_x(vel_move, _dire);
	
		_vmove = lengthdir_y(vel_move, _dire);
	
		x += _hmove;
		y += _vmove;
}
}