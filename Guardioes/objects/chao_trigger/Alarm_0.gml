if( point_in_rectangle(O_Player.x, O_Player.y, bbox_left, bbox_top, bbox_right, bbox_bottom)){
	ativado = true;
} else if(ativado){
	ativado = false;
}
alarm[0] = 30;