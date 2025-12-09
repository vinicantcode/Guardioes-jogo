num_paginas = 0;
paginas = [];
pagina_indice = 0;
sprite_especial = s_livro_close_up;
is_desenhando_sprite_especial = false;
double_click_flag = false;


// ===============================
// FUNÇÃO APARECER
// ===============================
function aparecer() {

	if (sprite_especial == -1) exit;

	num_paginas = array_length(paginas);

	o_conteiner_papel.sprite_index = sprite_especial;

	var folhas_mandadas = [];
	var padding = 4;

	var pos_x = o_conteiner_papel.x;
	var pos_y = o_conteiner_papel.y;


	// --- Página da ESQUERDA (pagina atual) ---
	if (array_length(paginas) > pagina_indice) {
		array_push(folhas_mandadas, {
			objeto:  obj_papel_close_up,
			objeto_x: pos_x - sprite_get_width(sprite_especial)/4,
			objeto_y: pos_y,
			objeto_variaveis: {
				texto: paginas[pagina_indice].texto,
				padding: 4
			}
		});
	}


	// --- Página da DIREITA (pagina_indice + 1) ---
	if (array_length(paginas) > pagina_indice + 1) {
		array_push(folhas_mandadas, {
			objeto:  obj_papel_close_up,
			objeto_x: pos_x + sprite_get_width(sprite_especial)/4,
			objeto_y: pos_y,
			objeto_variaveis: {
				texto: paginas[pagina_indice + 1].texto,
				padding: 4,
				sprite_index: s_back_folha_direita
			}
		});
	}


	o_conteiner_papel.objetos = folhas_mandadas;
	o_conteiner_papel.padding = padding;

	is_desenhando_sprite_especial = true;
	global.paused = true;

	for (var i = 0; i < array_length(folhas_mandadas); i++) {
		show_debug_message(folhas_mandadas[i].objeto_variaveis.texto);
	}
}



// ===============================
// FUNÇÃO DESAPARECER
// ===============================
function desaparecer() {

	o_conteiner_papel.sprite_index = -1;

	o_conteiner_papel.limpar();

	is_desenhando_sprite_especial = false;

	pagina_indice = 0;
}



// ===============================
// FUNÇÃO ATUALIZAR
// ===============================
function atualizar() {

	if (sprite_especial == -1) exit;

	if (o_conteiner_papel.sprite_index != -1) {
		o_conteiner_papel.limpar();
	}

	num_paginas = array_length(paginas);

	o_conteiner_papel.sprite_index = sprite_especial;

	var folhas_mandadas = [];
	var padding = 4;

	var pos_x = o_conteiner_papel.x;
	var pos_y = o_conteiner_papel.y;


	// --- Página da ESQUERDA ---
	if (array_length(paginas) > pagina_indice) {
		array_push(folhas_mandadas, {
			objeto:  obj_papel_close_up,
			objeto_x: pos_x - sprite_get_width(sprite_especial)/4,
			objeto_y: pos_y,
			objeto_variaveis: {
				texto: paginas[pagina_indice].texto,
				padding: 4
			}
		});
	}


	// --- Página da DIREITA ---
	if (array_length(paginas) > pagina_indice + 1) {
		array_push(folhas_mandadas, {
			objeto:  obj_papel_close_up,
			objeto_x: pos_x + sprite_get_width(sprite_especial)/4,
			objeto_y: pos_y,
			objeto_variaveis: {
				texto: paginas[pagina_indice + 1].texto,
				padding: 4,
				sprite_index: s_back_folha_direita
			}
		});
	}


	o_conteiner_papel.objetos = folhas_mandadas;
	o_conteiner_papel.padding = padding;

	is_desenhando_sprite_especial = true;
	global.paused = true;

	for (var i = 0; i < array_length(folhas_mandadas); i++) {
		show_debug_message(folhas_mandadas[i].objeto_variaveis.texto);
	}
}
