_botao = noone
if(indice != 0){
	if(sprite_index == s_back_folha_direita){
		_botao = instance_create_layer(x+sprite_width/2-padding, y+sprite_width/2, "pop_ups", obj_botao_pagina_avancar);
	} else{
		_botao = instance_create_layer(x-sprite_width/2+padding, y+sprite_width/2, "pop_ups", obj_botao_pagina_anterior);
	}
}

var origem_x = x - sprite_width/2;
var origem_y = y - sprite_height/2;
var altura = string_height(texto);
texto_x = origem_x + padding * 2;
texto_y = origem_y + padding * 2;
texto_scribble = scribble(texto).starting_format("f_basica", c_black).line_spacing("40%").wrap( sprite_width - padding * 2,-1, false)