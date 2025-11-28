draw_self();
for(var i = 0; i < array_length(sprites); i++){
	draw_sprite(sprites[i].sprite, 0, sprites[i].sprite_x, sprites[i].sprite_y )
}

for(var i = 0; i < array_length(objetos); i++){
	if(!variable_struct_exists(objetos[i], "objeto_variaveis")){
		objetos[i].objeto_variaveis = undefined;
	}
	if(i >= array_length(instancias_objetos) ){
		instancias_objetos[i] = 
		instance_create_layer(
			objetos[i].objeto_x,
			objetos[i].objeto_y,
			"pop_ups",
			objetos[i].objeto,
			objetos[i].objeto_variaveis
		);
	} else if(instancias_objetos[i].object_index != objetos[i].objeto){
		instance_destroy(instancias_objetos[i], true);
		instancias_objetos[i] = 
		instance_create_layer(
			objetos[i].objeto_x,
			objetos[i].objeto_y,
			"pop_ups",
			objetos[i].objeto,
			objetos[i].objeto_variaveis
		);
	}
}

if(array_length(instancias_objetos) > array_length(objetos)){
	for(var i = array_length(objetos); i < array_length(instancias_objetos); i++){
	instance_destroy(array_pop(instancias_objetos), true);
	}
}

for(var i = 0; i < array_length(texto); i++){
	//var origem_x = x - sprite_width/2;
	//var origem_y = y - sprite_height/2;
	//var borda = 2;
	var altura = string_height(texto);
	var texto_x = texto[i].texto_x + padding * 2;
	var texto_y = texto[i].texto_y + padding * 2;

	draw_set_font(f_bonita);
	draw_set_colour(c_black);

	//draw_set_halign(fa_center);
	//draw_set_valign(fa_middle);	


	draw_text_ext(texto_x, texto_y, texto[i].texto, altura, sprite_width/2 - padding * 3);
}
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);

show_debug_message("--COMECO--")
show_debug_message(objetos);
show_debug_message(instancias_objetos);