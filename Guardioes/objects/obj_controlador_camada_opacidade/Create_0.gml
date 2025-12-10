camada_id = layer_get_id("tile_teto");
opacidade = 1;
opacidade_max = 1;

if layer_exists(camada_id){
	global.lay_alpha = 1;
	var lay_id = camada_id;
	global.shader_alph = shader_get_uniform(sh_lay, "alpha");
	layer_script_begin(lay_id, layer_set_alpha);
	layer_script_end(lay_id, layer_reset_alpha);
}

alarm[0] = 4;