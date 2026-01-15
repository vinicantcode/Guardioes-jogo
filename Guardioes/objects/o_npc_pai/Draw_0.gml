draw_self();
offset_y = floor(sin((current_time/10000)*offset_y_speed)*offset_y_magnetude);
if(player_no_raio){
	draw_sprite_ext(sprite, 0, origem_x, origem_y+offset_y, escala, escala,  0, c_white, 1);
	texto_scribble.draw(texto_x, texto_y+offset_y, typist);
	ativado = true;
} else if(ativado){
	typist.reset();
}