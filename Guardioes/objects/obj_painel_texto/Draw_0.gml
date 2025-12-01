if(textos_indice < num_textos){
	var origem_x = x-sprite_width/2;
	var origem_y = y-sprite_height/2;
	var width = sprite_width;
	var height = sprite_height - padding*2;
	draw_sprite_stretched(sprite_index, 0, origem_x, origem_y, width, height);

	var largura_max = (width - padding*3);
	var lines = largura_max / string_width(textos[textos_indice]);
	var line_qty = array_length(lines);

	var letter_height = string_height("A");
	//var area_texto_y = (height - padding*2);
	//var total_height = line_qty * letter_height;

	var texto_scale_x = 1;
	var texto_x = origem_x + padding * 3;
	var texto_y = origem_y + padding * 3;

	draw_set_font(f_quiz);
	draw_set_colour(c_white);

	draw_text_ext_transformed(texto_x, texto_y, textos[textos_indice], letter_height, largura_max, 1, 1, 0);

	draw_set_valign(fa_top)
	draw_set_halign(fa_left)
}