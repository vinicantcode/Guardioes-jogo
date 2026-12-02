if(sprite == noone or texto_scribble == undefined or typist == undefined){
	return
}

offset_y = floor(sin((current_time/10000)*offset_y_speed)*offset_y_magnetude);
draw_sprite_ext(sprite, 0, origem_x-4, y+offset_y, escala*1.2, escala,  0, c_white, 1);
texto_scribble.draw(texto_x, texto_y+offset_y, typist);
