function get_dialogo_scrible(texto, largura, altura, padding, escala = 1, cor = c_black){
	var largura_max  = largura - round(padding*2*escala);
	var altura_total = altura - round(padding*2*escala);

	return scribble(texto)
			.starting_format("f_dialogo", cor)
			.line_spacing("50%")
			.wrap(largura_max, altura_total);
}