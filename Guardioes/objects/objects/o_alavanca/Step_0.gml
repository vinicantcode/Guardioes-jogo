clicked = false;
sprite_index = ativada ? s_alavanca_ligada : s_alavanca_desligada;
function checar_vitoria() {
    var todas_ativadas = true;
    
    with (alavanca) {
        if (!ativada) {
            todas_ativadas = false;
        }
    }
    
    if (todas_ativadas) {
        show_message("Parabéns! Você resolveu o puzzle!");
    }
}
