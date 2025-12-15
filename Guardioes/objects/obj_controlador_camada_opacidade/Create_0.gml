if (!variable_global_exists("layer_alpha_map")) {
    global.layer_alpha_map = ds_map_create();
}
if (!layer_exists(camada_nome)){
	exit;
}
camada_id = layer_get_id(camada_nome);
opacidade = 1;
opacidade_max = 1;

if (!ds_map_exists(global.layer_alpha_map, camada_id)) {
    ds_map_add(global.layer_alpha_map, camada_id, 1);
} else {
    ds_map_replace(global.layer_alpha_map, camada_id, 1);
}

global.shader_alph = shader_get_uniform(sh_lay, "alpha");
layer_script_begin(camada_id, layer_set_alpha);
layer_script_end(camada_id, layer_reset_alpha);



alarm[0] = 30;