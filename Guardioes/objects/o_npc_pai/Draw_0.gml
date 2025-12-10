draw_self();
if(point_in_rectangle(O_Player.x, O_Player.y, dialogue_bbox_left, dialogue_bbox_top, dialogue_bbox_right, dialogue_bbox_bottom)){
	criar_caixa_dialogo(origem_x, origem_y, 80, 80, texto_scribble, padding, typist);
	ativado = true;
} else if(ativado){
	typist.reset();
}