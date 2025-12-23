function layer_set_alpha() {
    if (event_number == 0) {
        // only set shader if we have this key
        if (ds_map_exists(global.layer_alpha_map, layer)) {
            var alpha = global.layer_alpha_map[? layer];
            shader_set(sh_lay);
            shader_set_uniform_f(shader_u_alpha, alpha);
        }
    }
}
