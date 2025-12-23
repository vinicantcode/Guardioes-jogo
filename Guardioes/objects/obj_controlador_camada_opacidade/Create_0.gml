if (!layer_exists(camada_nome)) exit;

camada_id = layer_get_id(camada_nome);

// ensure map exists
if (!variable_global_exists("layer_alpha_map")) {
    global.layer_alpha_map = ds_map_create();
}

// set initial alpha
global.layer_alpha_map[? camada_id] = 1;

// uniform
shader_u_alpha = shader_get_uniform(sh_lay, "alpha");

// register callbacks
layer_script_begin(camada_id, layer_set_alpha);
layer_script_end(camada_id, layer_reset_alpha);

