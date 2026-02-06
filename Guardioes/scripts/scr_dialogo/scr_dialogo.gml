function get_dialogo_scrible(texto, largura, altura, padding, escala = 1, cor = c_black){
	var largura_max  = largura - round(padding*2*escala);
	var altura_total = altura - round(padding*2*escala);

	return scribble(texto)
			.starting_format("f_dialogo", cor)
			.line_spacing("50%")
			.wrap(largura_max, altura_total);
}

function create_quiz(_azulejo, _moldura, _pergunta, _resposta,  alt_a, alt_b, alt_c, alt_d){
	//o_conteiner_papel. = moldura;
	//o_conteiner_papel.texto = pergunta;
	array_push(
				o_conteiner_papel.objetos, {
					objeto:  obj_controlador_quiz,
					objeto_x: o_conteiner_papel.x,
					objeto_y: o_conteiner_papel.y,
					objeto_variaveis: {
							azulejo: _azulejo,
							texto:	 _pergunta,
							resposta: _resposta,
							alternativas: [alt_a, alt_b, alt_c, alt_d],
							padding: 10,
							moldura: _moldura
					}
				}
			  );
}