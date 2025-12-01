if( point_in_rectangle(O_Player.x, O_Player.y, bbox_left, bbox_top, bbox_right, bbox_bottom)){
	opacidade_max = 0;
} else {
	opacidade_max = 1;
}
global.lay_alpha = lerp(global.lay_alpha, opacidade_max, 0.1);