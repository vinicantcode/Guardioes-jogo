num_paginas = 0;
paginas = [];
sprite_especial = s_livro_close_up;
is_desenhando_sprite_especial = false;
double_click_flag = false;

function aparecer(){
	if(sprite_especial = -1){
		exit;
	}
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
	array_push(folhas_mandadas, {
		objeto:  obj_papel_close_up,
		objeto_x: pos_x - sprite_get_width(sprite_especial)/4,
		objeto_y: pos_y,
		objeto_variaveis: {
				texto: paginas[0].texto,
				padding: 4
			}
		}
	);

if(array_length(paginas) > 1){
	/*var texto2 = {
		texto:   paginas[0].texto,
		texto_x: pos_x + padding*3,
		texto_y: pos_y - sprite_get_height(sprite_especial)/2
	};
	*/
	
	//var origem_x = x - sprite_width/2;
		
		
	array_push(folhas_mandadas, {
		objeto:  obj_papel_close_up,
		objeto_x: pos_x + sprite_get_width(sprite_especial)/4,
		objeto_y: pos_y,
		objeto_variaveis: {
				texto: paginas[1].texto,
				padding: 4,
				sprite_index: s_back_folha_direita
			}
		}
	);
}
	o_conteiner_papel.objetos = folhas_mandadas;
	//o_conteiner_papel.texto = [texto1, texto2];
	o_conteiner_papel.padding = padding;
	is_desenhando_sprite_especial = true;
	global.paused = true;
}

function desaparecer(){
	o_conteiner_papel.sprite_index = -1;
	o_conteiner_papel.limpar();
	is_desenhando_sprite_especial = false;
}