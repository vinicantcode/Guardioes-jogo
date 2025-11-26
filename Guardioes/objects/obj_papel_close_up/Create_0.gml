if(sprite_index == s_back_folha_direita){
	_botao = instance_create_layer(x+sprite_width/2-padding, y+sprite_width/2, "pop_ups", obj_botao_pagina_avancar);
} else{
	_botao = instance_create_layer(x-sprite_width/2+padding, y+sprite_width/2, "pop_ups", obj_botao_pagina_anterior);
}