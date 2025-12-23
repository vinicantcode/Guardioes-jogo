// get target alpha based on triggers
var target = 1;

with (chao_trigger) {
    if (ativado && trigger_camada_nome == other.camada_nome) {
        target = 0.25;
    }
}

// read current alpha
var a = global.layer_alpha_map[? camada_id];

// smooth toward target every frame
a = lerp(a, target, 0.15);
a = clamp(a, 0, 1);

// write back
global.layer_alpha_map[? camada_id] = a;
show_debug_message("Layer " + string(camada_id) + " alpha = " + string(global.layer_alpha_map[? camada_id]));