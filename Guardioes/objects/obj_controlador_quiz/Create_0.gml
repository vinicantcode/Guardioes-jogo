enum alternativa {
	a,
	b,
	c,
	d,
}


pos_x   = display_get_gui_width()/2;
pos_y   = display_get_gui_height()/2;
text_x  = pos_x - sprite_get_width(moldura)/2+padding;
text_y  = pos_y - sprite_get_height(moldura)/2+padding;
text_width  = sprite_get_width(moldura)-padding*2;
text_height = sprite_get_height(moldura)-padding*2;
alternativas_instance = [];
espacamento_opcoes = 5;
alternativa_pos_y = pos_y + sprite_get_height(moldura)/2-padding;
moldura_alternativas = s_botao;

for(var i = 0; i < array_length(alternativas); i++){
	espacamento_opcoes += espacamento_opcoes*sprite_get_width(moldura_alternativas)*i;
	array_push(
				alternativas_instance,
				instance_create_layer(
										text_x+espacamento_opcoes,
										alternativa_pos_y,
										"pop_ups",
										obj_alternativa_quiz,
										{
											sprite_index : moldura_alternativas,
											texto : alternativas[i],
											alternativa_id: i
										}
									 )
			  );
}


vitoria = function(){
	obj_block_casarao.progredir(azulejos.fabricasa);
}

checar_resposta = function(opc){
	if(opc == resposta){
		vitoria();
	}
}