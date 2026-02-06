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
moldura_alternativas = s_botao_alternativas;
qtd_alternativas = array_length(alternativas);

text_scribble = 	scribble(texto)
					.starting_format("f_quiz", c_black)
					.line_spacing("75%")
					.wrap(text_width, text_height);

for(var i = 0; i < qtd_alternativas; i++){
	//var slot_x = _comeco_x + i * (slot_w + _espaco_entre_slots);
	var alternativa_x = (text_x +sprite_get_width(moldura_alternativas)/2)+ i*(sprite_get_width(moldura_alternativas)+espacamento_opcoes);
	array_push(
				alternativas_instance,
				instance_create_layer(
										alternativa_x,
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
	//qtd_alternativas = array_length(alternativas_instance);
	alarm[0] = 1;
}

checar_resposta = function(opc){
	if(opc == resposta){
		vitoria();
	}
}