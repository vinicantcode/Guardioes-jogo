radio_index = 50;
dialogue_bbox_left = bbox_left - radio_index;
dialogue_bbox_right = bbox_right + radio_index;
dialogue_bbox_top = bbox_top - radio_index;
dialogue_bbox_bottom = bbox_bottom + radio_index;
player_no_raio = false; 
ativado = false;
sprite = s_caixa_dialogo;
width = sprite_get_width(sprite);
height = sprite_get_height(sprite);
padding = 4;
origem_x = x+sprite_width/2;
origem_y = y-height-sprite_height;
escala = 1;
offset_y = 0;
offset_y_speed = 40;
offset_y_magnetude = 2;
var escala_x = width/sprite_get_width(sprite);
var escala_y = height/sprite_get_height(sprite);
var altura_real = string_height_ext(texto, -1, width - padding * 2);


texto_scribble = get_dialogo_scrible(
					texto,
					width,
					height,
					4
				);
				
if(texto_scribble.get_page_count() > 1){
	var altura_extra = 0;
	var largura_extra = 0;
	var texto_extra;
	var i = 1;
	var quantidade_de_paginas =  texto_scribble.get_page_count()
	
	while(i < quantidade_de_paginas){
		texto_extra = texto_scribble.allow_text_getter().get_text(i);
		largura_extra += string_width_ext(texto_extra, -1, width);
		altura_extra  += string_height_ext(texto_extra, -1, width);	
		i++;
	}

	escala  = (width + min(largura_extra, altura_extra)) / width
	width  *= escala;
	height *= escala;

	texto_scribble = get_dialogo_scrible(
						texto,
						width,
						height,
						4
					 );
	origem_y = y  ;

}

//texto_scribble.origin(padding*escala, padding*escala);

texto_x = origem_x + (padding*escala);
texto_y = origem_y - height + (padding*escala);


typist = scribble_typist().in(1,0);

alarm[0] = 60;