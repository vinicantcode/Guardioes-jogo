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
	o_conteiner_papel.texto = paginas[0].texto;
	is_desenhando_sprite_especial = true;
	global.paused = true;
}

function desaparecer(){
	o_conteiner_papel.sprite_index = -1;
	o_conteiner_papel.texto = "";
	is_desenhando_sprite_especial = false;
}