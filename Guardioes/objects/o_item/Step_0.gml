offset_y = floor(sin((current_time/10000)*offset_y_speed) *offset_y_magnetude - offset_y_magnetude);
if(pos_destino_x != x or pos_destino_y != y){
	x = lerp(x, pos_destino_x, 0.1);
	y = lerp(y, pos_destino_y, 0.1);
}