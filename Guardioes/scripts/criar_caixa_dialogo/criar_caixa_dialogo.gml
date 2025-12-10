function criar_caixa_dialogo(_x, _y, width, height, texto, padding,  typist = -1){
var sprite = s_caixa_dialogo;
var texto_x = origem_x + padding * 3;
var texto_y = origem_y + padding * 2;
draw_sprite_stretched(sprite, 0, _x, _y, width, height);
if(typist != -1){
	texto.draw(texto_x, texto_y, typist);
} else{
	texto.draw(texto_x, texto_y);
}


//draw_text_ext_transformed(texto_x, texto_y, texto, letter_height, largura_max, 1, 1, 0);

draw_set_valign(fa_top)
draw_set_halign(fa_left)
}