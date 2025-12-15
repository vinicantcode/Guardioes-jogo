function layer_set_alpha() {
    if (event_number == ev_draw) {
        // Example: only one layer ID in map per controller
        var keys = ds_map_keys(global.layer_alpha_map);
        for (var i = 0; i < array_length(keys); i++) {
            var lay_id = keys[i];
            var a = global.layer_alpha_map[? lay_id];
            shader_set(sh_lay);
            shader_set_uniform_f(global.shader_alph, a);
        }
    }
}