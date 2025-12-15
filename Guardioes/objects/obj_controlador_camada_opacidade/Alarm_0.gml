var qualquer_ativado = false;
var _camada_nome = camada_nome;
var _camada = "";

with (chao_trigger) {
    if (ativado && trigger_camada_nome == _camada_nome) {
        _camada = trigger_camada_nome;
        qualquer_ativado = true;
    }
}

// decide target alpha
if (qualquer_ativado && _camada_nome == _camada) {
    opacidade_max = 0.25;
} else {
    opacidade_max = 1;
}

// read current alpha FROM THE LAYER MAP
var a = global.layer_alpha_map[? camada_id];

// smooth towards target
a = lerp(a, opacidade_max, 0.1);

// clamp safety
a = clamp(a, 0, 1);

// WRITE BACK TO THE LAYER
global.layer_alpha_map[? camada_id] = a;

// loop
alarm[0] = 30;

show_debug_message("Layer " + string(global.shader_alph) + " alpha = " + string(global.layer_alpha_map[? camada_id]));