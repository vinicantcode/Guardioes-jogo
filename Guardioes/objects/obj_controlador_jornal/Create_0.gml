num_paginas = 0;
paginas = [];
pagina_indice = 0;
sprite_especial = s_livro_close_up;
is_desenhando_sprite_especial = false;
double_click_flag = false;


function aparecer() {
	if(instance_exists(obj_controlador_quiz)){
		obj_controlador_quiz.fechar_quizz()
	}
	global.is_touch_control_enabled = false
	obj_controlador_overlay_escuro.ativar();
	if (sprite_especial == -1) exit;

	num_paginas = array_length(paginas);
	pagina_indice = 0;
	o_conteiner_papel.sprite_index = sprite_especial;

	var folhas_mandadas = [];
	var padding = 4;

	var pos_x = o_conteiner_papel.x;
	var pos_y = o_conteiner_papel.y;
	/*
	var texto1 = {
			texto: paginas[0].texto,
			texto_x: pos_x - sprite_get_width(sprite_especial)/2,
			texto_y: pos_y - sprite_get_height(sprite_especial)/2
		};
*/
	if(array_length(paginas) > pagina_indice){
		array_push(folhas_mandadas, {
			objeto:  obj_papel_close_up,
			objeto_x: pos_x - sprite_get_width(sprite_especial)/4,
			objeto_y: pos_y,
			objeto_variaveis: {
					indice: pagina_indice,
					texto: paginas[pagina_indice].texto,
					padding: 4
				}
			}
		);
	
		if(pagina_indice+1 > 0 and array_length(paginas) > pagina_indice+1 ){
			array_push(folhas_mandadas, {
				objeto:  obj_papel_close_up,
				objeto_x: pos_x + sprite_get_width(sprite_especial)/4,
				objeto_y: pos_y,
				objeto_variaveis: {
						indice: pagina_indice+1,
						texto: paginas[pagina_indice+1].texto,
						padding: 4,
						sprite_index: s_back_folha_direita
					}
				}
			);
		}

	}
	o_conteiner_papel.objetos = folhas_mandadas;
	o_conteiner_papel.padding = padding;

	is_desenhando_sprite_especial = true;
	global.paused = true;
}
if(instance_number(obj_controlador_jornal) > 1){
	instance_destroy(id)
}



function desaparecer() {
	global.is_touch_control_enabled = true
	obj_controlador_overlay_escuro.desativar();
	o_conteiner_papel.sprite_index = -1;

	o_conteiner_papel.limpar();

	is_desenhando_sprite_especial = false;

	pagina_indice = 0;
}

function atualizar(){
	if(sprite_especial == -1){
		exit;
	}
	if(o_conteiner_papel.sprite_index != sprite_especial){
		o_conteiner_papel.sprite_index = sprite_especial;
	}
	o_conteiner_papel.limpar_assets();
	num_paginas = array_length(paginas);
	var folhas_mandadas = [];
	var padding = 4;

	var pos_x = o_conteiner_papel.x;
	var pos_y = o_conteiner_papel.y;
	/*
	var texto1 = {
			texto: paginas[0].texto,
			texto_x: pos_x - sprite_get_width(sprite_especial)/2,
			texto_y: pos_y - sprite_get_height(sprite_especial)/2
		};
*/
	if(num_paginas > pagina_indice){
		array_push(folhas_mandadas, {
			objeto:  obj_papel_close_up,
			objeto_x: pos_x - sprite_get_width(sprite_especial)/4,
			objeto_y: pos_y,
			objeto_variaveis: {
					indice: pagina_indice,
					texto: paginas[pagina_indice].texto,
					padding: 4
				}
			}
		);
	
		if(pagina_indice+1 > 0 and num_paginas > pagina_indice+1 ){
			array_push(folhas_mandadas, {
				objeto:  obj_papel_close_up,
				objeto_x: pos_x + sprite_get_width(sprite_especial)/4,
				objeto_y: pos_y,
				objeto_variaveis: {
						indice: pagina_indice+1,
						texto: paginas[pagina_indice+1].texto,
						padding: 4,
						sprite_index: s_back_folha_direita
					}
				}
			);
		}

	}


	o_conteiner_papel.objetos = folhas_mandadas;
	o_conteiner_papel.padding = padding;

	is_desenhando_sprite_especial = true;
	global.paused = true;
}

limpar = function(){
	paginas = [];
	num_paginas = 0;
	pagina_indice = 0;
}

ordenar_paginas = function(){
	array_sort(paginas, sort_paginas);
}

